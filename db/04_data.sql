-- =====================================================================
-- OmniRig - Αρχικά δεδομένα
-- Κατασκευαστές, προϊόντα με τεχνικά χαρακτηριστικά, δοκιμαστικοί πελάτες
-- και παραγγελίες (μέσω των stored procedures, όπως στην εφαρμογή).
-- Τρέχει μετά τα 00-03 (Run Script / F5).
-- Λογαριασμοί: demo@omnirig.gr / 1234, test@omnirig.gr / test
-- =====================================================================

-- ---------------------------------------------------------------------
-- Κατασκευαστές
-- ---------------------------------------------------------------------
INSERT INTO brands (brand_name) VALUES ('AMD')
/
INSERT INTO brands (brand_name) VALUES ('Intel')
/
INSERT INTO brands (brand_name) VALUES ('MSI')
/
INSERT INTO brands (brand_name) VALUES ('Gigabyte')
/
INSERT INTO brands (brand_name) VALUES ('ASUS')
/
INSERT INTO brands (brand_name) VALUES ('ASRock')
/
INSERT INTO brands (brand_name) VALUES ('Corsair')
/
INSERT INTO brands (brand_name) VALUES ('Kingston')
/
INSERT INTO brands (brand_name) VALUES ('G.Skill')
/
INSERT INTO brands (brand_name) VALUES ('Crucial')
/
INSERT INTO brands (brand_name) VALUES ('TeamGroup')
/
INSERT INTO brands (brand_name) VALUES ('Sapphire')
/
INSERT INTO brands (brand_name) VALUES ('XFX')
/
INSERT INTO brands (brand_name) VALUES ('PowerColor')
/
INSERT INTO brands (brand_name) VALUES ('DeepCool')
/
INSERT INTO brands (brand_name) VALUES ('Arctic')
/
INSERT INTO brands (brand_name) VALUES ('Thermalright')
/
INSERT INTO brands (brand_name) VALUES ('be quiet!')
/
INSERT INTO brands (brand_name) VALUES ('Noctua')
/
INSERT INTO brands (brand_name) VALUES ('NZXT')
/
INSERT INTO brands (brand_name) VALUES ('Lian Li')
/
INSERT INTO brands (brand_name) VALUES ('Samsung')
/
INSERT INTO brands (brand_name) VALUES ('Lexar')
/
INSERT INTO brands (brand_name) VALUES ('Western Digital')
/
INSERT INTO brands (brand_name) VALUES ('Fractal Design')
/
INSERT INTO brands (brand_name) VALUES ('Montech')
/
INSERT INTO brands (brand_name) VALUES ('Cougar')
/
INSERT INTO brands (brand_name) VALUES ('Cooler Master')
/
INSERT INTO brands (brand_name) VALUES ('Phanteks')
/
INSERT INTO brands (brand_name) VALUES ('Kolink')
/
INSERT INTO brands (brand_name) VALUES ('Seasonic')
/

-- ---------------------------------------------------------------------
-- Προϊόντα: ένα PL/SQL block ανά προϊόν (το RETURNING δίνει το νέο id στα specs)
-- ---------------------------------------------------------------------

