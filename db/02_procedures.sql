-- =====================================================================
-- OmniRig - Αποθηκευμένες διαδικασίες (PL/SQL)
--
-- Οι διαδικασίες ΔΕΝ κάνουν COMMIT: τρέχουν μέσα στη συναλλαγή που
-- ανοίγει η εφαρμογή (Hibernate Session), ώστε όλη η παραγγελία να
-- γίνεται commit ή rollback ως ένα σύνολο (ατομικότητα).
--
-- Κωδικοί σφαλμάτων εφαρμογής (εμφανίζονται στον χρήστη):
--   -20001 Ανεπαρκές απόθεμα
--   -20002 Το προϊόν / η παραγγελία δεν υπάρχει
--   -20003 Μη έγκυρη ποσότητα
--   -20004 Παραγγελία χωρίς προϊόντα
--   -20010 Το προϊόν δεν διαγράφεται (υπάρχει σε παραγγελίες)
-- =====================================================================

-- ---------------------------------------------------------------------
-- sp_add_order_item: Προσθέτει ένα προϊόν σε παραγγελία και μειώνει το απόθεμα.
-- Το SELECT ... FOR UPDATE κλειδώνει τη γραμμή του προϊόντος (pessimistic lock):
-- αν δύο πελάτες αγοράζουν ταυτόχρονα το ίδιο προϊόν, ο δεύτερος περιμένει
-- μέχρι να τελειώσει ο πρώτος και μετά βλέπει το ενημερωμένο απόθεμα.
-- Έτσι αποφεύγεται το overselling (lost update).
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_add_order_item (
    p_order_id   IN order_items.order_id%TYPE,
    p_product_id IN order_items.product_id%TYPE,
    p_quantity   IN order_items.quantity%TYPE
) AS
    v_stock  products.stock%TYPE;
    v_price  products.price%TYPE;
    v_model  products.model%TYPE;
BEGIN
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Μη έγκυρη ποσότητα προϊόντος.');
    END IF;

    SELECT stock, price, model
      INTO v_stock, v_price, v_model
      FROM products
     WHERE product_id = p_product_id
       FOR UPDATE;

    IF v_stock < p_quantity THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Ανεπαρκές απόθεμα για «' || v_model || '» (διαθέσιμα: ' || v_stock || ', ζητήθηκαν: ' || p_quantity || ').');
    END IF;

    UPDATE products
       SET stock = stock - p_quantity
     WHERE product_id = p_product_id;

    INSERT INTO order_items (order_id, product_id, quantity, unit_price)
    VALUES (p_order_id, p_product_id, p_quantity, v_price);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Κάποιο προϊόν του καλαθιού δεν υπάρχει πλέον στον κατάλογο.');
END sp_add_order_item;
/

-- ---------------------------------------------------------------------
-- sp_finalize_order: Υπολογίζει υποσύνολο, χρεώσεις και σύνολο από τις
-- γραμμές της παραγγελίας και την επιβεβαιώνει (PENDING -> CONFIRMED).
--   Μεταφορικά courier 4,90 € για υποσύνολο κάτω από 100 €
--   Αντικαταβολή (COD) +2,00 €
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_finalize_order (
    p_order_id IN orders.order_id%TYPE
) AS
    v_subtotal  orders.subtotal%TYPE;
    v_fees      orders.extra_fees%TYPE := 0;
    v_shipping  orders.shipping_method%TYPE;
    v_payment   orders.payment_method%TYPE;
BEGIN
    SELECT shipping_method, payment_method
      INTO v_shipping, v_payment
      FROM orders
     WHERE order_id = p_order_id
       FOR UPDATE;

    SELECT NVL(SUM(quantity * unit_price), 0)
      INTO v_subtotal
      FROM order_items
     WHERE order_id = p_order_id;

    IF v_subtotal = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Η παραγγελία δεν περιέχει προϊόντα.');
    END IF;

    IF v_shipping = 'COURIER' AND v_subtotal < 100 THEN
        v_fees := v_fees + 4.90;
    END IF;
    IF v_payment = 'COD' THEN
        v_fees := v_fees + 2.00;
    END IF;

    UPDATE orders
       SET subtotal   = v_subtotal,
           extra_fees = v_fees,
           total      = v_subtotal + v_fees,
           status     = 'CONFIRMED'
     WHERE order_id = p_order_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Η παραγγελία δεν βρέθηκε.');
END sp_finalize_order;
/

-- ---------------------------------------------------------------------
-- sp_delete_product: Διαγραφή προϊόντος με έλεγχο επιχειρησιακού κανόνα.
-- Προϊόν που υπάρχει σε παραγγελίες δεν διαγράφεται (ιστορικό πωλήσεων).
-- Τα specs και οι εγγραφές σε saved builds σβήνονται με ON DELETE CASCADE.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_delete_product (
    p_product_id IN products.product_id%TYPE
) AS
    v_orders NUMBER;
BEGIN
    SELECT COUNT(*)
      INTO v_orders
      FROM order_items
     WHERE product_id = p_product_id;

    IF v_orders > 0 THEN
        RAISE_APPLICATION_ERROR(-20010,
            'Το προϊόν υπάρχει σε ' || v_orders || ' παραγγελία/ες και δεν μπορεί να διαγραφεί. '
            || 'Μπορείς να μηδενίσεις το απόθεμά του.');
    END IF;

    DELETE FROM products
     WHERE product_id = p_product_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Το προϊόν δεν βρέθηκε.');
    END IF;
END sp_delete_product;
/
