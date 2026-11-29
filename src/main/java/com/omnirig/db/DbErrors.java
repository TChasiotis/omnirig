package com.omnirig.db;

import java.sql.SQLException;

/**
 * Μετατρέπει σφάλματα της βάσης σε φιλικά μηνύματα για τον χρήστη.
 *
 * Ο χρήστης ΔΕΝ βλέπει ποτέ το αρχικό μήνυμα της Oracle (που μπορεί να περιέχει
 * ονόματα πινάκων, constraints ή στηλών). Οι λεπτομέρειες γράφονται μόνο στην
 * κονσόλα για τον προγραμματιστή.
 */
public final class DbErrors {

    /** ORA-08177: can't serialize access for this transaction (σύγκρουση σε SERIALIZABLE). */
    public static final int ORA_SERIALIZATION_FAILURE = 8177;

    private DbErrors() {}

    public static String userMessage(Throwable t) {
        SQLException sql = findSqlException(t);
        if (sql != null) {
            int code = sql.getErrorCode();
            // Σφάλματα που σηκώνουν οι δικές μας stored procedures (RAISE_APPLICATION_ERROR)
            if (code >= 20000 && code <= 20999) {
                return applicationMessage(sql.getMessage());
            }
            switch (code) {
                case ORA_SERIALIZATION_FAILURE:
                    return "Τα δεδομένα άλλαξαν από άλλη συναλλαγή ταυτόχρονα. Η ενέργεια ακυρώθηκε, δοκίμασε ξανά.";
                case 1:
                    return "Υπάρχει ήδη εγγραφή με τα ίδια στοιχεία.";
                case 2292:
                    return "Η εγγραφή χρησιμοποιείται από άλλα δεδομένα και δεν μπορεί να διαγραφεί.";
                case 2290:
                case 1400:
                    return "Τα στοιχεία δεν είναι έγκυρα. Έλεγξε τα πεδία και δοκίμασε ξανά.";
                case 12899:
                    return "Κάποιο πεδίο έχει υπερβολικά μεγάλο κείμενο.";
                case 17002:
                case 12170:
                case 12541:
                case 12543:
                    return "Δεν υπάρχει σύνδεση με τη βάση δεδομένων. Έλεγξε ότι το VPN της σχολής είναι ενεργό.";
                default:
                    break;
            }
        }
        if (t instanceof IllegalArgumentException || t instanceof IllegalStateException) {
            return t.getMessage();
        }
        System.err.println("[DB] Μη αναμενόμενο σφάλμα:");
        t.printStackTrace();
        return "Παρουσιάστηκε σφάλμα στη βάση δεδομένων. Δοκίμασε ξανά.";
    }

    public static boolean isSerializationFailure(Throwable t) {
        SQLException sql = findSqlException(t);
        return sql != null && sql.getErrorCode() == ORA_SERIALIZATION_FAILURE;
    }

    private static SQLException findSqlException(Throwable t) {
        Throwable cur = t;
        int guard = 0;
        while (cur != null && guard++ < 20) {
            if (cur instanceof SQLException sql) return sql;
            cur = cur.getCause();
        }
        return null;
    }

    /** Κρατά μόνο το κείμενο του RAISE_APPLICATION_ERROR (χωρίς «ORA-2000x:» και stack της PL/SQL). */
    private static String applicationMessage(String raw) {
        if (raw == null) return "Η ενέργεια απορρίφθηκε.";
        String firstLine = raw.split("\\R", 2)[0];
        int idx = firstLine.indexOf(": ");
        return idx >= 0 ? firstLine.substring(idx + 2).trim() : firstLine.trim();
    }
}
