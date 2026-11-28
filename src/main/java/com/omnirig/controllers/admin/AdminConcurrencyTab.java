package com.omnirig.controllers.admin;

import com.omnirig.db.DbErrors;
import com.omnirig.models.Product;
import com.omnirig.services.ConcurrencyDemoService;
import com.omnirig.services.ConcurrencyDemoService.Mode;
import com.omnirig.services.ConcurrencyDemoService.Result;

import javafx.application.Platform;
import javafx.collections.ObservableList;
import javafx.geometry.Pos;
import javafx.scene.Node;
import javafx.scene.control.*;
import javafx.scene.layout.*;
import javafx.util.StringConverter;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

import static com.omnirig.controllers.admin.AdminUiHelper.createCard;
import static com.omnirig.controllers.admin.AdminUiHelper.fieldLbl;

/**
 * Καρτέλα «Concurrency»: δύο πραγματικές ταυτόχρονες συναλλαγές (Hibernate Sessions)
 * προσπαθούν να αγοράσουν το τελευταίο τεμάχιο ενός προϊόντος.
 */
public class AdminConcurrencyTab {

    private static final DateTimeFormatter TIME_FMT = DateTimeFormatter.ofPattern("HH:mm:ss.SSS");

    private final ObservableList<Product> productsList;
    private final ConcurrencyDemoService service;
    private final Runnable onRefreshProducts;

    public AdminConcurrencyTab(ObservableList<Product> productsList, ConcurrencyDemoService service, Runnable onRefreshProducts) {
        this.productsList = productsList;
        this.service = service;
        this.onRefreshProducts = onRefreshProducts;
    }

    public Node build() {
        VBox card = createCard();
        Label title = new Label("Ταυτόχρονη Πρόσβαση - Lost Update & Isolation Levels");
        title.setStyle("-fx-font-size: 16px; -fx-font-weight: bold; -fx-text-fill: #0F172A;");

        Label desc = new Label("Δύο συναλλαγές (Session A και Session B) ξεκινούν την ίδια στιγμή και προσπαθούν να αγοράσουν "
            + "το τελευταίο διαθέσιμο τεμάχιο (απόθεμα = 1) στην πραγματική βάση Oracle. "
            + "Μετά τη δοκιμή το απόθεμα επανέρχεται στην αρχική του τιμή.");
        desc.setWrapText(true);
        desc.setStyle("-fx-text-fill: #475569; -fx-font-size: 13px;");

        ComboBox<Product> productCombo = new ComboBox<>(productsList);
        productCombo.setPrefWidth(260);
        productCombo.setConverter(new StringConverter<>() {
            @Override public String toString(Product p) { return p != null ? p.getName() : ""; }
            @Override public Product fromString(String s) { return null; }
        });
        if (!productsList.isEmpty()) productCombo.getSelectionModel().selectFirst();

        ComboBox<String> modeCombo = new ComboBox<>();
        modeCombo.getItems().addAll(
            "1. READ COMMITTED χωρίς κλείδωμα (Lost Update)",
            "2. SERIALIZABLE (ORA-08177 -> Rollback)",
            "3. PESSIMISTIC_WRITE (SELECT ... FOR UPDATE)"
        );
        modeCombo.getSelectionModel().selectFirst();

        Button simBtn = new Button("Εκτέλεση Δοκιμής");
        simBtn.setStyle("-fx-background-color: #10B981; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; -fx-padding: 9 18; -fx-background-radius: 8; -fx-cursor: hand;");

        HBox row = new HBox(10, fieldLbl("Προϊόν:"), productCombo, fieldLbl("Σενάριο:"), modeCombo, simBtn);
        row.setAlignment(Pos.CENTER_LEFT);

        TextArea consoleArea = new TextArea();
        consoleArea.setEditable(false);
        consoleArea.setPrefHeight(300);
        consoleArea.setStyle("-fx-font-family: 'Consolas', monospace; -fx-font-size: 12px;");
        consoleArea.setText("Επίλεξε προϊόν και σενάριο και πάτα «Εκτέλεση Δοκιμής».");

        simBtn.setOnAction(e -> {
            Product selected = productCombo.getValue();
            if (selected == null) {
                consoleArea.setText("Δεν υπάρχει διαθέσιμο προϊόν για δοκιμή.");
                return;
            }
            Mode mode = Mode.values()[modeCombo.getSelectionModel().getSelectedIndex()];
            runSimulation(selected, mode, modeCombo.getValue(), simBtn, consoleArea);
        });

        card.getChildren().addAll(title, desc, new Separator(), row, consoleArea);
        return card;
    }

    private void runSimulation(Product product, Mode mode, String modeLabel, Button simBtn, TextArea console) {
        simBtn.setDisable(true);
        console.clear();
        log(console, "=== ΔΟΚΙΜΗ: " + product.getName() + " ===");
        log(console, "Σενάριο: " + modeLabel);
        log(console, "------------------------------------------------------------------");

        // Η δοκιμή τρέχει εκτός του JavaFX thread για να μην «παγώνει» το παράθυρο
        Thread worker = new Thread(() -> {
            try {
                Result r = service.run(product.getId(), mode, msg -> log(console, msg));
                log(console, "------------------------------------------------------------------");
                if (r.lostUpdate()) {
                    log(console, "ΑΠΟΤΕΛΕΣΜΑ: [LOST UPDATE] Πουλήθηκαν " + r.sold() + " τεμάχια ενώ υπήρχε 1. "
                        + "Το απόθεμα έγινε " + r.finalStock() + ": η μία ενημέρωση χάθηκε (overselling).");
                } else {
                    log(console, "ΑΠΟΤΕΛΕΣΜΑ: [ΑΣΦΑΛΕΣ] Πουλήθηκε " + r.sold() + " τεμάχιο, τελικό απόθεμα "
                        + r.finalStock() + ". Δεν επιτράπηκε διπλή πώληση.");
                }
            } catch (InterruptedException ex) {
                Thread.currentThread().interrupt();
            } catch (RuntimeException ex) {
                log(console, "ΣΦΑΛΜΑ: " + DbErrors.userMessage(ex));
            } finally {
                Platform.runLater(() -> {
                    simBtn.setDisable(false);
                    onRefreshProducts.run();
                });
            }
        }, "Concurrency-Demo");
        worker.setDaemon(true);
        worker.start();
    }

    private void log(TextArea console, String msg) {
        String line = "[" + LocalTime.now().format(TIME_FMT) + "] " + msg + "\n";
        Platform.runLater(() -> console.appendText(line));
    }
}
