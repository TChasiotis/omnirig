package com.omnirig.models;

import jakarta.persistence.*;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Entity παραγγελίας (πίνακας ORDERS).
 * Λέγεται CustomerOrder γιατί το «Order» είναι δεσμευμένη λέξη στην HQL/SQL.
 * Τα σύνολα και η κατάσταση υπολογίζονται από τη διαδικασία sp_finalize_order.
 */
@Entity
@Table(name = "orders")
public class CustomerOrder {

    public enum Status { PENDING, CONFIRMED, SHIPPED, CANCELLED }
    public enum ShippingMethod { COURIER, PICKUP }
    public enum PaymentMethod { CARD, COD, BANK }
    public enum DocumentType { RECEIPT, INVOICE }

    @Id
    @SequenceGenerator(name = "order_seq", sequenceName = "seq_orders", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "order_seq")
    @Column(name = "order_id")
    private Integer id;

    /** Null για αγορά ως επισκέπτης. */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customer_id")
    private Customer customer;

    @Column(name = "order_date", insertable = false, updatable = false)
    private LocalDateTime orderDate;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 12)
    private Status status = Status.PENDING;

    @Column(name = "first_name", nullable = false, length = 60) private String firstName;
    @Column(name = "last_name", nullable = false, length = 60)  private String lastName;
    @Column(name = "email", nullable = false, length = 120)     private String email;
    @Column(name = "phone", nullable = false, length = 20)      private String phone;

    @Column(name = "ship_address", nullable = false, length = 150) private String shipAddress;
    @Column(name = "ship_city", nullable = false, length = 60)     private String shipCity;
    @Column(name = "ship_zip", nullable = false, length = 10)      private String shipZip;

    @Column(name = "bill_address", length = 150) private String billAddress;
    @Column(name = "bill_city", length = 60)     private String billCity;
    @Column(name = "bill_zip", length = 10)      private String billZip;

    @Enumerated(EnumType.STRING)
    @Column(name = "shipping_method", nullable = false, length = 10)
    private ShippingMethod shippingMethod;

    @Enumerated(EnumType.STRING)
    @Column(name = "payment_method", nullable = false, length = 10)
    private PaymentMethod paymentMethod;

    @Enumerated(EnumType.STRING)
    @Column(name = "document_type", nullable = false, length = 10)
    private DocumentType documentType = DocumentType.RECEIPT;

    @Column(name = "vat_number", length = 12)    private String vatNumber;
    @Column(name = "tax_office", length = 60)    private String taxOffice;
    @Column(name = "company_name", length = 120) private String companyName;
    @Column(name = "notes", length = 500)        private String notes;

    @Column(name = "subtotal", nullable = false)   private double subtotal;
    @Column(name = "extra_fees", nullable = false) private double extraFees;
    @Column(name = "total", nullable = false)      private double total;

    @OneToMany(mappedBy = "order", fetch = FetchType.LAZY)
    private List<OrderItem> items = new ArrayList<>();

    public Integer getId() { return id; }
    public void setCustomer(Customer customer) { this.customer = customer; }
    public LocalDateTime getOrderDate() { return orderDate; }
    public Status getStatus() { return status; }
    public double getSubtotal() { return subtotal; }
    public double getExtraFees() { return extraFees; }
    public double getTotal() { return total; }
    public List<OrderItem> getItems() { return items; }

    public void setContact(String firstName, String lastName, String email, String phone) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email.trim().toLowerCase();
        this.phone = phone;
    }

    public void setShippingAddress(String address, String city, String zip) {
        this.shipAddress = address;
        this.shipCity = city;
        this.shipZip = zip;
    }

    public void setBillingAddress(String address, String city, String zip) {
        this.billAddress = address;
        this.billCity = city;
        this.billZip = zip;
    }

    public void setMethods(ShippingMethod shipping, PaymentMethod payment) {
        this.shippingMethod = shipping;
        this.paymentMethod = payment;
    }

    public void setInvoice(String vatNumber, String taxOffice, String companyName) {
        this.documentType = DocumentType.INVOICE;
        this.vatNumber = vatNumber;
        this.taxOffice = taxOffice;
        this.companyName = companyName;
    }

    public void setNotes(String notes) {
        this.notes = (notes == null || notes.isBlank()) ? null : notes.trim();
    }
}
