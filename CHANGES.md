# Αλλαγές: Σύνδεση με τη βάση Oracle (Hibernate)

Αυτό το αρχείο περιγράφει τι άλλαξε στο project για να δουλεύει με πραγματική βάση αντί για τα mock services.
Για την εγκατάσταση από την αρχή δες και το [README.md](README.md).

---

## TL;DR

- Η βάση είναι η **Oracle 12c του τμήματος** (dblabs), **όχι PostgreSQL**. Χρειάζεται **VPN της σχολής**.
- Όλα τα `TODO (Backend)` υλοποιήθηκαν: κατάλογος, login/εγγραφή, παραγγελίες, saved builds, Admin CRUD, audit log, reports, concurrency.
- Τα `MockProductService` / `MockAuthService` **σβήστηκαν**. Τα δεδομένα έρχονται πλέον όλα από τη βάση.
- **Δεν υπάρχει πια `module-info.java`.** Η εφαρμογή ξεκινάει από το `com.omnirig.Launcher` και όχι από το `Main`.
- Το σχήμα και τα δεδομένα βρίσκονται στα SQL scripts του φακέλου `db/`.

---

## 1. Πώς το τρέχεις

1. Σύνδεση στο **VPN της σχολής**.
2. Αντίγραψε το `.env.example` σε `.env` (δίπλα στο `pom.xml`) και βάλε τα στοιχεία της βάσης:
   ```env
   DB_URL=jdbc:oracle:thin:@192.168.6.21:1521:dblabs
   DB_USER=...
   DB_PASSWORD=...
   GEMINI_API_KEY=...
   ```
   Το `.env` δεν ανεβαίνει στο git, οπότε τα στοιχεία σύνδεσης δεν υπάρχουν στο repo: **ζήτα τα από τον συνεργάτη σου**. Η βάση της ομάδας βρίσκεται στο δικό του schema.
3. Η βάση είναι ήδη στημένη. Αν θες επαναφορά στην αρχική κατάσταση, τρέξε στον SQL Developer (Run Script / F5) τα `db/00` → `db/04` με τη σειρά.
4. Run στη `main()` του **`com.omnirig.Launcher`**.
5. Στο VS Code, μετά το pull: `Ctrl+Shift+P` → **Java: Clean Java Language Server Workspace**. Άλλαξαν το `pom.xml` και τα modules, και χωρίς αυτό ο editor δείχνει ψεύτικα σφάλματα.

**Λογαριασμοί δοκιμής:** `demo@omnirig.gr` / `1234`, `test@omnirig.gr` / `test`, admin `admin@omnirig.gr` / `admin123`.

---

## 2. Βάση δεδομένων (`db/`)

| Αρχείο | Περιεχόμενο |
|---|---|
| `00_drop.sql` | Σβήνει όλο το σχήμα (επαναφορά) |
| `01_tables.sql` | 10 πίνακες, sequences, constraints, indexes, κατηγορίες |
| `02_procedures.sql` | 3 stored procedures |
| `03_triggers.sql` | 4 triggers |
| `04_data.sql` | 229 προϊόντα (από τα JSON στο `db/data/`), 2 πελάτες, 3 παραγγελίες |

**Πίνακες:** `categories`, `brands`, `products`, `product_specs`, `customers`, `orders`, `order_items`, `saved_builds`, `saved_build_items`, `audit_log`.

Σημεία σχεδίασης:
- **Specs:** τα τεχνικά χαρακτηριστικά **δεν** είναι JSON μέσα σε στήλη. Είναι μία γραμμή ανά χαρακτηριστικό στο `product_specs`, και οι λίστες (π.χ. `supported_sockets`) γίνονται πολλές γραμμές με `list_index`. Έτσι ισχύει η 1NF. Στη Java συνεχίζουν να εμφανίζονται ως `Map<String, Object>` μέσω `product.getSpecs()`, οπότε ο PC Builder και το `CompatibilityEngine` **δεν άλλαξαν**.
- **Κατασκευαστές:** είναι ξεχωριστός πίνακας `brands`.
- **Παραγγελίες:** κρατούν δικά τους στοιχεία αποστολής, όπως ήταν τη στιγμή της αγοράς, και επιτρέπουν αγορές επισκέπτη.

