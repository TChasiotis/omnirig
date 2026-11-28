package com.omnirig.models;

import com.omnirig.controllers.CheckoutController.CustomerProfile;
import jakarta.persistence.*;

/** Entity πελάτη (πίνακας CUSTOMERS). Ο κωδικός αποθηκεύεται μόνο ως hash. */
@Entity
@Table(name = "customers")
public class Customer {

    @Id
    @SequenceGenerator(name = "customer_seq", sequenceName = "seq_customers", allocationSize = 1)
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "customer_seq")
    @Column(name = "customer_id")
    private Integer id;

    @Column(name = "email", nullable = false, unique = true, length = 120)
    private String email;

    @Column(name = "password_hash", nullable = false, length = 200)
    private String passwordHash;

    @Column(name = "first_name", nullable = false, length = 60)
    private String firstName;

    @Column(name = "last_name", nullable = false, length = 60)
    private String lastName;

    @Column(name = "phone", nullable = false, length = 20)
    private String phone;

    @Column(name = "address", nullable = false, length = 150)
    private String address;

    @Column(name = "city", nullable = false, length = 60)
    private String city;

    @Column(name = "zip", nullable = false, length = 10)
    private String zip;

    protected Customer() {
    }

    public Customer(String passwordHash, CustomerProfile profile) {
        this.passwordHash = passwordHash;
        this.email = profile.email().trim().toLowerCase();
        applyProfile(profile);
    }

    /** Ενημερώνει τα στοιχεία επικοινωνίας (όχι το email, που είναι το αναγνωριστικό σύνδεσης). */
    public void applyProfile(CustomerProfile p) {
        this.firstName = p.firstName();
        this.lastName = p.lastName();
        this.phone = p.phone();
        this.address = p.address();
        this.city = p.city();
        this.zip = p.zip();
    }

    public CustomerProfile toProfile() {
        return new CustomerProfile(firstName, lastName, email, phone, address, city, zip);
    }

    public String getEmail() { return email; }
    public String getPasswordHash() { return passwordHash; }
}