-- CPU
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 3600', 79.9, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 3600X', 94.9, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 3700X', 129, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 3800X', 145, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 3900X', 219, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 3950X', 299, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 5500', 82.9, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 5600', 109.9, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 5600G', 119.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 5600X', 124.9, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '76', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 5700G', 159, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 5700X', 154.9, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '76', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 5700X3D', 219, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 5800X', 179, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '142', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 5800X3D', 319, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 5900X', 249, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '142', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 5950X', 329, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '142', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 7600', 184.9, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '88', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 7600X', 199.9, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '142', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 7700', 269, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '88', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 7700X', 289, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '105', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '142', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 7800X3D', 399, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 7900X', 359, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '230', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 7900X3D', 449, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 7950X', 489, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '230', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 7950X3D', 579, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 8600G', 179, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 8700G', 269, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 5 9600X', 229, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '88', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 9700X', 329, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '88', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 7 9800X3D', 519, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 9900X', 429, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'AMD'), 'Ryzen 9 9950X', 599, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '230', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i3-8100', 59, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-8400', 79, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-8600K', 99, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-8700K', 139, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i3-9100F', 54.9, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-9400F', 79.9, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-9600K', 109, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-9700K', 159, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-9900K', 229, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '119', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i3-10100F', 64.9, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-10400F', 89.9, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-10600K', 129, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-10700K', 189, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '229', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-10900K', 259, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '250', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-11400F', 99.9, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '154', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-11600K', 144.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '251', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-11700K', 209, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '251', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-11900K', 269, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '251', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i3-12100F', 79.9, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '58', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '89', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-12400F', 114.9, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '18', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '117', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-12600K', 169, 1)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-12700K', 239, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '25', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '190', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-12900K', 319, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '241', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i3-13100F', 94.9, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '58', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '89', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-13400F', 149, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '148', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-13600K', 229, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '14', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '181', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-13700K', 319, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '253', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-13900K', 439, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '36', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '253', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-14400F', 159, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '4.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '65', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '148', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'false', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i5-14600K', 249, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '14', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '181', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i7-14700K', 369, 1)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '28', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '33', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '253', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core i9-14900K', 489, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '6.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '36', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '253', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 1, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core Ultra 5 245K', 299, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '14', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '14', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '4.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '159', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core Ultra 7 265K', 399, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '250', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CPU', (SELECT brand_id FROM brands WHERE brand_name = 'Intel'), 'Core Ultra 9 285K', 619, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cores', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'threads', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'base_clock_ghz', 0, '3.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_ghz', 0, '5.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cache_l3_mb', 0, '36', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_base_w', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_max_w', 0, '250', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_support', 0, 'DDR5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'has_integrated_graphics', 0, 'true', 'BOOL', 'N');
END;
/