**Stored procedures:**
- `sp_add_order_item`: κλειδώνει τη γραμμή του προϊόντος (`SELECT … FOR UPDATE`), ελέγχει το απόθεμα, το μειώνει και γράφει τη γραμμή παραγγελίας
- `sp_finalize_order`: υπολογίζει υποσύνολο, μεταφορικά και αντικαταβολή, και θέτει την παραγγελία σε `CONFIRMED`
- `sp_delete_product`: αρνείται να σβήσει προϊόν που υπάρχει σε παραγγελίες

**Triggers:**
- `trg_products_audit`, `trg_orders_audit`, `trg_customers_audit`: γράφουν αυτόματα στο `audit_log`
- `trg_customers_normalize`: μετατρέπει το email σε πεζά

---

## 3. Νέα αρχεία Java

```
com.omnirig
├── Launcher                        # νέο σημείο εκκίνησης (λόγω αφαίρεσης module-info)
├── db
│   ├── HibernateUtil               # SessionFactory + inTransaction(...) / withSession(...)
│   └── DbErrors                    # σφάλμα Oracle -> φιλικό μήνυμα για τον χρήστη
├── models (entities)
│   ├── Product                     # έγινε @Entity (το ίδιο API για το UI)
│   ├── Brand, ProductSpec
│   ├── Customer, CustomerOrder, OrderItem
│   ├── PcBuild                     # αποθηκευμένο build (το SavedBuild record μένει για το UI)
│   └── AuditLogEntry               # @Immutable, μόνο ανάγνωση
├── services
│   ├── HibernateProductService     # αντί για MockProductService
│   ├── HibernateAuthService        # αντί για MockAuthService (κωδικοί με PBKDF2 hash)
│   ├── OrderService                # checkout μέσω των stored procedures + ιστορικό
│   ├── SavedBuildService           # αντί για το in-memory savedBuildsByEmail
│   ├── AdminQueryService           # audit log + οι 6 αναφορές (HQL)
│   └── ConcurrencyDemoService      # πραγματικό stress test με 2 Hibernate Sessions
└── utils
    ├── EnvConfig                   # ανάγνωση .env (το χρησιμοποιεί και το GeminiSpecService)
    └── PasswordHasher
```

**Πώς γράφεις κώδικα που πάει στη βάση:**
```java
// ανάγνωση
List<Product> list = HibernateUtil.withSession(s ->
    s.createSelectionQuery("from Product p where p.price < :max", Product.class)
     .setParameter("max", 100.0)
     .getResultList());

// αλλαγή (commit αν πετύχει, αλλιώς rollback)
HibernateUtil.inTransactionVoid(s -> s.persist(entity));

// σφάλμα στο UI
catch (RuntimeException ex) { label.setText(DbErrors.userMessage(ex)); }
```
**Κανόνας:** ποτέ μην κολλάς κείμενο του χρήστη μέσα σε query, πάντα `:παράμετρος` (προστασία από SQL injection). Επίσης μη δείχνεις ποτέ το `ex.getMessage()` της βάσης στον χρήστη, γιατί περιέχει ονόματα πινάκων. Χρησιμοποίησε το `DbErrors.userMessage(ex)`.

---

## 4. Αλλαγές σε υπάρχοντα αρχεία

| Αρχείο | Τι άλλαξε |
|---|---|
| `pom.xml` | + `hibernate-core`, `hibernate-community-dialects` (dialect για Oracle 12c), `ojdbc11`, `orai18n` (ελληνικό charset της βάσης) |
| `Main` | Ελέγχει τη σύνδεση πριν ανοίξει το παράθυρο. Αν δεν υπάρχει VPN, δείχνει μήνυμα. Κλείνει το Hibernate στο `stop()` |
| `Product` | Έγινε `@Entity`. Το `getSpecs()`, `getName()`, `getBrand()` κ.λπ. δουλεύουν όπως πριν. Το `equals`/`hashCode` βασίζονται στο id, ώστε το ίδιο προϊόν να μη μπαίνει δύο φορές στο καλάθι |
| `ProductService` | + `createProduct`, `updateProduct(id, draft)`, `deleteProduct(id)` |
| `CustomerDashboardController` | Χρησιμοποιεί τα Hibernate services. Τα builds αποθηκεύονται στη βάση. Μετά από παραγγελία ξαναφορτώνει τον κατάλογο, για να φαίνεται το νέο απόθεμα |
| `CheckoutController` | `init(cart, user, orderService, onBack, onSuccess)`. Η υποβολή καλεί `OrderService.placeOrder(...)`. Αν τελειώσει το απόθεμα, εμφανίζει το μήνυμα της procedure και κάνει rollback σε όλη την παραγγελία |
| `AccountController` | `init(...)` με επιπλέον `Supplier<List<OrderSummary>>`. Η καρτέλα «Οι παραγγελίες μου» δείχνει πραγματικές παραγγελίες |
| `AdminPanelController` + `admin/*Tab` | Products: CRUD στη βάση (η διαγραφή μέσω `sp_delete_product`). Logs: διαβάζει το `audit_log`. Reports: 6 αναφορές HQL (προστέθηκε η «Δημοφιλέστερα Προϊόντα»). Concurrency: πραγματικές συναλλαγές (βλ. παρακάτω) |
| `AuthModalHelper` | Πιάνει σφάλματα βάσης στο login και στην εγγραφή και δείχνει φιλικό μήνυμα |
| `GeminiSpecService` | Διαβάζει το API key μέσω `EnvConfig` (αφαιρέθηκε ο διπλός κώδικας ανάγνωσης `.env`) |

