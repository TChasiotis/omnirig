package com.omnirig.controllers.admin;

import com.omnirig.db.DbErrors;
import com.omnirig.models.AuditLogEntry;
import com.omnirig.services.AdminQueryService;

import javafx.beans.property.SimpleStringProperty;
import javafx.collections.FXCollections;
import javafx.geometry.Pos;
import javafx.scene.Node;
import javafx.scene.control.*;
import javafx.scene.layout.*;

import java.time.format.DateTimeFormatter;

import static com.omnirig.controllers.admin.AdminUiHelper.createCard;

/** Καρτέλα «Logs»: εμφανίζει τον πίνακα AUDIT_LOG, που γεμίζει αυτόματα από τα triggers της βάσης. */
public class AdminLogsTab {

    private static final int MAX_ROWS = 300;
    private static final DateTimeFormatter TIME_FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    private final AdminQueryService queryService;

    public AdminLogsTab(AdminQueryService queryService) {
        this.queryService = queryService;
    }

    public Node build() {
        VBox card = createCard();

        HBox topRow = new HBox(12);
        topRow.setAlignment(Pos.CENTER_LEFT);
        Label title = new Label("Ιστορικό Ενεργειών Συστήματος");
        title.setStyle("-fx-font-size: 16px; -fx-font-weight: bold; -fx-text-fill: #0F172A;");
        Region sp = new Region();
        HBox.setHgrow(sp, Priority.ALWAYS);

        Label countLbl = new Label();
        countLbl.setStyle("-fx-text-fill: #64748B; -fx-font-size: 12px;");

        Button refreshBtn = new Button("Ανανέωση");
        refreshBtn.setStyle("-fx-background-color: #F1F5F9; -fx-text-fill: #334155; -fx-font-weight: bold; -fx-padding: 7 14; -fx-background-radius: 8; -fx-cursor: hand;");
        topRow.getChildren().addAll(title, sp, countLbl, refreshBtn);

        Label hint = new Label("Οι εγγραφές δημιουργούνται αυτόματα από τα triggers της βάσης σε κάθε αλλαγή προϊόντων, παραγγελιών και πελατών.");
        hint.setWrapText(true);
        hint.setStyle("-fx-text-fill: #64748B; -fx-font-size: 12px;");

        TableView<AuditLogEntry> logTable = new TableView<>();
        logTable.setPrefHeight(380);
        logTable.setColumnResizePolicy(TableView.CONSTRAINED_RESIZE_POLICY_FLEX_LAST_COLUMN);
        logTable.setPlaceholder(new Label("Δεν υπάρχουν εγγραφές."));

        TableColumn<AuditLogEntry, String> cTime = new TableColumn<>("Ημερομηνία / Ώρα");
        cTime.setCellValueFactory(c -> new SimpleStringProperty(
            c.getValue().getLogTime() != null ? c.getValue().getLogTime().format(TIME_FMT) : ""));
        cTime.setMaxWidth(160);

        TableColumn<AuditLogEntry, String> cAct = new TableColumn<>("Ενέργεια");
        cAct.setCellValueFactory(c -> new SimpleStringProperty(c.getValue().getActionType()));
        cAct.setMaxWidth(90);

        TableColumn<AuditLogEntry, String> cEnt = new TableColumn<>("Ενότητα");
        cEnt.setCellValueFactory(c -> new SimpleStringProperty(c.getValue().getEntityName()));
        cEnt.setMaxWidth(120);

        TableColumn<AuditLogEntry, String> cDet = new TableColumn<>("Περιγραφή");
        cDet.setCellValueFactory(c -> new SimpleStringProperty(c.getValue().getDetails()));

        logTable.getColumns().addAll(cTime, cAct, cEnt, cDet);

        Runnable reload = () -> {
            try {
                var rows = queryService.getAuditLog(MAX_ROWS);
                logTable.setItems(FXCollections.observableArrayList(rows));
                countLbl.setText(rows.size() + " πιο πρόσφατες εγγραφές");
            } catch (RuntimeException ex) {
                logTable.getItems().clear();
                countLbl.setText(DbErrors.userMessage(ex));
            }
        };
        refreshBtn.setOnAction(e -> reload.run());
        reload.run();

        card.getChildren().addAll(topRow, hint, new Separator(), logTable);
        return card;
    }
}
