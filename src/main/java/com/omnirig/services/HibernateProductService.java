package com.omnirig.services;

import com.omnirig.db.HibernateUtil;
import com.omnirig.models.Brand;
import com.omnirig.models.Category;
import com.omnirig.models.Product;
import com.omnirig.models.ProductSpec;

import jakarta.persistence.ParameterMode;
import org.hibernate.Session;
import org.hibernate.query.SelectionQuery;

import java.util.List;

/**
 * Υλοποίηση του ProductService με Hibernate (HQL + Entities).
 *
 * Όλα τα ερωτήματα χρησιμοποιούν παραμέτρους (:param): ό,τι γράφει ο χρήστης
 * δεσμεύεται ως τιμή και δεν γίνεται ποτέ μέρος του κειμένου του ερωτήματος,
 * άρα δεν είναι δυνατό SQL/HQL injection.
 */
public class HibernateProductService implements ProductService {

    /** Φέρνει μαζί κατασκευαστή και specs, ώστε τα αντικείμενα να είναι πλήρη και εκτός Session. */
    private static final String PRODUCT_WITH_DETAILS =
        "select p from Product p join fetch p.brandRef b left join fetch p.specRows ";

    @Override
    public List<Product> getAllProducts() {
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(PRODUCT_WITH_DETAILS + "order by p.category, b.name, p.model", Product.class)
                .setFetchSize(500)
                .getResultList());
    }

    @Override
    public List<Product> getProductsByCategory(Category category) {
        if (category == null) return getAllProducts();
        return HibernateUtil.withSession(s ->
            s.createSelectionQuery(PRODUCT_WITH_DETAILS + "where p.category = :cat order by b.name, p.model", Product.class)
                .setParameter("cat", category)
                .setFetchSize(500)
                .getResultList());
    }

    @Override
    public List<Product> searchProducts(String keyword, Double maxPrice, Category category) {
        // Το ερώτημα χτίζεται ΜΟΝΟ από σταθερά κομμάτια κώδικα· οι τιμές του χρήστη μπαίνουν ως παράμετροι.
        StringBuilder hql = new StringBuilder(PRODUCT_WITH_DETAILS).append("where 1 = 1");
        boolean hasKeyword = keyword != null && !keyword.isBlank();
        if (category != null) hql.append(" and p.category = :cat");
        if (hasKeyword) hql.append(" and lower(concat(b.name, ' ', p.model)) like :kw escape '\\'");
        if (maxPrice != null) hql.append(" and p.price <= :maxPrice");
        hql.append(" order by b.name, p.model");

        return HibernateUtil.withSession(s -> {
            SelectionQuery<Product> q = s.createSelectionQuery(hql.toString(), Product.class)
                .setFetchSize(500);
            if (category != null) q.setParameter("cat", category);
            if (hasKeyword) q.setParameter("kw", "%" + escapeLike(keyword.trim().toLowerCase()) + "%");
            if (maxPrice != null) q.setParameter("maxPrice", maxPrice);
            return q.getResultList();
        });
    }

    @Override
    public Product createProduct(Product product) {
        return HibernateUtil.inTransaction(s -> {
            product.setBrandRef(resolveBrand(s, product));
            s.persist(product);
            for (ProductSpec row : product.toSpecRows()) {
                s.persist(row);
            }
            return product;
        });
    }

    @Override
    public void updateProduct(int productId, Product edited) {
        HibernateUtil.inTransactionVoid(s -> {
            Product managed = s.find(Product.class, productId);
            if (managed == null) {
                throw new IllegalStateException("Το προϊόν δεν υπάρχει πλέον στη βάση.");
            }
            Brand brand = resolveBrand(s, edited);
            managed.setBrandRef(brand);
            managed.setModel(edited.getModel());
            managed.setCategory(edited.getCategory());
            managed.setPrice(edited.getPrice());
            managed.setStock(edited.getStock());

            // Τα specs αντικαθίστανται: διαγραφή των παλιών γραμμών και εισαγωγή των νέων
            s.createMutationQuery("delete from ProductSpec ps where ps.product.id = :id")
                .setParameter("id", managed.getId())
                .executeUpdate();
            managed.replaceSpecs(edited.getSpecs());
            for (ProductSpec row : managed.toSpecRows()) {
                s.persist(row);
            }
        });
    }

    /** Η διαγραφή γίνεται από τη stored procedure, που ελέγχει αν το προϊόν υπάρχει σε παραγγελίες. */
    @Override
    public void deleteProduct(int productId) {
        HibernateUtil.inTransactionVoid(s ->
            s.createStoredProcedureQuery("sp_delete_product")
                .registerStoredProcedureParameter(1, Integer.class, ParameterMode.IN)
                .setParameter(1, productId)
                .execute());
    }

    /**
     * Βρίσκει τον κατασκευαστή από το πλήρες όνομα («be quiet! Pure Rock 2» -> «be quiet!»),
     * προτιμώντας τον μεγαλύτερο γνωστό κατασκευαστή που ταιριάζει στην αρχή του ονόματος.
     * Αν δεν υπάρχει, δημιουργεί νέο με την πρώτη λέξη. Ενημερώνει και το μοντέλο του προϊόντος.
     */
    private Brand resolveBrand(Session s, Product product) {
        String full = product.getName() == null ? "" : product.getName().trim().replaceAll("\\s+", " ");
        if (full.isEmpty()) {
            throw new IllegalArgumentException("Το όνομα του προϊόντος είναι υποχρεωτικό.");
        }

        Brand best = null;
        for (Brand b : s.createSelectionQuery("from Brand", Brand.class).getResultList()) {
            String n = b.getName();
            boolean prefix = full.regionMatches(true, 0, n, 0, n.length())
                && (full.length() == n.length() || full.charAt(n.length()) == ' ');
            if (prefix && (best == null || n.length() > best.getName().length())) {
                best = b;
            }
        }

        String model;
        if (best != null) {
            model = full.substring(best.getName().length()).trim();
        } else {
            String[] parts = full.split(" ", 2);
            best = new Brand(parts[0]);
            s.persist(best);
            model = parts.length > 1 ? parts[1] : "";
        }
        if (model.isBlank()) {
            throw new IllegalArgumentException("Γράψε κατασκευαστή και μοντέλο (π.χ. «AMD Ryzen 5 7600»).");
        }
        product.setModel(model);
        return best;
    }

    private static String escapeLike(String s) {
        return s.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_");
    }
}
