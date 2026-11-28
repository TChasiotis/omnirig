package com.omnirig.models;

import jakarta.persistence.*;

import java.io.Serializable;
import java.util.Objects;

/**
 * Entity γραμμής παραγγελίας (πίνακας ORDER_ITEMS) με σύνθετο κλειδί (order_id, product_id).
 * Οι γραμμές δημιουργούνται από τη διαδικασία sp_add_order_item, η εφαρμογή μόνο τις διαβάζει.
 */
@Entity
@Table(name = "order_items")
public class OrderItem {

    @Embeddable
    public static class Key implements Serializable {
        @Column(name = "order_id")
        private Integer orderId;

        @Column(name = "product_id")
        private Integer productId;

        protected Key() {
        }

        @Override
        public boolean equals(Object o) {
            if (this == o) return true;
            if (!(o instanceof Key k)) return false;
            return Objects.equals(orderId, k.orderId) && Objects.equals(productId, k.productId);
        }

        @Override
        public int hashCode() {
            return Objects.hash(orderId, productId);
        }
    }

    @EmbeddedId
    private Key id;

    @MapsId("orderId")
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "order_id")
    private CustomerOrder order;

    @MapsId("productId")
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id")
    private Product product;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    @Column(name = "unit_price", nullable = false)
    private double unitPrice;

    protected OrderItem() {
    }

    public Product getProduct() { return product; }
    public int getQuantity() { return quantity; }
    public double getUnitPrice() { return unitPrice; }
}