-- MOTHERBOARD
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'B450 TOMAHAWK MAX II', 99.9, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B450', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4133', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC892', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '4+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'A520M K V2', 54.9, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'A520', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '233', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '198', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5100', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC887', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '4+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG B550 TOMAHAWK', 144.9, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B550', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5100', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps + 1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '10+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'TUF GAMING B550-PLUS WIFI II', 149, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B550', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4866', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC S1200A', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '8+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Yellow', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B550M DS3H', 89.9, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B550', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4733', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC887', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '5+3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'B550M Pro4', 104.9, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B550', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4733', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX B550-I GAMING', 199, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B550', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Mini-ITX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5100', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'SupremeFX S1220A', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '8+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG CROSSHAIR VIII DARK HERO', 349, 23)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'X570', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5100', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps + 1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'SupremeFX S1220', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'A620M-HDV/M.2+', 94.9, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'A620', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '226', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '6400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B650 AORUS ELITE AX', 199, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG B650 TOMAHAWK WIFI', 194.9, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'TUF GAMING B650-PLUS WIFI', 189, 23)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC S1200A', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '12+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B650M GAMING X AX', 159, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'B650E PG RIPTIDE WIFI', 219, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B850 AORUS ELITE WIFI7 ICE', 239, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B850', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MPG X670E CARBON WIFI', 389, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'X670E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7800', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '18+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX X870-A GAMING WIFI', 339, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'X870', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'ROG SupremeFX ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+2+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG X870 TOMAHAWK WIFI', 299, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'X870', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX B650E-I GAMING WIFI', 279, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'AM5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B650E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Mini-ITX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '96', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '6400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'ROG SupremeFX ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '10+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B365M DS3H', 74.9, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B365', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '226', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '205', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '2666', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC887', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '4+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MPG Z390 GAMING PLUS', 129, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z390', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC892', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '8+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX Z390-E GAMING', 179, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1151', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z390', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4266', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'SupremeFX S1220A', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '8+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'PRIME H510M-K', 69.9, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'H510', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '226', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '203', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG B560M BAZOOKA', 109, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B560', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5066', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Green', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'Z590 AORUS ELITE AX', 169, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1200', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z590', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1220-VB', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '12+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'PRIME H610M-K D4', 74.9, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'H610', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '234', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '203', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '1Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'PRO B660M-A DDR4', 119, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B660', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '4800', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '12+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B760M DS3H DDR4', 104.9, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B760', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'Micro-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5333', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '6+2+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'TUF GAMING B760-PLUS WIFI D4', 164.9, 1)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B760', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5333', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '12+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'PRO Z690-A DDR4', 169, 23)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z690', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '5200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '3.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG B760 TOMAHAWK WIFI', 189, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B760', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '12+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'B760 AORUS ELITE AX', 184.9, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'B760', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX Z790-H GAMING WIFI', 269, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z790', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7800', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'ROG SupremeFX ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG Z790 TOMAHAWK WIFI', 249, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z790', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '7200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 6E', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'Z790 AORUS MASTER X', 489, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1700', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z790', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'E-ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '259', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8266', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 4, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '10Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '14', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1220-VB', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '20+1+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'PRO Z890-P WIFI', 239, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z890', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '9200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC897', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '14+1+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'Z890 AORUS ELITE WIFI7', 289, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z890', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '9200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1220', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+1+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG STRIX Z890-F GAMING WIFI', 389, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z890', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '8600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 4, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'ROG SupremeFX ALC4080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '16+1+2+2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('MOTHERBOARD', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'Z890 Steel Legend WiFi', 269, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'socket', 0, 'LGA 1851', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Z890', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '305', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '244', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_gb', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_memory_speed_mhz', 0, '9466', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x16_slots', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_x1_slots', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 0, '5.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 1, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 2, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'm2_slots_gen', 3, '4.0', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_ports', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'lan_speed', 0, '2.5Gbps', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wifi', 0, 'Wi-Fi 7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bluetooth', 0, '5.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_ports_rear', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_rear', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_header', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'audio_codec', 0, 'Realtek ALC1220', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vrm_phases', 0, '18+1+1+1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb_headers_12v', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'argb_headers_5v', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_headers', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'bios_flashback', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White/Silver', 'TEXT', 'N');
END;
/

-- RAM
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance LPX 16GB (2x8GB) DDR4-3200 CL16', 39.9, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-18-18-36', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '31', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'FURY Beast 16GB (2x8GB) DDR4-3200 CL16', 41.9, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-18-18', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '34', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Aegis 16GB (2x8GB) DDR4-3200 CL16', 34.9, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-18-18-38', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '31', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Trident Z RGB 16GB (2x8GB) DDR4-3200 CL16', 54.9, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-18-18-38', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '44', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance RGB Pro 16GB (2x8GB) DDR4-3600 CL18', 56.9, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '18', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '18-22-22-42', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '51', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance LPX 32GB (2x16GB) DDR4-3200 CL16', 64.9, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-20-20-38', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '31', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Ripjaws V 32GB (2x16GB) DDR4-3600 CL16', 74.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-19-19-39', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '42', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'FURY Beast RGB 32GB (2x16GB) DDR4-3600 CL18', 79.9, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '18', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '18-22-22', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '41', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance LPX 64GB (2x32GB) DDR4-3200 CL16', 129, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '3200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '16-20-20-38', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '31', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'FURY Beast 16GB (2x8GB) DDR5-5200 CL40', 59.9, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '5200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '40', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '40-40-40', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.25', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '35', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Crucial'), 'Pro 32GB (2x16GB) DDR5-5600 CL46', 89.9, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '5600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '46', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '46-45-45', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.1', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance 32GB (2x16GB) DDR5-6000 CL30', 114.9, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-36-36-76', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '35', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Grey', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Flare X5 32GB (2x16GB) DDR5-6000 CL30', 112.9, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-38-38-96', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '33', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Trident Z5 Neo RGB 32GB (2x16GB) DDR5-6000 CL30', 124.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-38-38-96', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '44', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance RGB 32GB (2x16GB) DDR5-6000 CL30 White', 129, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-36-36-76', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '45', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'FURY Beast RGB 32GB (2x16GB) DDR5-6000 CL30', 119, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-36-36', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '42', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'TeamGroup'), 'T-Force Delta RGB 32GB (2x16GB) DDR5-6400 CL32', 122, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '32-39-39-84', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.35', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '46', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Trident Z5 RGB 32GB (2x16GB) DDR5-7200 CL34', 149, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '7200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '34', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '34-45-45-115', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '44', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Vengeance 64GB (2x32GB) DDR5-6000 CL30', 219, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-36-36-76', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '35', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'G.Skill'), 'Trident Z5 Neo RGB 64GB (2x32GB) DDR5-6000 CL30', 234, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '30', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '30-40-40-96', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '44', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('RAM', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'Dominator Titanium RGB 64GB (2x32GB) DDR5-6400 CL32', 279, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'DDR5', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '64', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modules', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'module_capacity_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'speed_mhz', 0, '6400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cas_latency', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'timings', 0, '32-40-40-84', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'voltage_v', 0, '1.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '57', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'xmp_support', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expo_support', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/

-- GPU
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'GeForce RTX 3060 VENTUS 2X 12G OC', 259, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 3060', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '1807', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '235', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '124', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '42', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 3060 Ti GAMING OC 8G', 319, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 3060 Ti', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '1740', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '282', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '117', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '41', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'Dual GeForce RTX 4060 OC Edition 8GB', 299, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4060', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2535', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '227', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '123', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '115', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 4060 AERO OC 8G', 329, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4060', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '281', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '114', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '38', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '115', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'GeForce RTX 4060 Ti VENTUS 2X BLACK 8G OC', 389, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4060 Ti', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2565', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '199', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '42', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ProArt GeForce RTX 4060 Ti OC Edition 16GB', 479, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4060 Ti', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2685', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '300', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '165', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Gold', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 4070 WINDFORCE OC 12G', 529, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4070', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2490', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '261', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '126', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 4070 SUPER WINDFORCE OC 12G', 599, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4070 SUPER', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2505', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '261', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '126', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12VHPWR)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'TUF Gaming GeForce RTX 4070 SUPER OC Edition 12GB', 659, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4070 SUPER', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2595', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '301', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '139', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '63', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.15', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12VHPWR)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'GeForce RTX 4070 Ti SUPER 16G GAMING X SLIM', 829, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4070 Ti SUPER', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2670', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '307', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '51', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '285', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12VHPWR)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 4080 SUPER GAMING OC 16G', 1069, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4080 SUPER', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2595', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '342', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '75', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.75', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12VHPWR)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG Strix GeForce RTX 4090 OC Edition 24GB', 1999, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 4090', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6X', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '384', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2640', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '358', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '149', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '70', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12VHPWR)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'GeForce RTX 5070 12G VENTUS 2X OC', 629, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 5070', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2542', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '236', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '126', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '250', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12V-2x6)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'GeForce RTX 5070 Ti GAMING OC 16G', 879, 3)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 5070 Ti', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2588', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '340', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '70', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '300', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12V-2x6)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'TUF Gaming GeForce RTX 5080 OC Edition 16GB', 1199, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 5080', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2730', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '348', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '146', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '72', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12V-2x6)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'GeForce RTX 5090 32G SUPRIM SOC', 2399, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'NVIDIA', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'GeForce RTX 5090', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '32', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR7', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '512', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2565', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '359', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '76', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '575', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12V-2x6)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'DLSS 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'PULSE AMD Radeon RX 6600 8GB', 199, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 6600', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2491', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '193', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '40', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '132', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'XFX'), 'Speedster SWFT 210 Radeon RX 6650 XT Core 8GB', 239, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 6650 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2635', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '241', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '131', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '41', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '176', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'PowerColor'), 'Fighter AMD Radeon RX 6750 XT 12GB', 329, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 6750 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '228', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '109', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '40', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '250', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'PULSE AMD Radeon RX 7600 8GB', 269, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7600', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2755', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '107', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '44', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '165', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'Radeon RX 7600 XT GAMING OC 16G', 339, 20)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7600 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2810', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '281', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '117', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '190', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'PURE AMD Radeon RX 7700 XT 12GB', 429, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7700 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2584', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '129', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '52', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '245', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'PowerColor'), 'Hellhound AMD Radeon RX 7800 XT 16GB', 499, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7800 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2520', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '322', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '134', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '263', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'NITRO+ AMD Radeon RX 7800 XT 16GB', 529, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7800 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2565', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '62', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '288', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Silver/Grey', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'XFX'), 'Radeon RX 7900 GRE Gaming 16GB', 559, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7900 GRE', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2395', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '335', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '130', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '52', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '260', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'PULSE AMD Radeon RX 7900 XT 20GB', 699, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7900 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '20', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '313', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '134', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '53', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.7', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '331', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Red', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'XFX'), 'Speedster MERC 310 AMD Radeon RX 7900 XTX Black 24GB', 919, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 7900 XTX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '24', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '384', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2615', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '344', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '57', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '355', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '3x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 3', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'PowerColor'), 'Hellhound AMD Radeon RX 9060 XT 8GB', 319, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 9060 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '3130', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '310', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '48', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'PURE AMD Radeon RX 9060 XT 16GB', 389, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 9060 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '3290', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '124', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '46', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'Radeon RX 9070 GAMING OC 16G', 619, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 9070', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '288', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '132', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '50', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'Sapphire'), 'NITRO+ AMD Radeon RX 9070 XT 16GB', 729, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'AMD', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Radeon RX 9070 XT', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '16', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '3060', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 5.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '331', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '128', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '66', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '3.2', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '330', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '1x 16-pin (12V-2x6)', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'FSR 4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Silver/Grey', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'Arc A750 Challenger D 8GB OC', 219, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'Intel', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Arc A750', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '256', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x16', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '271', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '132', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '48', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.4', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '225', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Dual Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'XeSS', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('GPU', (SELECT brand_id FROM brands WHERE brand_name = 'ASRock'), 'Arc B580 Steel Legend 12GB OC', 299, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset_brand', 0, 'Intel', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'chipset', 0, 'Arc B580', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_gb', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'vram_type', 0, 'GDDR6', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'memory_bus_bit', 0, '192', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'boost_clock_mhz', 0, '2800', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_interface', 0, 'PCIe 4.0 x8', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '298', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '131', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'thickness_mm', 0, '51', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'slots_thickness', 0, '2.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tdp_w', 0, '190', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'recommended_psu_w', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'power_connectors', 0, '2x 8-pin', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'cooling_type', 0, 'Triple Fan', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'hdmi_ports', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'displayport_ports', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_displays', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'ray_tracing', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'upscaling_tech', 0, 'XeSS 2', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/

