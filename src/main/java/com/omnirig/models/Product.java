package com.omnirig.models;

import jakarta.persistence.*;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/**
 * Entity προϊόντος (πίνακας PRODUCTS).
 *
 * Τα τεχνικά χαρακτηριστικά αποθηκεύονται κανονικοποιημένα στον πίνακα
 * PRODUCT_SPECS (μία γραμμή ανά χαρακτηριστικό). Για το UI και τον PC Builder
 * εκτίθενται ως Map&lt;String, Object&gt; μέσω του getSpecs().
 */
@Entity
@Table(name = "products")
public class Product {

    @Id
    @SequenceGenerator(name = "product_seq", sequenceName = "seq_products", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "product_seq")
    @Column(name = "product_id")
    private Integer id;

    @Enumerated(EnumType.STRING)
    @Column(name = "category_code", nullable = false, length = 20)
    private Category category;

    @ManyToOne(fetch = FetchType.EAGER, optional = false)
    @JoinColumn(name = "brand_id", nullable = false)
    private Brand brandRef;

    @Column(name = "model", nullable = false, length = 150)
    private String model;

    @Column(name = "price", nullable = false)
    private double price;

    @Column(name = "stock", nullable = false)
    private int stock;

    @OneToMany(mappedBy = "product", fetch = FetchType.LAZY)
    @OrderBy("id")
    private List<ProductSpec> specRows = new ArrayList<>();

    /** Όνομα κατασκευαστή όπως το έδωσε ο χρήστης (πριν συνδεθεί με Brand entity). */
    @Transient
    private String brandName;

    /** Specs σε μορφή χάρτη για το UI (χτίζεται από τα specRows όταν χρειαστεί). */
    @Transient
    private Map<String, Object> specs;

    /** Κενός constructor (απαραίτητος για το Hibernate). */
    public Product() {
    }

    // --- Βασικοί getters / setters ---
    public int getId() { return id == null ? 0 : id; }
    private boolean isPersisted() { return id != null && id > 0; }
    public Category getCategory() { return category; }
    public void setCategory(Category category) { this.category = category; }
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getBrand() {
        if (brandName != null) return brandName;
        return brandRef != null ? brandRef.getName() : "";
    }

    public void setBrandRef(Brand brandRef) {
        this.brandRef = brandRef;
        this.brandName = brandRef != null ? brandRef.getName() : null;
    }

    /** Πλήρες όνομα (το getName() μένει για συμβατότητα με τα TableView). */
    public String getName() {
        String b = getBrand();
        return (b == null || b.isBlank()) ? model : b + " " + model;
    }

    /** Χωρίζει «Κατασκευαστής Μοντέλο» στο πρώτο κενό (η υπηρεσία το διορθώνει με βάση τους γνωστούς κατασκευαστές). */
    public void setName(String name) {
        if (name == null || name.isBlank()) {
            this.brandName = "";
            this.model = "";
            return;
        }
        String[] parts = name.trim().split("\\s+", 2);
        this.brandName = parts[0];
        this.model = parts.length > 1 ? parts[1] : "";
    }

    // --- Specs ---
    public Map<String, Object> getSpecs() {
        if (specs == null) {
            specs = buildSpecMap(specRows);
        }
        return specs;
    }

    /** Αντικαθιστά όλα τα specs (χρησιμοποιείται στην ενημέρωση από το Admin Panel). */
    public void replaceSpecs(Map<String, Object> newSpecs) {
        this.specs = new LinkedHashMap<>(newSpecs == null ? Map.of() : newSpecs);
    }

    /** Μετατρέπει τις γραμμές PRODUCT_SPECS σε χάρτη τιμών με τον σωστό τύπο. */
    private static Map<String, Object> buildSpecMap(List<ProductSpec> rows) {
        Map<String, Object> map = new LinkedHashMap<>();
        if (rows == null) return map;
        for (ProductSpec row : rows) {
            if (row.isList()) {
                @SuppressWarnings("unchecked")
                List<String> list = (List<String>) map.computeIfAbsent(row.getSpecKey(), k -> new ArrayList<String>());
                list.add(row.getSpecValue());
            } else {
                map.put(row.getSpecKey(), row.typedValue());
            }
        }
        return map;
    }

    /** Μετατρέπει τον χάρτη specs σε γραμμές PRODUCT_SPECS για αποθήκευση. */
    public List<ProductSpec> toSpecRows() {
        List<ProductSpec> rows = new ArrayList<>();
        for (Map.Entry<String, Object> e : getSpecs().entrySet()) {
            Object v = e.getValue();
            if (v == null) continue;
            if (v instanceof List<?> list) {
                int idx = 0;
                for (Object item : list) {
                    if (item == null) continue;
                    rows.add(new ProductSpec(this, e.getKey(), idx++, String.valueOf(item), ProductSpec.TYPE_TEXT, true));
                }
            } else if (v instanceof Boolean b) {
                rows.add(new ProductSpec(this, e.getKey(), 0, b.toString(), ProductSpec.TYPE_BOOL, false));
            } else if (v instanceof Integer || v instanceof Long || v instanceof Short) {
                rows.add(new ProductSpec(this, e.getKey(), 0, v.toString(), ProductSpec.TYPE_INT, false));
            } else if (v instanceof Number n) {
                rows.add(new ProductSpec(this, e.getKey(), 0, BigDecimal.valueOf(n.doubleValue()).toPlainString(), ProductSpec.TYPE_DEC, false));
            } else {
                String s = v.toString();
                if (s.isBlank()) continue;
                rows.add(new ProductSpec(this, e.getKey(), 0, s, ProductSpec.TYPE_TEXT, false));
            }
        }
        return rows;
    }

    // --- Helper μέθοδοι για τον PC Builder ---
    public String getStringSpec(String key) {
        Object val = getSpecs().get(key);
        return val != null ? val.toString() : "";
    }

    public int getIntSpec(String key) {
        Object val = getSpecs().get(key);
        return (val instanceof Number) ? ((Number) val).intValue() : 0;
    }

    // Δύο αντικείμενα του ίδιου αποθηκευμένου προϊόντος θεωρούνται ίδια (π.χ. στο καλάθι)
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Product other)) return false;
        return isPersisted() && other.isPersisted() && Objects.equals(id, other.id);
    }

    @Override
    public int hashCode() {
        return isPersisted() ? Integer.hashCode(id) : System.identityHashCode(this);
    }

    @Override
    public String toString() {
        return getName();
    }
}
