-- =====================================================================
-- OmniRig - Εναύσματα (triggers)
--
-- Το audit_log γεμίζει ΜΟΝΟ από τα παρακάτω triggers: η εφαρμογή απλώς
-- το διαβάζει. Κάθε αλλαγή καταγράφεται όποιος κι αν την κάνει
-- (εφαρμογή, stored procedure ή χειροκίνητο SQL).
-- =====================================================================

-- ---------------------------------------------------------------------
-- trg_customers_normalize (BEFORE): κανονικοποίηση email σε πεζά,
-- ώστε η μοναδικότητα (uq_customers_email) να μην εξαρτάται από κεφαλαία.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_customers_normalize
BEFORE INSERT OR UPDATE OF email ON customers
FOR EACH ROW
BEGIN
    :NEW.email := LOWER(TRIM(:NEW.email));
END;
/

-- ---------------------------------------------------------------------
-- trg_products_audit: καταγραφή εισαγωγής, αλλαγής τιμής/αποθέματος
-- και διαγραφής προϊόντων.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_products_audit
AFTER INSERT OR UPDATE OR DELETE ON products
FOR EACH ROW
DECLARE
    v_details audit_log.details%TYPE;
BEGIN
    IF INSERTING THEN
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('INSERT', 'Προϊόντα', :NEW.product_id,
                'Νέο προϊόν: ' || :NEW.model
                || ' | Τιμή: ' || TO_CHAR(:NEW.price, 'FM999990.00') || ' €'
                || ' | Απόθεμα: ' || :NEW.stock);

    ELSIF UPDATING THEN
        IF :OLD.stock <> :NEW.stock THEN
            v_details := 'Απόθεμα: ' || :OLD.stock || ' -> ' || :NEW.stock;
        END IF;
        IF :OLD.price <> :NEW.price THEN
            v_details := v_details || CASE WHEN v_details IS NOT NULL THEN ' | ' END
                         || 'Τιμή: ' || TO_CHAR(:OLD.price, 'FM999990.00') || ' € -> '
                         || TO_CHAR(:NEW.price, 'FM999990.00') || ' €';
        END IF;
        IF :OLD.model <> :NEW.model OR :OLD.brand_id <> :NEW.brand_id
           OR :OLD.category_code <> :NEW.category_code THEN
            v_details := v_details || CASE WHEN v_details IS NOT NULL THEN ' | ' END
                         || 'Αλλαγή στοιχείων (πριν: ' || :OLD.model || ')';
        END IF;
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('UPDATE', 'Προϊόντα', :NEW.product_id,
                :NEW.model || ' | ' || NVL(v_details, 'Ενημέρωση προϊόντος'));

    ELSE
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('DELETE', 'Προϊόντα', :OLD.product_id,
                'Διαγραφή προϊόντος: ' || :OLD.model);
    END IF;
END;
/

-- ---------------------------------------------------------------------
-- trg_orders_audit: καταγραφή νέων παραγγελιών και αλλαγών κατάστασης.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_orders_audit
AFTER INSERT OR UPDATE OF status OR DELETE ON orders
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('INSERT', 'Παραγγελίες', :NEW.order_id,
                'Νέα παραγγελία #' || :NEW.order_id || ' από ' || :NEW.email
                || CASE WHEN :NEW.customer_id IS NULL THEN ' (επισκέπτης)' END);

    ELSIF UPDATING THEN
        IF :OLD.status <> :NEW.status THEN
            INSERT INTO audit_log (action_type, entity_name, record_id, details)
            VALUES ('UPDATE', 'Παραγγελίες', :NEW.order_id,
                    'Παραγγελία #' || :NEW.order_id || ': ' || :OLD.status || ' -> ' || :NEW.status
                    || ' | Σύνολο: ' || TO_CHAR(:NEW.total, 'FM999990.00') || ' €');
        END IF;

    ELSE
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('DELETE', 'Παραγγελίες', :OLD.order_id,
                'Διαγραφή παραγγελίας #' || :OLD.order_id);
    END IF;
END;
/

-- ---------------------------------------------------------------------
-- trg_customers_audit: καταγραφή εγγραφής, ενημέρωσης και διαγραφής
-- λογαριασμών πελατών (χωρίς ποτέ να καταγράφεται ο κωδικός).
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_customers_audit
AFTER INSERT OR UPDATE OR DELETE ON customers
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('INSERT', 'Πελάτες', :NEW.customer_id,
                'Νέος λογαριασμός: ' || :NEW.email);
    ELSIF UPDATING THEN
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('UPDATE', 'Πελάτες', :NEW.customer_id,
                'Ενημέρωση στοιχείων: ' || :NEW.email
                || CASE WHEN :OLD.password_hash <> :NEW.password_hash THEN ' (αλλαγή κωδικού)' END);
    ELSE
        INSERT INTO audit_log (action_type, entity_name, record_id, details)
        VALUES ('DELETE', 'Πελάτες', :OLD.customer_id,
                'Διαγραφή λογαριασμού: ' || :OLD.email);
    END IF;
END;
/
