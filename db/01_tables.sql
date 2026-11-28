-- =====================================================================
-- OmniRig - Σχεσιακό σχήμα (Oracle 12c)
-- 10 πίνακες σε 3NF:
--   categories, brands, products, product_specs,
--   customers, orders, order_items,
--   saved_builds, saved_build_items, audit_log
-- =====================================================================

-- ---------------------------------------------------------------------
-- Ακολουθίες (sequences) για τα πρωτεύοντα κλειδιά
-- ---------------------------------------------------------------------
CREATE SEQUENCE seq_brands        START WITH 1    INCREMENT BY 1  NOCACHE
/
CREATE SEQUENCE seq_products      START WITH 1    INCREMENT BY 1  NOCACHE
/
-- Βήμα 50: το Hibernate δεσμεύει 50 ids ανά κλήση (pooled optimizer)
CREATE SEQUENCE seq_product_specs START WITH 1    INCREMENT BY 50 NOCACHE
/
CREATE SEQUENCE seq_customers     START WITH 1    INCREMENT BY 1  NOCACHE
/
CREATE SEQUENCE seq_orders        START WITH 1001 INCREMENT BY 1  NOCACHE
/
CREATE SEQUENCE seq_saved_builds  START WITH 1    INCREMENT BY 1  NOCACHE
/
CREATE SEQUENCE seq_audit_log     START WITH 1    INCREMENT BY 1  NOCACHE
/

-- ---------------------------------------------------------------------
-- 1. CATEGORIES - Κατηγορίες εξαρτημάτων (πίνακας αναφοράς)
-- ---------------------------------------------------------------------
CREATE TABLE categories (
    category_code  VARCHAR2(20)  CONSTRAINT pk_categories PRIMARY KEY,
    display_name   VARCHAR2(60)  NOT NULL,
    sort_order     NUMBER(2)     NOT NULL,
    CONSTRAINT uq_categories_name UNIQUE (display_name)
)
/

-- ---------------------------------------------------------------------
-- 2. BRANDS - Κατασκευαστές
-- ---------------------------------------------------------------------
CREATE TABLE brands (
    brand_id    NUMBER(10)   DEFAULT seq_brands.NEXTVAL CONSTRAINT pk_brands PRIMARY KEY,
    brand_name  VARCHAR2(60) NOT NULL,
    CONSTRAINT uq_brands_name UNIQUE (brand_name)
)
/

-- ---------------------------------------------------------------------
-- 3. PRODUCTS - Προϊόντα / εξαρτήματα με τιμή και απόθεμα
-- ---------------------------------------------------------------------
CREATE TABLE products (
    product_id     NUMBER(10)    DEFAULT seq_products.NEXTVAL CONSTRAINT pk_products PRIMARY KEY,
    category_code  VARCHAR2(20)  NOT NULL,
    brand_id       NUMBER(10)    NOT NULL,
    model          VARCHAR2(150) NOT NULL,
    price          NUMBER(10,2)  NOT NULL,
    stock          NUMBER(6)     DEFAULT 0 NOT NULL,
    created_at     DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_products_category FOREIGN KEY (category_code) REFERENCES categories (category_code),
    CONSTRAINT fk_products_brand    FOREIGN KEY (brand_id)      REFERENCES brands (brand_id),
    CONSTRAINT uq_products_model    UNIQUE (brand_id, model),
    CONSTRAINT ck_products_price    CHECK (price >= 0),
    CONSTRAINT ck_products_stock    CHECK (stock >= 0)
)
/
CREATE INDEX ix_products_category ON products (category_code)
/
CREATE INDEX ix_products_brand ON products (brand_id)
/

