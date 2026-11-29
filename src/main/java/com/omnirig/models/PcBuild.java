package com.omnirig.models;

import jakarta.persistence.*;

import java.util.LinkedHashSet;
import java.util.Set;

/**
 * Entity αποθηκευμένου PC build (πίνακας SAVED_BUILDS).
 * Τα εξαρτήματα είναι σχέση πολλά-προς-πολλά μέσω του πίνακα SAVED_BUILD_ITEMS.
 */
@Entity
@Table(name = "saved_builds")
public class PcBuild {

    @Id
    @SequenceGenerator(name = "build_seq", sequenceName = "seq_saved_builds", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "build_seq")
    @Column(name = "build_id")
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "customer_id", nullable = false)
    private Customer customer;

    @Column(name = "build_name", nullable = false, length = 80)
    private String name;

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "saved_build_items",
        joinColumns = @JoinColumn(name = "build_id"),
        inverseJoinColumns = @JoinColumn(name = "product_id")
    )
    private Set<Product> products = new LinkedHashSet<>();

    protected PcBuild() {
    }

    public PcBuild(Customer customer, String name) {
        this.customer = customer;
        this.name = name;
    }

    public Integer getId() { return id; }
    public Customer getCustomer() { return customer; }
    public String getName() { return name; }
    public Set<Product> getProducts() { return products; }
}
