package com.omnirig.models;

import jakarta.persistence.*;

/** Entity κατασκευαστή (πίνακας BRANDS). */
@Entity
@Table(name = "brands")
public class Brand {

    @Id
    @SequenceGenerator(name = "brand_seq", sequenceName = "seq_brands", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "brand_seq")
    @Column(name = "brand_id")
    private Integer id;

    @Column(name = "brand_name", nullable = false, unique = true, length = 60)
    private String name;

    protected Brand() {
    }

    public Brand(String name) {
        this.name = name;
    }

    public String getName() { return name; }
}