-- ---------------------------------------------------------------------
-- 4. PRODUCT_SPECS - Τεχνικά χαρακτηριστικά (ένα χαρακτηριστικό ανά γραμμή)
--    Οι λίστες (π.χ. υποστηριζόμενα sockets) αποθηκεύονται ως πολλές γραμμές
--    με διαφορετικό list_index, ώστε να ισχύει η 1NF (ατομικές τιμές).
-- ---------------------------------------------------------------------
CREATE TABLE product_specs (
    spec_id     NUMBER(12)    DEFAULT seq_product_specs.NEXTVAL CONSTRAINT pk_product_specs PRIMARY KEY,
    product_id  NUMBER(10)    NOT NULL,
    spec_key    VARCHAR2(60)  NOT NULL,
    list_index  NUMBER(3)     DEFAULT 0 NOT NULL,
    spec_value  VARCHAR2(200) NOT NULL,
    value_type  VARCHAR2(4)   NOT NULL,
    is_list     CHAR(1)       DEFAULT 'N' NOT NULL,
    CONSTRAINT fk_specs_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT uq_specs_key     UNIQUE (product_id, spec_key, list_index),
    CONSTRAINT ck_specs_type    CHECK (value_type IN ('INT', 'DEC', 'BOOL', 'TEXT')),
    CONSTRAINT ck_specs_is_list CHECK (is_list IN ('Y', 'N')),
    CONSTRAINT ck_specs_index   CHECK (list_index >= 0)
)
/
CREATE INDEX ix_specs_key_value ON product_specs (spec_key, spec_value)
/

-- ---------------------------------------------------------------------
-- 5. CUSTOMERS - Λογαριασμοί πελατών (ο κωδικός αποθηκεύεται ως hash)
-- ---------------------------------------------------------------------
CREATE TABLE customers (
    customer_id    NUMBER(10)    DEFAULT seq_customers.NEXTVAL CONSTRAINT pk_customers PRIMARY KEY,
    email          VARCHAR2(120) NOT NULL,
    password_hash  VARCHAR2(200) NOT NULL,
    first_name     VARCHAR2(60)  NOT NULL,
    last_name      VARCHAR2(60)  NOT NULL,
    phone          VARCHAR2(20)  NOT NULL,
    address        VARCHAR2(150) NOT NULL,
    city           VARCHAR2(60)  NOT NULL,
    zip            VARCHAR2(10)  NOT NULL,
    created_at     DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT ck_customers_email CHECK (email LIKE '%_@_%._%')
)
/

-- ---------------------------------------------------------------------
-- 6. ORDERS - Παραγγελίες (πελάτη ή επισκέπτη)
--    Τα στοιχεία αποστολής αποθηκεύονται στην παραγγελία, γιατί
--    πρέπει να μένουν όπως ήταν τη στιγμή της αγοράς.
-- ---------------------------------------------------------------------
CREATE TABLE orders (
    order_id         NUMBER(10)    DEFAULT seq_orders.NEXTVAL CONSTRAINT pk_orders PRIMARY KEY,
    customer_id      NUMBER(10),
    order_date       DATE          DEFAULT SYSDATE NOT NULL,
    status           VARCHAR2(12)  DEFAULT 'PENDING' NOT NULL,
    first_name       VARCHAR2(60)  NOT NULL,
    last_name        VARCHAR2(60)  NOT NULL,
    email            VARCHAR2(120) NOT NULL,
    phone            VARCHAR2(20)  NOT NULL,
    ship_address     VARCHAR2(150) NOT NULL,
    ship_city        VARCHAR2(60)  NOT NULL,
    ship_zip         VARCHAR2(10)  NOT NULL,
    bill_address     VARCHAR2(150),
    bill_city        VARCHAR2(60),
    bill_zip         VARCHAR2(10),
    shipping_method  VARCHAR2(10)  NOT NULL,
    payment_method   VARCHAR2(10)  NOT NULL,
    document_type    VARCHAR2(10)  DEFAULT 'RECEIPT' NOT NULL,
    vat_number       VARCHAR2(12),
    tax_office       VARCHAR2(60),
    company_name     VARCHAR2(120),
    notes            VARCHAR2(500),
    subtotal         NUMBER(10,2)  DEFAULT 0 NOT NULL,
    extra_fees       NUMBER(10,2)  DEFAULT 0 NOT NULL,
    total            NUMBER(10,2)  DEFAULT 0 NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE SET NULL,
    CONSTRAINT ck_orders_status   CHECK (status IN ('PENDING', 'CONFIRMED', 'SHIPPED', 'CANCELLED')),
    CONSTRAINT ck_orders_shipping CHECK (shipping_method IN ('COURIER', 'PICKUP')),
    CONSTRAINT ck_orders_payment  CHECK (payment_method IN ('CARD', 'COD', 'BANK')),
    CONSTRAINT ck_orders_doc_type CHECK (document_type IN ('RECEIPT', 'INVOICE')),
    CONSTRAINT ck_orders_invoice  CHECK (document_type = 'RECEIPT'
                                         OR (vat_number IS NOT NULL AND tax_office IS NOT NULL AND company_name IS NOT NULL)),
    CONSTRAINT ck_orders_amounts  CHECK (subtotal >= 0 AND extra_fees >= 0 AND total = subtotal + extra_fees)
)
/
CREATE INDEX ix_orders_customer ON orders (customer_id)
/

