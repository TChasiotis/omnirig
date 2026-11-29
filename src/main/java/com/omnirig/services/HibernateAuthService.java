package com.omnirig.services;

import com.omnirig.controllers.CheckoutController.CustomerProfile;
import com.omnirig.db.HibernateUtil;
import com.omnirig.models.Customer;
import com.omnirig.utils.PasswordHasher;

import org.hibernate.Session;

import java.util.Optional;

/** Υλοποίηση του AuthService με Hibernate. Οι κωδικοί αποθηκεύονται μόνο ως hash. */
public class HibernateAuthService implements AuthService {

    @Override
    public Optional<CustomerProfile> login(String email, String password) {
        if (email == null || password == null) return Optional.empty();
        return HibernateUtil.withSession(s ->
            findByEmail(s, email)
                .filter(c -> PasswordHasher.verify(password, c.getPasswordHash()))
                .map(Customer::toProfile));
    }

    @Override
    public boolean register(String password, CustomerProfile profile) {
        return HibernateUtil.inTransaction(s -> {
            if (findByEmail(s, profile.email()).isPresent()) {
                return false;
            }
            s.persist(new Customer(PasswordHasher.hash(password), profile));
            return true;
        });
    }

    @Override
    public boolean updateProfile(CustomerProfile updated) {
        return HibernateUtil.inTransaction(s -> {
            Optional<Customer> customer = findByEmail(s, updated.email());
            customer.ifPresent(c -> c.applyProfile(updated));
            return customer.isPresent();
        });
    }

    /** Οι παραγγελίες του πελάτη μένουν (customer_id = NULL), τα builds σβήνονται (ON DELETE CASCADE). */
    @Override
    public boolean deleteAccount(String email) {
        if (email == null) return false;
        return HibernateUtil.inTransaction(s -> {
            Optional<Customer> customer = findByEmail(s, email);
            customer.ifPresent(s::remove);
            return customer.isPresent();
        });
    }

    static Optional<Customer> findByEmail(Session s, String email) {
        return s.createSelectionQuery("from Customer c where c.email = :email", Customer.class)
            .setParameter("email", email.trim().toLowerCase())
            .uniqueResultOptional();
    }
}
