package com.omnirig.services;

import com.omnirig.db.DbErrors;
import com.omnirig.db.HibernateUtil;
import com.omnirig.models.Product;

import jakarta.persistence.LockModeType;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.sql.Statement;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.Consumer;

/**
 * Σενάριο ταυτόχρονης πρόσβασης: δύο πελάτες (Session A, Session B) αγοράζουν
 * ταυτόχρονα το ΤΕΛΕΥΤΑΙΟ τεμάχιο ενός προϊόντος, με δύο πραγματικά
 * Hibernate Sessions / συναλλαγές στη βάση Oracle.
 *
 *  1. READ COMMITTED χωρίς κλείδωμα -> LOST UPDATE: και οι δύο διαβάζουν stock = 1,
 *     και οι δύο «πουλάνε», η μία ενημέρωση χάνεται (πουλήθηκαν 2 με απόθεμα 1).
 *  2. SERIALIZABLE -> η Oracle εντοπίζει τη σύγκρουση και η δεύτερη συναλλαγή
 *     παίρνει ORA-08177 και κάνει ROLLBACK.
 *  3. PESSIMISTIC_WRITE (SELECT ... FOR UPDATE) -> η δεύτερη συναλλαγή περιμένει
 *     το κλείδωμα, διαβάζει stock = 0 και απορρίπτει την αγορά.
 *
 * Στο τέλος το απόθεμα του προϊόντος επαναφέρεται στην αρχική του τιμή.
 */
public class ConcurrencyDemoService {

    public enum Mode {
        READ_COMMITTED_NO_LOCK("READ COMMITTED"),
        SERIALIZABLE("SERIALIZABLE"),
        PESSIMISTIC_LOCK("READ COMMITTED");

        private final String isolationSql;

        Mode(String isolationSql) {
            this.isolationSql = isolationSql;
        }
    }

    public record Result(int sold, int finalStock, boolean lostUpdate) {}

    private static final long WORK_MS_A = 400;
    private static final long WORK_MS_B = 900;

    public Result run(int productId, Mode mode, Consumer<String> log) throws InterruptedException {
        int originalStock = readStock(productId);
        setStock(productId, 1);
        log.accept("Προετοιμασία: απόθεμα " + originalStock + " -> 1 (το τελευταίο τεμάχιο)");

        AtomicInteger sold = new AtomicInteger();
        CountDownLatch startGun = new CountDownLatch(1);
        Thread a = new Thread(() -> attemptPurchase("Session A", productId, mode, WORK_MS_A, startGun, sold, log), "Checkout-A");
        Thread b = new Thread(() -> attemptPurchase("Session B", productId, mode, WORK_MS_B, startGun, sold, log), "Checkout-B");
        a.setDaemon(true);
        b.setDaemon(true);
        a.start();
        b.start();
        startGun.countDown(); // και οι δύο ξεκινούν ταυτόχρονα
        a.join();
        b.join();

        int finalStock = readStock(productId);
        Result result = new Result(sold.get(), finalStock, sold.get() > 1);

        setStock(productId, originalStock);
        log.accept("Επαναφορά: απόθεμα -> " + originalStock);
        return result;
    }

    private void attemptPurchase(String who, int productId, Mode mode, long workMs,
                                 CountDownLatch startGun, AtomicInteger sold, Consumer<String> log) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            startGun.await();
            Transaction tx = session.beginTransaction();
            try {
                // Επίπεδο απομόνωσης για ΑΥΤΗ τη συναλλαγή (πρώτη εντολή της συναλλαγής)
                session.doWork(conn -> {
                    try (Statement st = conn.createStatement()) {
                        st.execute("SET TRANSACTION ISOLATION LEVEL " + mode.isolationSql);
                    }
                });
                log.accept("[" + who + "] BEGIN - isolation level " + mode.isolationSql);

                Product product;
                if (mode == Mode.PESSIMISTIC_LOCK) {
                    log.accept("[" + who + "] SELECT ... FOR UPDATE (ζητά κλείδωμα γραμμής)...");
                    product = session.find(Product.class, productId, LockModeType.PESSIMISTIC_WRITE);
                    log.accept("[" + who + "] Πήρε το κλείδωμα.");
                } else {
                    product = session.find(Product.class, productId);
                }
                int stock = product.getStock();
                log.accept("[" + who + "] Διάβασε απόθεμα = " + stock);

                if (stock <= 0) {
                    tx.rollback();
                    log.accept("[" + who + "] ΑΠΟΡΡΙΨΗ: το προϊόν εξαντλήθηκε -> ROLLBACK");
                    return;
                }

                Thread.sleep(workMs); // «επεξεργασία πληρωμής»: η άλλη συναλλαγή τρέχει στο μεταξύ
                product.setStock(stock - 1);
                session.flush();      // UPDATE (εδώ μπλοκάρει ή αποτυγχάνει σε σύγκρουση)
                log.accept("[" + who + "] UPDATE απόθεμα = " + (stock - 1) + " -> COMMIT");
                tx.commit();          // εδώ απελευθερώνεται και το κλείδωμα της γραμμής
                sold.incrementAndGet();
                log.accept("[" + who + "] Η πώληση ολοκληρώθηκε.");
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                if (DbErrors.isSerializationFailure(e)) {
                    log.accept("[" + who + "] ORA-08177: η εγγραφή άλλαξε από άλλη συναλλαγή -> ROLLBACK");
                } else {
                    log.accept("[" + who + "] ROLLBACK: " + DbErrors.userMessage(e));
                }
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    private int readStock(int productId) {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery("select p.stock from Product p where p.id = :id", Integer.class)
                .setParameter("id", productId)
                .getSingleResult());
    }

    private void setStock(int productId, int stock) {
        HibernateUtil.inTransactionVoid(s ->
            s.createMutationQuery("update Product p set p.stock = :stock where p.id = :id")
                .setParameter("stock", stock)
                .setParameter("id", productId)
                .executeUpdate());
    }
}
