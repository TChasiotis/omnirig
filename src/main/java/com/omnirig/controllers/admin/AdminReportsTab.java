package com.omnirig.controllers.admin;

import com.omnirig.db.DbErrors;
import com.omnirig.models.Category;
import com.omnirig.models.CustomerOrder;
import com.omnirig.services.AdminQueryService;
import com.omnirig.services.OrderService;

import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.geometry.Pos;
import javafx.scene.Node;
import javafx.scene.control.*;
import javafx.scene.layout.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.concurrent.CompletableFuture;

import static com.omnirig.controllers.admin.AdminUiHelper.*;

/**
 * Καρτέλα «Αναφορές»: δυναμικά ερωτήματα HQL με παραμέτρους από τη διεπαφή.
 * Κάθε αναφορά εκτελείται στη βάση τη στιγμή που πατιέται το κουμπί.
 */
public class AdminReportsTab {

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
    private static final String LINE = "--------------------------------------------------------------------\n";

    private final AdminQueryService queryService;

    public AdminReportsTab(AdminQueryService queryService) {
        this.queryService = queryService;
    }

    public Node build() {
        VBox card = createCard();
        Label title = new Label("Αναφορές Καταστήματος & Αποθήκης");
        title.setStyle("-fx-font-size: 16px; -fx-font-weight: bold; -fx-text-fill: #0F172A;");

        ComboBox<String> reportCombo = new ComboBox<>();
        reportCombo.getItems().addAll(
            "1. Προϊόντα ανά Κατηγορία & Εύρος Τιμής",
            "2. Εξαρτήματα με Χαμηλό Απόθεμα",
            "3. Ιστορικό Παραγγελιών Πελάτη",
            "4. Σύνοψη Αξίας & Μέσης Τιμής ανά Κατηγορία",
            "5. Διαθέσιμοι Επεξεργαστές (CPU) ανά Socket",
            "6. Δημοφιλέστερα Προϊόντα (Πωλήσεις)"
        );
        reportCombo.getSelectionModel().selectFirst();
        reportCombo.setMaxWidth(Double.MAX_VALUE);

        ComboBox<Category> catFilter = new ComboBox<>(FXCollections.observableArrayList(Category.values()));
        catFilter.setValue(Category.CPU);

        ComboBox<String> salesCatFilter = new ComboBox<>();
        salesCatFilter.getItems().add("Όλες");
        for (Category c : Category.values()) salesCatFilter.getItems().add(c.name());
        salesCatFilter.getSelectionModel().selectFirst();

        TextField minPriceField = new TextField("0");
        minPriceField.setPromptText("Από €");
        minPriceField.setPrefWidth(95);
        minPriceField.setStyle(inputStyle());

        TextField maxPriceField = new TextField("500");
        maxPriceField.setPromptText("Έως €");
        maxPriceField.setPrefWidth(95);
        maxPriceField.setStyle(inputStyle());

        TextField stockLimitField = new TextField("5");
        stockLimitField.setPromptText("Όριο (π.χ. 5)");
        stockLimitField.setPrefWidth(140);
        stockLimitField.setStyle(inputStyle());

        TextField emailFilterField = new TextField("demo@omnirig.gr");
        emailFilterField.setPromptText("Email πελάτη (ή κενό για όλους)");
        emailFilterField.setPrefWidth(240);
        emailFilterField.setStyle(inputStyle());

        ComboBox<String> socketFilter = new ComboBox<>();
        socketFilter.setPrefWidth(180);
        socketFilter.getItems().add("Όλα");
        socketFilter.getSelectionModel().selectFirst();

        CompletableFuture.supplyAsync(queryService::getAvailableCpuSockets)
            .whenComplete((sockets, ex) -> Platform.runLater(() -> {
                if (ex == null && sockets != null) {
                    socketFilter.getItems().setAll("Όλα");
                    socketFilter.getItems().addAll(sockets);
                    socketFilter.getSelectionModel().selectFirst();
                }
            }));

        HBox dynamicParamsBox = new HBox(10);
        dynamicParamsBox.setAlignment(Pos.CENTER_LEFT);

        Button runBtn = new Button("Δημιουργία Αναφοράς");
        runBtn.setMinWidth(Region.USE_PREF_SIZE);
        runBtn.setStyle("-fx-background-color: #2563EB; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; -fx-padding: 9 18; -fx-background-radius: 8; -fx-cursor: hand;");

        HBox controlsRow = new HBox(12, dynamicParamsBox, runBtn);
        controlsRow.setAlignment(Pos.CENTER_LEFT);
        HBox.setHgrow(dynamicParamsBox, Priority.ALWAYS);

        Runnable updateParamsUi = () -> {
            dynamicParamsBox.getChildren().clear();
            int idx = reportCombo.getSelectionModel().getSelectedIndex();
            switch (idx) {
                case 0 -> dynamicParamsBox.getChildren().addAll(fieldLbl("Κατηγορία:"), catFilter, fieldLbl("Από €:"), minPriceField, fieldLbl("Έως €:"), maxPriceField);
                case 1 -> dynamicParamsBox.getChildren().addAll(fieldLbl("Όριο Stock (<):"), stockLimitField);
                case 2 -> dynamicParamsBox.getChildren().addAll(fieldLbl("Email Πελάτη:"), emailFilterField);
                case 3 -> dynamicParamsBox.getChildren().addAll(new Label("Υπολογίζεται για όλες τις κατηγορίες (GROUP BY)."));
                case 4 -> dynamicParamsBox.getChildren().addAll(fieldLbl("Socket:"), socketFilter);
                case 5 -> dynamicParamsBox.getChildren().addAll(fieldLbl("Κατηγορία:"), salesCatFilter);
                default -> { }
            }
        };
        reportCombo.setOnAction(e -> updateParamsUi.run());
        updateParamsUi.run();

        TextArea resultArea = new TextArea();
        resultArea.setEditable(false);
        resultArea.setPrefHeight(280);
        resultArea.setStyle("-fx-font-family: 'Consolas', monospace; -fx-font-size: 12px;");
        resultArea.setText("Επίλεξε αναφορά, όρισε τα κριτήρια και πάτα «Δημιουργία Αναφοράς».");

        runBtn.setOnAction(e -> {
            int idx = reportCombo.getSelectionModel().getSelectedIndex();
            Category selectedCat = catFilter.getValue();
            double min = parseDouble(minPriceField.getText(), 0);
            double max = parseDouble(maxPriceField.getText(), 1_000_000);
            int limit = (int) parseDouble(stockLimitField.getText(), 5);
            String email = emailFilterField.getText().trim();
            String selectedSock = socketFilter.getValue();
            String sock = (selectedSock == null || "Όλα".equals(selectedSock)) ? "" : selectedSock.trim();
            String salesSel = salesCatFilter.getValue();
            Category salesCat = "Όλες".equals(salesSel) ? null : Category.valueOf(salesSel);

            ProgressIndicator spinner = new ProgressIndicator();
            spinner.setPrefSize(15, 15);
            spinner.setStyle("-fx-progress-color: white;");
            runBtn.setDisable(true);
            runBtn.setGraphic(spinner);
            runBtn.setGraphicTextGap(8);
            runBtn.setText("Εκτέλεση...");

            CompletableFuture.supplyAsync(() -> buildReportText(idx, selectedCat, min, max, limit, email, sock, salesCat))
                .whenComplete((reportText, ex) -> Platform.runLater(() -> {
                    runBtn.setDisable(false);
                    runBtn.setGraphic(null);
                    runBtn.setText("Δημιουργία Αναφοράς");
                    if (ex != null) {
                        Throwable cause = ex.getCause() != null ? ex.getCause() : ex;
                        resultArea.setText("Σφάλμα: " + DbErrors.userMessage(cause));
                        return;
                    }
                    resultArea.setText(reportText);
                }));
        });

        card.getChildren().addAll(title, new Separator(), reportCombo, controlsRow, resultArea);
        return card;
    }