-- COOLER
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'DeepCool'), 'AG400', 24.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '31.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Arctic'), 'Freezer 36 ARGB', 34.9, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '159', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '28.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Thermalright'), 'Peerless Assassin 120 SE', 39.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '155', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '265', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '25.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Thermalright'), 'Phantom Spirit 120 EVO', 49.9, 1)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '157', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '27.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'Pure Rock 2 Black', 39.9, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '155', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '26.8', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'DeepCool'), 'AK620 Digital', 74.9, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '162', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '260', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '28.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'Dark Rock Pro 5', 89.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '168', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '270', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '23.3', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Noctua'), 'NH-D15 chromax.black', 114.9, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '165', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '24.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Noctua'), 'NH-L9i-17xx Low Profile', 49.9, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'Air', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '37', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '95', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '92', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '23.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Brown/Silver', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Arctic'), 'Liquid Freezer III 240', 79.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '68', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '300', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '25.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Arctic'), 'Liquid Freezer III 360 A-RGB', 109.9, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '68', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '350', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '25.5', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'DeepCool'), 'LS520 SE 240mm', 84.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '55', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '32.9', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'iCUE LINK TITAN 360 RX RGB', 179, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '56', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '350', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '36.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'NZXT'), 'Kraken 240 RGB', 159, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '56', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '30.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'NZXT'), 'Kraken Elite 360 RGB', 279, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '60', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '350', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '30.6', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('COOLER', (SELECT brand_id FROM brands WHERE brand_name = 'Lian Li'), 'Galahad II Trinity 360 SL-INF', 189, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'type', 0, 'AIO', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 0, 'AM4', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 1, 'AM5', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 2, 'LGA 1151', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 3, 'LGA 1200', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 4, 'LGA 1700', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_sockets', 5, 'LGA 1851', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '62', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'radiator_size_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_tdp_w', 0, '350', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_count', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_noise_db', 0, '29.0', 'DEC', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'rgb', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/

-- STORAGE
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'A400 480GB SATA 2.5"', 34.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '480', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, '2.5"', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'SATA III', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '3', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Crucial'), 'BX500 1TB SATA 2.5"', 59.9, 14)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, '2.5"', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'SATA III', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '540', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'QLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '3', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '870 EVO 1TB SATA 2.5"', 84.9, 24)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, '2.5"', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'SATA III', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '560', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '530', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '870 EVO 2TB SATA 2.5"', 149, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, '2.5"', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'SATA III', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '560', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '530', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Crucial'), 'P3 500GB M.2 NVMe', 39.9, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 3.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '3500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '1900', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'QLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '110', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '980 1TB M.2 NVMe', 69.9, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 3.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '3500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '3000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Lexar'), 'NM620 1TB M.2 NVMe', 54.9, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 3.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '3500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '3000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'NV3 1TB M.2 NVMe', 59.9, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '4000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'QLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '3', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Western Digital'), 'WD Blue SN580 1TB M.2 NVMe', 64.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '4150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '4150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Western Digital'), 'WD Black SN770 1TB M.2 NVMe', 72.9, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '5150', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '4900', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'KC3000 1TB M.2 NVMe', 84.9, 12)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '800', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '990 PRO 1TB M.2 NVMe', 99.9, 7)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6900', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Kingston'), 'NV3 2TB M.2 NVMe', 109, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '6000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '5000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'QLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '640', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '3', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Lexar'), 'NM790 2TB M.2 NVMe', 124.9, 8)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Western Digital'), 'WD Black SN850X 2TB M.2 NVMe', 149, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7300', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '990 PRO 2TB M.2 NVMe', 159, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6900', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '990 PRO 4TB M.2 NVMe', 299, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '4000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 4.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '4.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '7450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '6900', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '2400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Crucial'), 'T700 1TB M.2 NVMe PCIe 5.0', 159, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 5.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '11700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '9500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '600', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Crucial'), 'T705 2TB M.2 NVMe PCIe 5.0 Heatsink', 269, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 5.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '14500', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '12700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('STORAGE', (SELECT brand_id FROM brands WHERE brand_name = 'Samsung'), '9100 PRO 2TB M.2 NVMe PCIe 5.0', 259, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'capacity_gb', 0, '2000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'M.2 2280', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'interface', 0, 'PCIe 5.0 x4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_version', 0, '5.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'read_speed_mb_s', 0, '14700', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'write_speed_mb_s', 0, '13400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'nand_type', 0, 'TLC', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'dram_cache', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'heatsink', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'tbw', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
END;
/

-- CASE
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'NZXT'), 'H6 Flow', 109.9, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Dual-Chamber Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '365', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '163', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '415', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '287', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '435', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'NZXT'), 'H5 Flow (2024)', 89.9, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '410', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '430', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '225', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '465', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), '4000D Airflow', 94.9, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '453', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '230', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '466', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), '5000D Airflow', 149, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '420', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '225', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '520', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '245', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '520', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Lian Li'), 'O11 Dynamic EVO', 169, 25)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Dual-Chamber Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '426', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '167', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '465', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '285', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '459', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Lian Li'), 'LANCOOL 216 RGB', 104.9, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '392', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '180', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '220', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '481', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '235', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '491', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Fractal Design'), 'North Charcoal Black', 139, 21)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '355', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '255', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '447', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '215', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '469', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black/Walnut', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Montech'), 'AIR 903 MAX', 79.9, 10)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '180', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '9', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '478', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '230', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '493', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'Pure Base 500DX', 99.9, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '369', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '190', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '225', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '232', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '463', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Cougar'), 'FV150 RGB', 74.9, 0)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Dual-Chamber Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '180', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '210', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '415', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '300', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '400', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'DeepCool'), 'CH370', 59.9, 6)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Micro-ATX Mini-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '320', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '165', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '413', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '215', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '431', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'Prime AP201 Mesh', 79.9, 23)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Micro-ATX Mini-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '338', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '170', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '180', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '460', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '205', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '350', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Mesh', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Cooler Master'), 'MasterBox NR200P', 89.9, 15)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mini-ITX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '330', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '153', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '130', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '280', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '92', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '1', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '376', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '185', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '292', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Phanteks'), 'NV7', 219, 5)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Full-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'E-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 3, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '450', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '185', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '255', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '0', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '532', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '253', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '586', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('CASE', (SELECT brand_id FROM brands WHERE brand_name = 'Kolink'), 'Observatory HF Mesh ARGB', 49.9, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'case_type', 0, 'Mid-Tower', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 0, 'ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 1, 'Micro-ATX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'supported_mobo_form_factors', 2, 'Mini-ITX', 'TEXT', 'Y');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_gpu_length_mm', 0, '330', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_cpu_cooler_height_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_psu_length_mm', 0, '180', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_top_mm', 0, '240', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_front_mm', 0, '360', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_radiator_rear_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'included_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'max_fans', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'expansion_slots', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_2_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'drive_bays_3_5', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '390', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'width_mm', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'height_mm', 0, '449', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'side_panel', 0, 'Tempered Glass', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'usb_c_front', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/

