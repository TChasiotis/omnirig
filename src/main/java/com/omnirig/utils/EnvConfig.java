package com.omnirig.utils;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Διαβάζει ρυθμίσεις από μεταβλητές περιβάλλοντος ή από το αρχείο .env
 * (στον κεντρικό φάκελο του project, δίπλα στο pom.xml).
 * Οι μεταβλητές περιβάλλοντος έχουν προτεραιότητα.
 */
public final class EnvConfig {

    private static Map<String, String> fileValues;

    private EnvConfig() {}

    public static String get(String key) {
        String env = System.getenv(key);
        if (env != null && !env.isBlank()) return env.trim();
        String val = loadFile().get(key);
        return (val == null || val.isBlank()) ? null : val;
    }

    public static String require(String key) {
        String val = get(key);
        if (val == null) {
            throw new IllegalStateException("Λείπει η ρύθμιση " + key + " από το αρχείο .env (δες το .env.example).");
        }
        return val;
    }

    private static synchronized Map<String, String> loadFile() {
        if (fileValues != null) return fileValues;
        fileValues = new HashMap<>();
        for (Path p : List.of(Path.of(".env"), Path.of(System.getProperty("user.dir"), ".env"))) {
            if (!Files.exists(p)) continue;
            try {
                for (String line : Files.readAllLines(p, StandardCharsets.UTF_8)) {
                    String trimmed = line.trim();
                    if (trimmed.isEmpty() || trimmed.startsWith("#")) continue;
                    int eq = trimmed.indexOf('=');
                    if (eq <= 0) continue;
                    String k = trimmed.substring(0, eq).trim();
                    String v = trimmed.substring(eq + 1).trim();
                    if (v.length() >= 2 && ((v.startsWith("\"") && v.endsWith("\"")) || (v.startsWith("'") && v.endsWith("'")))) {
                        v = v.substring(1, v.length() - 1);
                    }
                    fileValues.putIfAbsent(k, v);
                }
            } catch (IOException ignored) {}
            break;
        }
        return fileValues;
    }
}