---

## 5. Τι σβήστηκε

| Αρχείο | Γιατί |
|---|---|
| `module-info.java` | Το Hibernate δεν δουλεύει με το Java module system (έλειπαν συνέχεια εξαρτήσεις). Η εφαρμογή τρέχει στο classpath, γι' αυτό υπάρχει ο `Launcher` |
| `MockProductService`, `MockAuthService` | Αντικαταστάθηκαν από τα Hibernate services |
| `LoginController`, `EmployeeDashboardController`, `Login.fxml`, `EmployeeDashboard.fxml` | Παλιό πρωτότυπο που δεν ανοιγόταν από πουθενά (είχε hardcoded `admin`/`1234`). Το admin login γίνεται από το κανονικό modal με `AdminConfig` |
| Αχρησιμοποίητες μέθοδοι | `Product.getBoolSpec/getDoubleSpec/getListSpec`, `CustomerDashboardController.handleLogin/handleRegister` |

---

## 6. Ταυτόχρονη πρόσβαση (Admin → Concurrency)

Η παλιά προσομοίωση με `ReentrantLock` αντικαταστάθηκε από **δύο πραγματικά Hibernate Sessions** που αγοράζουν ταυτόχρονα το τελευταίο τεμάχιο (το απόθεμα γίνεται προσωρινά 1 και μετά επανέρχεται):

| Σενάριο | Τι δείχνει |
|---|---|
| READ COMMITTED χωρίς κλείδωμα | **Lost update**: πωλούνται 2 τεμάχια ενώ υπήρχε 1 |
| SERIALIZABLE | Η Oracle δίνει `ORA-08177` στη δεύτερη συναλλαγή, που κάνει rollback |
| PESSIMISTIC_WRITE | `SELECT … FOR UPDATE`: η δεύτερη περιμένει, βλέπει απόθεμα 0 και απορρίπτεται |

Η Oracle **δεν υποστηρίζει REPEATABLE READ**, γι' αυτό η παλιά επιλογή έγινε SERIALIZABLE.

---

## 7. Πού καλύπτεται κάθε απαίτηση της εργασίας

| Απαίτηση | Πού |
|---|---|
| ≥5 κανονικοποιημένοι πίνακες στην Oracle | `db/01_tables.sql` (10 πίνακες) |
| Entities, Sessions, HQL, Annotations | `models/`, `db/HibernateUtil`, `services/` |
| Εισαγωγή / τροποποίηση / διαγραφή | Admin → Προϊόντα, εγγραφή/προφίλ/διαγραφή λογαριασμού, saved builds, παραγγελίες |
| Log από trigger | `db/03_triggers.sql` → Admin → Logs |
| ≥5 δυναμικά ερωτήματα | Admin → Αναφορές (6 αναφορές, `AdminQueryService`) |
| Transactions & isolation levels | Admin → Concurrency (`ConcurrencyDemoService`) + checkout (`OrderService`) |
| Stored procedures | `db/02_procedures.sql`, κλήσεις από `OrderService` και `HibernateProductService` |
| Χωρίς metadata της βάσης στη Java | Τα στοιχεία σύνδεσης υπάρχουν μόνο στο `.env`, και τα σφάλματα περνάνε από το `DbErrors` |
