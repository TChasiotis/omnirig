package com.omnirig;

/**
 * Σημείο εκκίνησης για το IDE (Run πάνω στη main).
 *
 * Το project δεν έχει module-info.java (το Hibernate δεν συνεργάζεται καλά με το
 * Java module system). Σε αυτή την περίπτωση η JavaFX απαιτεί η main να βρίσκεται
 * σε κλάση που ΔΕΝ κληρονομεί από Application, γι' αυτό υπάρχει αυτή η κλάση.
 */
public final class Launcher {
    public static void main(String[] args) {
        Main.main(args);
    }
}
