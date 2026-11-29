package com.omnirig.db;

import com.omnirig.models.*;
import com.omnirig.utils.EnvConfig;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.AvailableSettings;

import java.util.HashMap;
import java.util.Map;
import java.util.function.Consumer;
import java.util.function.Function;

/**
 * Κεντρικό σημείο σύνδεσης με τη βάση Oracle (dblabs) μέσω Hibernate.
 *
 * Τα στοιχεία σύνδεσης ΔΕΝ υπάρχουν στον κώδικα: διαβάζονται από το .env
 * (DB_URL, DB_USER, DB_PASSWORD), που δεν ανεβαίνει στο git.
 */
public final class HibernateUtil {

    /** Όλα τα @Entity classes της εφαρμογής. */
    private static final Class<?>[] ENTITY_CLASSES = {
        Brand.class,
        Product.class,
        ProductSpec.class,
        Customer.class,
        CustomerOrder.class,
        OrderItem.class,
        PcBuild.class,
        AuditLogEntry.class
    };

    private static SessionFactory sessionFactory;

    private HibernateUtil() {}

    public static synchronized SessionFactory getSessionFactory() {
        if (sessionFactory == null) {
            sessionFactory = buildSessionFactory();
        }
        return sessionFactory;
    }

    public static synchronized void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
            sessionFactory = null;
        }
    }

    /**
     * Εκτελεί εργασία μέσα σε μία συναλλαγή: commit αν όλα πάνε καλά,
     * rollback αν συμβεί οποιοδήποτε σφάλμα (ατομικότητα).
     */
    public static <T> T inTransaction(Function<Session, T> work) {
        try (Session session = getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                T result = work.apply(session);
                tx.commit();
                return result;
            } catch (RuntimeException e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public static void inTransactionVoid(Consumer<Session> work) {
        inTransaction(session -> {
            work.accept(session);
            return null;
        });
    }

    /** Εκτελεί εργασία μόνο ανάγνωσης σε δικό της Session. */
    public static <T> T withSession(Function<Session, T> work) {
        try (Session session = getSessionFactory().openSession()) {
            return work.apply(session);
        }
    }

    private static SessionFactory buildSessionFactory() {
        Map<String, Object> settings = new HashMap<>();
        settings.put(AvailableSettings.JAKARTA_JDBC_DRIVER, "oracle.jdbc.OracleDriver");
        settings.put(AvailableSettings.JAKARTA_JDBC_URL, EnvConfig.require("DB_URL"));
        settings.put(AvailableSettings.JAKARTA_JDBC_USER, EnvConfig.require("DB_USER"));
        settings.put(AvailableSettings.JAKARTA_JDBC_PASSWORD, EnvConfig.require("DB_PASSWORD"));

        // Η βάση του τμήματος είναι Oracle 12c: ο legacy dialect την υποστηρίζει πλήρως
        settings.put(AvailableSettings.DIALECT, "org.hibernate.community.dialect.OracleLegacyDialect");

        // Το σχήμα δημιουργείται από τα SQL scripts (φάκελος db/), όχι από το Hibernate
        settings.put(AvailableSettings.HBM2DDL_AUTO, "none");
        settings.put(AvailableSettings.POOL_SIZE, "6");
        settings.put(AvailableSettings.STATEMENT_BATCH_SIZE, "50");
        settings.put(AvailableSettings.ORDER_INSERTS, "true");
        settings.put(AvailableSettings.SHOW_SQL, "true".equalsIgnoreCase(EnvConfig.get("DB_SHOW_SQL")));
        settings.put(AvailableSettings.FORMAT_SQL, "true");

        StandardServiceRegistry registry = new StandardServiceRegistryBuilder()
            .applySettings(settings)
            .build();
        try {
            MetadataSources sources = new MetadataSources(registry);
            for (Class<?> c : ENTITY_CLASSES) {
                sources.addAnnotatedClass(c);
            }
            return sources.buildMetadata().buildSessionFactory();
        } catch (RuntimeException e) {
            StandardServiceRegistryBuilder.destroy(registry);
            throw e;
        }
    }
}
