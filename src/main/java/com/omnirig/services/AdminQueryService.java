package com.omnirig.services;

import com.omnirig.db.HibernateUtil;
import com.omnirig.models.AuditLogEntry;
import com.omnirig.models.Category;

import java.util.List;

/**
 * Ερωτήματα του Admin Panel: ιστορικό ενεργειών (audit log) και οι δυναμικές αναφορές.
 * Όλα είναι HQL με παραμέτρους που δίνει ο διαχειριστής από τη διεπαφή.
 */
public class AdminQueryService {

    public List<AuditLogEntry> getAuditLog(int maxRows) {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery("from AuditLogEntry a order by a.logTime desc, a.id desc", AuditLogEntry.class)
                .setMaxResults(maxRows)
                .getResultList());
    }

    /** 1. Προϊόντα κατηγορίας σε εύρος τιμής: [brand, model, price, stock] */
    public List<Object[]> productsByCategoryAndPrice(Category category, double minPrice, double maxPrice) {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(
                    "select b.name, p.model, p.price, p.stock from Product p join p.brandRef b "
                        + "where p.category = :cat and p.price between :minPrice and :maxPrice "
                        + "order by p.price", Object[].class)
                .setParameter("cat", category)
                .setParameter("minPrice", minPrice)
                .setParameter("maxPrice", maxPrice)
                .getResultList());
    }

    /** 2. Προϊόντα με απόθεμα κάτω από όριο: [category, brand, model, stock] */
    public List<Object[]> lowStockProducts(int limit) {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(
                    "select p.category, b.name, p.model, p.stock from Product p join p.brandRef b "
                        + "where p.stock < :limit order by p.stock, p.category, b.name", Object[].class)
                .setParameter("limit", limit)
                .getResultList());
    }

    /** 3. Παραγγελίες πελάτη (ή όλων, αν το email είναι κενό): [id, date, email, status, total, items] */
    public List<Object[]> customerOrders(String email) {
        boolean all = email == null || email.isBlank();
        String hql = "select o.id, o.orderDate, o.email, o.status, o.total, sum(i.quantity) "
            + "from CustomerOrder o join o.items i "
            + (all ? "" : "where o.email = :email ")
            + "group by o.id, o.orderDate, o.email, o.status, o.total "
            + "order by o.orderDate desc, o.id desc";
        return HibernateUtil.withSession(s -> {
            var q = s.createSelectionQuery(hql, Object[].class);
            if (!all) q.setParameter("email", email.trim().toLowerCase());
            return q.getResultList();
        });
    }

    /** 4. Σύνοψη ανά κατηγορία: [category, products, avgPrice, stockValue, totalUnits] */
    public List<Object[]> categorySummary() {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(
                    "select p.category, count(p), avg(p.price), sum(p.price * p.stock), sum(p.stock) "
                        + "from Product p group by p.category order by p.category", Object[].class)
                .getResultList());
    }

    /** Διαθέσιμα CPU sockets που υπάρχουν στη βάση (για dropdown φίλτρο). */
    public List<String> getAvailableCpuSockets() {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(
                    "select distinct s.specValue from Product p join p.specRows s "
                        + "where p.category = :cat and s.specKey = 'socket' "
                        + "order by s.specValue", String.class)
                .setParameter("cat", Category.CPU)
                .getResultList());
    }

    /** 5. Επεξεργαστές ανά socket (κενό = όλα): [brand, model, socket, price, stock] */
    public List<Object[]> cpusBySocket(String socket) {
        boolean all = socket == null || socket.isBlank();
        String hql = "select b.name, p.model, s.specValue, p.price, p.stock "
            + "from Product p join p.brandRef b join p.specRows s "
            + "where p.category = :cat and s.specKey = 'socket' "
            + (all ? "" : "and upper(replace(s.specValue, ' ', '')) = :socket ")
            + "order by s.specValue, p.price";
        return HibernateUtil.withSession(s -> {
            var q = s.createSelectionQuery(hql, Object[].class).setParameter("cat", Category.CPU);
            if (!all) q.setParameter("socket", socket.replace(" ", "").toUpperCase());
            return q.getResultList();
        });
    }

    /** 6. Δημοφιλέστερα προϊόντα από τις πωλήσεις: [brand, model, unitsSold, revenue] */
    public List<Object[]> bestSellers(Category categoryOrNull) {
        boolean all = categoryOrNull == null;
        String hql = "select b.name, p.model, sum(i.quantity), sum(i.quantity * i.unitPrice) "
            + "from OrderItem i join i.product p join p.brandRef b join i.order o "
            + "where o.status <> :cancelled "
            + (all ? "" : "and p.category = :cat ")
            + "group by b.name, p.model order by sum(i.quantity) desc, b.name";
        return HibernateUtil.withSession(s -> {
            var q = s.createSelectionQuery(hql, Object[].class)
                .setParameter("cancelled", com.omnirig.models.CustomerOrder.Status.CANCELLED);
            if (!all) q.setParameter("cat", categoryOrNull);
            return q.getResultList();
        });
    }
}