    private String buildReportText(
            int idx, Category selectedCat, double min, double max,
            int limit, String email, String sock, Category salesCat) {
        StringBuilder sb = new StringBuilder();
        switch (idx) {
            case 0 -> {
                List<Object[]> res = queryService.productsByCategoryAndPrice(selectedCat, min, max);
                sb.append(String.format("Κατηγορία: %s | Εύρος Τιμής: %.2f € - %.2f €%n", selectedCat, min, max));
                sb.append("Βρέθηκαν ").append(res.size()).append(" προϊόντα:\n").append(LINE);
                if (res.isEmpty()) sb.append("Κανένα προϊόν δεν πληροί τα κριτήρια.\n");
                res.forEach(r -> sb.append(String.format("- %s %s | %.2f € | Stock: %s%n", r[0], r[1], num(r[2]), r[3])));
            }
            case 1 -> {
                List<Object[]> res = queryService.lowStockProducts(limit);
                sb.append("Εξαρτήματα με απόθεμα < ").append(limit).append(" (Βρέθηκαν: ").append(res.size()).append("):\n").append(LINE);
                if (res.isEmpty()) sb.append("Όλα τα προϊόντα έχουν απόθεμα >= ").append(limit).append(".\n");
                res.forEach(r -> sb.append(String.format("- [%-11s] %-45s | Stock: %s%n", r[0], r[1] + " " + r[2], r[3])));
            }
            case 2 -> {
                List<Object[]> res = queryService.customerOrders(email);
                sb.append("Παραγγελίες για: ").append(email.isEmpty() ? "Όλους τους πελάτες" : email).append("\n").append(LINE);
                if (res.isEmpty()) sb.append("Δεν βρέθηκαν παραγγελίες.\n");
                double sum = 0;
                for (Object[] r : res) {
                    String date = r[1] instanceof LocalDateTime d ? d.format(DATE_FMT) : String.valueOf(r[1]);
                    String status = r[3] instanceof CustomerOrder.Status st ? OrderService.statusLabel(st) : String.valueOf(r[3]);
                    sb.append(String.format("- #%s | %s | %-22s | %-14s | %s τεμ. | %.2f €%n", r[0], date, r[2], status, r[5], num(r[4])));
                    sum += num(r[4]);
                }
                if (!res.isEmpty()) sb.append(LINE).append(String.format("Σύνολο αγορών: %.2f €%n", sum));
            }
            case 3 -> {
                List<Object[]> res = queryService.categorySummary();
                sb.append("Σύνοψη Αποθήκης ανά Κατηγορία:\n").append(LINE);
                res.forEach(r -> sb.append(String.format("- %-12s | Προϊόντα: %3s | Τεμάχια: %4s | Μέση Τιμή: %8.2f € | Αξία Αποθέματος: %10.2f €%n",
                    r[0], r[1], r[4], num(r[2]), num(r[3]))));
            }
            case 4 -> {
                List<Object[]> res = queryService.cpusBySocket(sock);
                sb.append("Επεξεργαστές για Socket: ").append(sock.isEmpty() ? "Όλα" : sock).append(" (Βρέθηκαν: ").append(res.size()).append(")\n").append(LINE);
                if (res.isEmpty()) sb.append("Δεν βρέθηκαν επεξεργαστές για αυτό το socket.\n");
                res.forEach(r -> sb.append(String.format("- %-35s | Socket: %-9s | %8.2f € | Stock: %s%n", r[0] + " " + r[1], r[2], num(r[3]), r[4])));
            }
            case 5 -> {
                List<Object[]> res = queryService.bestSellers(salesCat);
                sb.append("Πωλήσεις ανά προϊόν").append(salesCat == null ? "" : " (" + salesCat + ")").append(":\n").append(LINE);
                if (res.isEmpty()) sb.append("Δεν υπάρχουν ακόμα πωλήσεις.\n");
                res.forEach(r -> sb.append(String.format("- %-45s | Τεμάχια: %3s | Έσοδα: %9.2f €%n", r[0] + " " + r[1], r[2], num(r[3]))));
            }
            default -> { }
        }
        return sb.toString();
    }

    private static double num(Object o) {
        return o instanceof Number n ? n.doubleValue() : 0.0;
    }
}