-- ---------------------------------------------------------------------
-- 7. ORDER_ITEMS - Γραμμές παραγγελίας (σύνθετο κλειδί)
--    Η unit_price κρατά την τιμή τη στιγμή της αγοράς.
-- ---------------------------------------------------------------------
CREATE TABLE order_items (
    order_id    NUMBER(10)   NOT NULL,
    product_id  NUMBER(10)   NOT NULL,
    quantity    NUMBER(4)    NOT NULL,
    unit_price  NUMBER(10,2) NOT NULL,
    CONSTRAINT pk_order_items      PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_items_order      FOREIGN KEY (order_id)   REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_product    FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT ck_items_quantity   CHECK (quantity > 0),
    CONSTRAINT ck_items_unit_price CHECK (unit_price >= 0)
)
/
CREATE INDEX ix_items_product ON order_items (product_id)
/

-- ---------------------------------------------------------------------
-- 8. SAVED_BUILDS - Αποθηκευμένα PC builds πελάτη
-- ---------------------------------------------------------------------
CREATE TABLE saved_builds (
    build_id     NUMBER(10)   DEFAULT seq_saved_builds.NEXTVAL CONSTRAINT pk_saved_builds PRIMARY KEY,
    customer_id  NUMBER(10)   NOT NULL,
    build_name   VARCHAR2(80) NOT NULL,
    created_at   DATE         DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_builds_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
)
/
CREATE INDEX ix_builds_customer ON saved_builds (customer_id)
/

-- ---------------------------------------------------------------------
-- 9. SAVED_BUILD_ITEMS - Εξαρτήματα κάθε build (σχέση πολλά-προς-πολλά)
--    Η κατηγορία προκύπτει από το προϊόν, άρα δεν αποθηκεύεται ξανά (3NF).
-- ---------------------------------------------------------------------
CREATE TABLE saved_build_items (
    build_id    NUMBER(10) NOT NULL,
    product_id  NUMBER(10) NOT NULL,
    CONSTRAINT pk_saved_build_items PRIMARY KEY (build_id, product_id),
    CONSTRAINT fk_bitems_build   FOREIGN KEY (build_id)   REFERENCES saved_builds (build_id) ON DELETE CASCADE,
    CONSTRAINT fk_bitems_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
)
/
CREATE INDEX ix_bitems_product ON saved_build_items (product_id)
/

-- ---------------------------------------------------------------------
-- 10. AUDIT_LOG - Ιστορικό ενεργειών (γεμίζει αποκλειστικά από triggers)
-- ---------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id       NUMBER(12)    DEFAULT seq_audit_log.NEXTVAL CONSTRAINT pk_audit_log PRIMARY KEY,
    log_time     TIMESTAMP     DEFAULT SYSTIMESTAMP NOT NULL,
    action_type  VARCHAR2(6)   NOT NULL,
    entity_name  VARCHAR2(30)  NOT NULL,
    record_id    NUMBER(10),
    details      VARCHAR2(500),
    db_user      VARCHAR2(30)  DEFAULT USER NOT NULL,
    CONSTRAINT ck_audit_action CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
)
/
CREATE INDEX ix_audit_time ON audit_log (log_time)
/

-- ---------------------------------------------------------------------
-- Δεδομένα αναφοράς: κατηγορίες
-- ---------------------------------------------------------------------
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('CPU',         'Επεξεργαστές (CPU)',      1)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('MOTHERBOARD', 'Μητρικές (Motherboard)',  2)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('RAM',         'Μνήμες RAM',              3)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('GPU',         'Κάρτες Γραφικών (GPU)',   4)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('COOLER',      'Ψύξη (Cooler)',           5)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('STORAGE',     'Αποθήκευση (SSD)',        6)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('CASE',        'Κουτιά (Case)',           7)
/
INSERT INTO categories (category_code, display_name, sort_order) VALUES ('PSU',         'Τροφοδοτικά (PSU)',       8)
/
COMMIT
/
