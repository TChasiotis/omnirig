package com.omnirig.services;

import com.omnirig.db.HibernateUtil;
import com.omnirig.models.Category;
import com.omnirig.models.Customer;
import com.omnirig.models.PcBuild;
import com.omnirig.models.Product;
import com.omnirig.models.SavedBuild;

import java.util.EnumMap;
import java.util.List;
import java.util.Map;

/** Αποθήκευση / ανάκτηση / διαγραφή των PC builds ενός πελάτη (SAVED_BUILDS, SAVED_BUILD_ITEMS). */
public class SavedBuildService {

    public List<SavedBuild> getBuilds(String email) {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(
                    "select b from PcBuild b "
                        + "left join fetch b.products p left join fetch p.brandRef left join fetch p.specRows "
                        + "where b.customer.email = :email order by b.id", PcBuild.class)
                .setParameter("email", email.trim().toLowerCase())
                .getResultList()
                .stream()
                .map(SavedBuildService::toRecord)
                .toList());
    }

    public SavedBuild saveBuild(String email, String name, Map<Category, Product> parts) {
        int id = HibernateUtil.inTransaction(s -> {
            Customer customer = HibernateAuthService.findByEmail(s, email)
                .orElseThrow(() -> new IllegalStateException("Ο λογαριασμός δεν βρέθηκε."));
            PcBuild build = new PcBuild(customer, name);
            for (Product p : parts.values()) {
                build.getProducts().add(s.getReference(Product.class, p.getId()));
            }
            s.persist(build);
            return build.getId();
        });
        double total = parts.values().stream().mapToDouble(Product::getPrice).sum();
        return new SavedBuild(String.valueOf(id), name, new EnumMap<>(parts), total);
    }

    public void deleteBuild(String buildId, String ownerEmail) {
        HibernateUtil.inTransactionVoid(s -> {
            PcBuild build = s.find(PcBuild.class, Integer.valueOf(buildId));
            if (build != null && build.getCustomer().getEmail().equalsIgnoreCase(ownerEmail)) {
                s.remove(build);
            }
        });
    }

    private static SavedBuild toRecord(PcBuild b) {
        Map<Category, Product> parts = new EnumMap<>(Category.class);
        for (Product p : b.getProducts()) {
            parts.put(p.getCategory(), p);
        }
        double total = parts.values().stream().mapToDouble(Product::getPrice).sum();
        return new SavedBuild(String.valueOf(b.getId()), b.getName(), parts, total);
    }
}
