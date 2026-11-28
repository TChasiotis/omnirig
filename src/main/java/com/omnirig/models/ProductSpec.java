package com.omnirig.models;

import jakarta.persistence.*;
import org.hibernate.type.YesNoConverter;

/**
 * Entity τεχνικού χαρακτηριστικού (πίνακας PRODUCT_SPECS).
 * Κάθε γραμμή είναι ένα ζεύγος κλειδί-τιμή. Οι λίστες γίνονται πολλές γραμμές με list_index.
 */
@Entity
@Table(name = "product_specs")
public class ProductSpec {

    public static final String TYPE_INT = "INT";
    public static final String TYPE_DEC = "DEC";
    public static final String TYPE_BOOL = "BOOL";
    public static final String TYPE_TEXT = "TEXT";

    private static final int MAX_VALUE_LENGTH = 200;

    @Id
    @SequenceGenerator(name = "spec_seq", sequenceName = "seq_product_specs", allocationSize = 50)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "spec_seq")
    @Column(name = "spec_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    @Column(name = "spec_key", nullable = false, length = 60)
    private String specKey;

    @Column(name = "list_index", nullable = false)
    private int listIndex;

    @Column(name = "spec_value", nullable = false, length = MAX_VALUE_LENGTH)
    private String specValue;

    @Column(name = "value_type", nullable = false, length = 4)
    private String valueType;

    @Convert(converter = YesNoConverter.class)
    @Column(name = "is_list", nullable = false, length = 1)
    private boolean list;

    protected ProductSpec() {
    }

    public ProductSpec(Product product, String specKey, int listIndex, String specValue, String valueType, boolean list) {
        this.product = product;
        this.specKey = specKey;
        this.listIndex = listIndex;
        this.specValue = specValue.length() > MAX_VALUE_LENGTH ? specValue.substring(0, MAX_VALUE_LENGTH) : specValue;
        this.valueType = valueType;
        this.list = list;
    }

    /** Επιστρέφει την τιμή με τον σωστό Java τύπο (Integer, Double, Boolean ή String). */
    public Object typedValue() {
        try {
            return switch (valueType) {
                case TYPE_INT -> Integer.valueOf(specValue);
                case TYPE_DEC -> Double.valueOf(specValue);
                case TYPE_BOOL -> Boolean.valueOf(specValue);
                default -> specValue;
            };
        } catch (NumberFormatException e) {
            return specValue;
        }
    }

    public String getSpecKey() { return specKey; }
    public String getSpecValue() { return specValue; }
    public boolean isList() { return list; }
}