-- PSU
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG A550BN 550W', 49.9, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Bronze', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Non-Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 2.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'System Power 10 550W', 54.9, 22)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '550', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Bronze', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Non-Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 2.52', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG A650BN 650W', 57.9, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Bronze', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Non-Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 2.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'CX650 650W', 62.9, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Bronze', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Non-Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '125', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 2.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Seasonic'), 'G12 GC-650 650W', 74.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '650', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Non-Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 2.4', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '2', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Gigabyte'), 'UD750GM 750W', 89.9, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '5', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'RM750e (2025) 750W', 109, 11)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Seasonic'), 'FOCUS GX-750 ATX 3.0 750W', 119, 17)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'MSI'), 'MAG A850GL PCIE5 850W', 114.9, 4)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'RM850x (2024) 850W', 144.9, 13)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'Pure Power 12 M 850W', 129, 1)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '120', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'ASUS'), 'ROG Strix 850W White Edition', 159, 2)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '850', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'White', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'RM1000x (2024) 1000W', 179, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Seasonic'), 'VERTEX GX-1000 1000W', 194.9, 9)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Gold', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '160', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '18', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '12', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'be quiet!'), 'Dark Power 13 1000W', 249, 16)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '1000', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Titanium', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '175', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '4', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '13', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '135', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'false', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'HX1200i 1200W', 269, 19)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '1200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Platinum', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'ATX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '200', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.0', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '6', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '140', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '10', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/
DECLARE
    v_id products.product_id%TYPE;
