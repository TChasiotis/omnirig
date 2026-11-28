# OmniRig — PC Hardware E-Shop & Compatibility Builder

Desktop εφαρμογή e-commerce και PC Builder σε **Java / JavaFX**, με βάση δεδομένων **Oracle** (dblabs του τμήματος) μέσω **Hibernate ORM**.
Περιλαμβάνει έλεγχο συμβατότητας εξαρτημάτων, εκτίμηση επιδόσεων, Admin Panel με AI Auto-Fill specs (Gemini API), audit log από triggers, δυναμικές αναφορές και σενάριο ταυτόχρονης πρόσβασης.

---

## Γρήγορη εκκίνηση

1. **Απαιτήσεις:** JDK 25, Maven, ενεργό **VPN της σχολής** (η βάση είναι στο 192.168.6.21).
2. **Ρυθμίσεις:** αντίγραψε το `.env.example` σε `.env` (δίπλα στο `pom.xml`) και συμπλήρωσε:
   ```env
   DB_URL=jdbc:oracle:thin:@192.168.6.21:1521:dblabs
   DB_USER=το_username_σου
   DB_PASSWORD=ο_κωδικός_σου
   GEMINI_API_KEY=το_api_key_σου
   ```
   Το `.env` **δεν** ανεβαίνει στο git. Τα στοιχεία σύνδεσης δεν υπάρχουν πουθενά στον κώδικα Java.
3. **Δημιουργία βάσης:** τρέξε στον SQL Developer (Run Script / F5) τα scripts του φακέλου `db/` με τη σειρά `00` → `04`.
   **Προσοχή:** το `00_drop.sql` διαγράφει όλο το σχήμα.
4. **Εκκίνηση εφαρμογής:** τρέξε τη `main()` του `com.omnirig.Launcher` (ή `mvn javafx:run`).

### Λογαριασμοί δοκιμής
| Ρόλος | Email | Κωδικός |
|---|---|---|
| Πελάτης | `demo@omnirig.gr` | `1234` |
| Πελάτης | `test@omnirig.gr` | `test` |
| Διαχειριστής | `admin@omnirig.gr` | `admin123` |

---

## Βάση δεδομένων (φάκελος `db/`)

Τα scripts τρέχουν και από τον SQL Developer (Run Script / F5) με αυτή τη σειρά:

| Αρχείο | Περιεχόμενο |
|---|---|
| `00_drop.sql` | Διαγραφή όλων των αντικειμένων (επαναφορά) |
| `01_tables.sql` | 10 πίνακες σε 3NF, sequences, constraints, indexes, κατηγορίες |
| `02_procedures.sql` | `sp_add_order_item`, `sp_finalize_order`, `sp_delete_product` |
| `03_triggers.sql` | `trg_products_audit`, `trg_orders_audit`, `trg_customers_audit`, `trg_customers_normalize` |
| `04_data.sql` | 229 προϊόντα με specs, 2 δοκιμαστικοί πελάτες, 3 παραγγελίες (μέσω των procedures) |

Τα αρχικά δεδομένα των προϊόντων προέρχονται από τα JSON του φακέλου `db/data/`.

**Πίνακες:** `categories`, `brands`, `products`, `product_specs`, `customers`, `orders`, `order_items`, `saved_builds`, `saved_build_items`, `audit_log`.

---

## Δομή κώδικα

```
com.omnirig
├── Launcher / Main                 # Εκκίνηση (έλεγχος σύνδεσης με τη βάση)
├── db
│   ├── HibernateUtil               # SessionFactory, inTransaction / withSession
│   └── DbErrors                    # Φιλικά μηνύματα σφαλμάτων (χωρίς metadata της βάσης)
├── models                          # Entities: Product, Brand, ProductSpec, Customer,
│                                   #   CustomerOrder, OrderItem, PcBuild, AuditLogEntry
├── services
│   ├── HibernateProductService     # Κατάλογος & CRUD προϊόντων (HQL)
│   ├── HibernateAuthService        # Login / εγγραφή (PBKDF2 hash κωδικών)
│   ├── OrderService                # Παραγγελίες μέσω stored procedures
│   ├── SavedBuildService           # Αποθηκευμένα PC builds
│   ├── AdminQueryService           # Audit log + 6 δυναμικές αναφορές (HQL)
│   ├── ConcurrencyDemoService      # 2 ταυτόχρονες συναλλαγές, isolation levels
│   ├── CompatibilityEngine, BuildAnalyzer, analyzer/
│   └── GeminiSpecService           # AI Auto-Fill τεχνικών χαρακτηριστικών
├── controllers                     # JavaFX controllers (+ admin/, builder/)
└── utils                           # EnvConfig, PasswordHasher, MiniJson, UI helpers
```

## Ασφάλεια

- Όλα τα ερωτήματα είναι HQL με παραμέτρους ή κλήσεις stored procedures: καμία είσοδος χρήστη δεν γίνεται μέρος του κειμένου SQL (προστασία από SQL injection).
- Τα σφάλματα της Oracle δεν εμφανίζονται στον χρήστη (`DbErrors`). Βλέπει μόνο φιλικό μήνυμα, και οι λεπτομέρειες γράφονται στην κονσόλα.
- Οι κωδικοί πελατών αποθηκεύονται ως PBKDF2-SHA256 hash με salt.

## Ταυτόχρονη πρόσβαση (Admin Panel → Concurrency)

Δύο Hibernate Sessions αγοράζουν ταυτόχρονα το τελευταίο τεμάχιο ενός προϊόντος:

| Σενάριο | Αποτέλεσμα |
|---|---|
| READ COMMITTED χωρίς κλείδωμα | **Lost update**: πωλούνται 2 τεμάχια με απόθεμα 1 |
| SERIALIZABLE | Η δεύτερη συναλλαγή παίρνει `ORA-08177` και κάνει rollback |
| PESSIMISTIC_WRITE (`SELECT … FOR UPDATE`) | Η δεύτερη περιμένει, βλέπει απόθεμα 0 και απορρίπτεται |

Η πραγματική ολοκλήρωση παραγγελίας (`sp_add_order_item`) χρησιμοποιεί `SELECT … FOR UPDATE`, άρα δεν επιτρέπει overselling.
