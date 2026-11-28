-- =====================================================================
-- OmniRig - Διαγραφή όλων των αντικειμένων του σχήματος (επαναφορά)
-- Oracle 12c. Κάθε εντολή τελειώνει με "/" σε δική της γραμμή,
-- ώστε το αρχείο να τρέχει ως script και στον SQL Developer (F5).
-- =====================================================================

DECLARE
    PROCEDURE drop_if_exists(p_sql VARCHAR2) IS
    BEGIN
        EXECUTE IMMEDIATE p_sql;
    EXCEPTION
        WHEN OTHERS THEN
            -- -942: ο πίνακας δεν υπάρχει, -2289: η ακολουθία δεν υπάρχει, -4043: το αντικείμενο δεν υπάρχει
            IF SQLCODE NOT IN (-942, -2289, -4043, -4080) THEN
                RAISE;
            END IF;
    END;
BEGIN
    drop_if_exists('DROP TABLE audit_log CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE saved_build_items CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE saved_builds CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE order_items CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE orders CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE customers CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE product_specs CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE products CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE brands CASCADE CONSTRAINTS PURGE');
    drop_if_exists('DROP TABLE categories CASCADE CONSTRAINTS PURGE');

    drop_if_exists('DROP PROCEDURE sp_add_order_item');
    drop_if_exists('DROP PROCEDURE sp_finalize_order');
    drop_if_exists('DROP PROCEDURE sp_delete_product');

    drop_if_exists('DROP SEQUENCE seq_brands');
    drop_if_exists('DROP SEQUENCE seq_products');
    drop_if_exists('DROP SEQUENCE seq_product_specs');
    drop_if_exists('DROP SEQUENCE seq_customers');
    drop_if_exists('DROP SEQUENCE seq_orders');
    drop_if_exists('DROP SEQUENCE seq_saved_builds');
    drop_if_exists('DROP SEQUENCE seq_audit_log');
END;
/