BEGIN
    INSERT INTO products (category_code, brand_id, model, price, stock)
    VALUES ('PSU', (SELECT brand_id FROM brands WHERE brand_name = 'Corsair'), 'SF750 (2024) 750W SFX', 169, 18)
    RETURNING product_id INTO v_id;
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'wattage', 0, '750', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'efficiency_rating', 0, '80+ Platinum', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'modularity', 0, 'Full Modular', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'form_factor', 0, 'SFX', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'length_mm', 0, '100', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'atx_version', 0, 'ATX 3.1', 'TEXT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_5_12vhpwr', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'pcie_8pin_connectors', 0, '3', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'sata_connectors', 0, '8', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'fan_size_mm', 0, '92', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'zero_rpm_mode', 0, 'true', 'BOOL', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'warranty_years', 0, '7', 'INT', 'N');
    INSERT INTO product_specs (product_id, spec_key, list_index, spec_value, value_type, is_list) VALUES (v_id, 'color', 0, 'Black', 'TEXT', 'N');
END;
/

-- ---------------------------------------------------------------------
-- Δοκιμαστικοί πελάτες (ο κωδικός αποθηκεύεται μόνο ως PBKDF2 hash)
-- ---------------------------------------------------------------------
INSERT INTO customers (email, password_hash, first_name, last_name, phone, address, city, zip)
VALUES ('demo@omnirig.gr', 'pbkdf2$60000$bEEDF1FmkA+L0FNcrGBByw==$brlCFIa1XwFTOcvD4WR4mgwQuIBROuOl3vURfEsU8X4=', 'Γιώργος', 'Παπαδόπουλος', '6971234567', 'Τσιμισκή 45', 'Θεσσαλονίκη', '54623')
/
INSERT INTO customers (email, password_hash, first_name, last_name, phone, address, city, zip)
VALUES ('test@omnirig.gr', 'pbkdf2$60000$8gaiOeaKJdYRv3X4BP5uLw==$EeWR51YcbGRZi8UkYpD3PDCjOb8ECJliGyOWBpCXc3s=', 'Μαρία', 'Νικολάου', '6987654321', 'Εγνατία 112', 'Θεσσαλονίκη', '54622')
/

