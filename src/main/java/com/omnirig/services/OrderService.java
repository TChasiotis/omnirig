package com.omnirig.services;

import com.omnirig.db.HibernateUtil;
import com.omnirig.models.CustomerOrder;
import com.omnirig.models.CustomerOrder.PaymentMethod;
import com.omnirig.models.CustomerOrder.ShippingMethod;
import com.omnirig.models.OrderItem;
import com.omnirig.models.Product;

import jakarta.persistence.ParameterMode;
import org.hibernate.Session;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

/**
 * Ολοκλήρωση παραγγελιών και ιστορικό παραγγελιών πελάτη.
 *
 * Η παραγγελία καταχωρείται σε ΜΙΑ συναλλαγή:
 *   1. INSERT της κεφαλίδας (Hibernate entity),
 *   2. sp_add_order_item για κάθε προϊόν (κλείδωμα γραμμής, έλεγχος και μείωση αποθέματος),
 *   3. sp_finalize_order (υπολογισμός συνόλων, κατάσταση CONFIRMED).
 * Αν αποτύχει οποιοδήποτε βήμα (π.χ. εξαντλήθηκε ένα προϊόν), γίνεται ROLLBACK σε όλα.
 */
public class OrderService {

    public record OrderRequest(
        String customerEmail,
        String firstName, String lastName, String email, String phone,
        String shipAddress, String shipCity, String shipZip,
        String billAddress, String billCity, String billZip,
        ShippingMethod shippingMethod, PaymentMethod paymentMethod,
        boolean invoice, String vatNumber, String taxOffice, String companyName,
        String notes
    ) {}

    public record OrderLine(String productName, int quantity, double unitPrice) {}

    public record OrderSummary(
        int id, LocalDateTime date, String status,
        double subtotal, double extraFees, double total,
        List<OrderLine> lines
    ) {}

    /** Επιστρέφει τον αριθμό της νέας παραγγελίας. */
    public int placeOrder(OrderRequest req, Map<Product, Integer> cart) {
        if (cart == null || cart.isEmpty()) {
            throw new IllegalArgumentException("Το καλάθι είναι άδειο.");
        }
        return HibernateUtil.inTransaction(s -> {
            CustomerOrder order = new CustomerOrder();
            if (req.customerEmail() != null) {
                HibernateAuthService.findByEmail(s, req.customerEmail()).ifPresent(order::setCustomer);
            }
            order.setContact(req.firstName(), req.lastName(), req.email(), req.phone());
            order.setShippingAddress(req.shipAddress(), req.shipCity(), req.shipZip());
            if (req.billAddress() != null) {
                order.setBillingAddress(req.billAddress(), req.billCity(), req.billZip());
            }
            order.setMethods(req.shippingMethod(), req.paymentMethod());
            if (req.invoice()) {
                order.setInvoice(req.vatNumber(), req.taxOffice(), req.companyName());
            }
            order.setNotes(req.notes());

            s.persist(order);
            s.flush(); // η κεφαλίδα πρέπει να υπάρχει στη βάση πριν από τις διαδικασίες

            for (Map.Entry<Product, Integer> e : cart.entrySet()) {
                callAddOrderItem(s, order.getId(), e.getKey().getId(), e.getValue());
            }
            s.createStoredProcedureQuery("sp_finalize_order")
                .registerStoredProcedureParameter(1, Integer.class, ParameterMode.IN)
                .setParameter(1, order.getId())
                .execute();
            return order.getId();
        });
    }

    private void callAddOrderItem(Session s, int orderId, int productId, int quantity) {
        s.createStoredProcedureQuery("sp_add_order_item")
            .registerStoredProcedureParameter(1, Integer.class, ParameterMode.IN)
            .registerStoredProcedureParameter(2, Integer.class, ParameterMode.IN)
            .registerStoredProcedureParameter(3, Integer.class, ParameterMode.IN)
            .setParameter(1, orderId)
            .setParameter(2, productId)
            .setParameter(3, quantity)
            .execute();
    }

    public List<OrderSummary> getOrdersForCustomer(String email) {
        return HibernateUtil.withSession(s -> {
            List<CustomerOrder> orders = s.createSelectionQuery(
                    "select o from CustomerOrder o "
                        + "left join fetch o.items i left join fetch i.product p left join fetch p.brandRef "
                        + "where o.customer.email = :email "
                        + "order by o.orderDate desc, o.id desc", CustomerOrder.class)
                .setParameter("email", email.trim().toLowerCase())
                .getResultList();
            return orders.stream().map(OrderService::toSummary).toList();
        });
    }

    private static OrderSummary toSummary(CustomerOrder o) {
        List<OrderLine> lines = o.getItems().stream()
            .map((OrderItem i) -> new OrderLine(i.getProduct().getName(), i.getQuantity(), i.getUnitPrice()))
            .toList();
        return new OrderSummary(o.getId(), o.getOrderDate(), statusLabel(o.getStatus()),
            o.getSubtotal(), o.getExtraFees(), o.getTotal(), lines);
    }

    public static String statusLabel(CustomerOrder.Status status) {
        if (status == null) return "";
        return switch (status) {
            case PENDING -> "Σε αναμονή";
            case CONFIRMED -> "Επιβεβαιωμένη";
            case SHIPPED -> "Απεστάλη";
            case CANCELLED -> "Ακυρώθηκε";
        };
    }
}