-- ---------------------------------------------------------------------
-- Δοκιμαστικές παραγγελίες: η κεφαλίδα με INSERT, τα προϊόντα και τα σύνολα
-- από τις διαδικασίες sp_add_order_item και sp_finalize_order
-- ---------------------------------------------------------------------
DECLARE
    v_order orders.order_id%TYPE;

    FUNCTION product_id_of(p_brand VARCHAR2, p_model VARCHAR2) RETURN NUMBER IS
        v_id NUMBER;
    BEGIN
        SELECT p.product_id INTO v_id
          FROM products p JOIN brands b ON b.brand_id = p.brand_id
         WHERE b.brand_name = p_brand AND p.model = p_model;
        RETURN v_id;
    END;
BEGIN
    INSERT INTO orders (customer_id, first_name, last_name, email, phone, ship_address, ship_city, ship_zip, shipping_method, payment_method)
    VALUES ((SELECT customer_id FROM customers WHERE email = 'demo@omnirig.gr'),
            'Γιώργος', 'Παπαδόπουλος', 'demo@omnirig.gr', '6971234567', 'Τσιμισκή 45', 'Θεσσαλονίκη', '54623', 'COURIER', 'CARD')
    RETURNING order_id INTO v_order;
    sp_add_order_item(v_order, product_id_of('AMD', 'Ryzen 5 3600'), 1);
    sp_add_order_item(v_order, product_id_of('ASRock', 'Arc A750 Challenger D 8GB OC'), 1);
    sp_finalize_order(v_order);

    INSERT INTO orders (customer_id, first_name, last_name, email, phone, ship_address, ship_city, ship_zip, shipping_method, payment_method)
    VALUES ((SELECT customer_id FROM customers WHERE email = 'demo@omnirig.gr'),
            'Γιώργος', 'Παπαδόπουλος', 'demo@omnirig.gr', '6971234567', 'Τσιμισκή 45', 'Θεσσαλονίκη', '54623', 'PICKUP', 'COD')
    RETURNING order_id INTO v_order;
    sp_add_order_item(v_order, product_id_of('Corsair', 'Dominator Titanium RGB 64GB (2x32GB) DDR5-6400 CL32'), 2);
    sp_finalize_order(v_order);

    INSERT INTO orders (customer_id, first_name, last_name, email, phone, ship_address, ship_city, ship_zip, shipping_method, payment_method)
    VALUES ((SELECT customer_id FROM customers WHERE email = 'test@omnirig.gr'),
            'Μαρία', 'Νικολάου', 'test@omnirig.gr', '6987654321', 'Εγνατία 112', 'Θεσσαλονίκη', '54622', 'COURIER', 'BANK')
    RETURNING order_id INTO v_order;
    sp_add_order_item(v_order, product_id_of('AMD', 'Ryzen 5 5600'), 1);
    sp_add_order_item(v_order, product_id_of('Corsair', 'Vengeance RGB 32GB (2x16GB) DDR5-6000 CL30 White'), 1);
    sp_finalize_order(v_order);
END;
/

COMMIT
/
