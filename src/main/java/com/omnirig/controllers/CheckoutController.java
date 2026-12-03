package com.omnirig.controllers;

import com.omnirig.db.DbErrors;
import com.omnirig.models.CustomerOrder.PaymentMethod;
import com.omnirig.models.CustomerOrder.ShippingMethod;
import com.omnirig.models.Product;
import com.omnirig.services.OrderService;
import com.omnirig.services.OrderService.OrderRequest;

import javafx.application.Platform;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.control.*;
import javafx.scene.layout.*;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CompletableFuture;

public class CheckoutController {

    public record CustomerProfile(
        String firstName, String lastName, String email, String phone,
        String address, String city, String zip
    ) {}

    @FXML private Label modeBadgeLbl;
    @FXML private TextField firstNameField, lastNameField, emailField, phoneField;
    @FXML private TextField shipAddressField, shipCityField, shipZipField;
    @FXML private CheckBox sameAsShippingCheck;
    @FXML private VBox billingBox;
    @FXML private TextField billAddressField, billCityField, billZipField;

    @FXML private RadioButton shipCourierRadio, shipPickupRadio;
    @FXML private RadioButton payCardRadio, payCodRadio, payBankRadio;
    @FXML private HBox stripeInfoBox;

    @FXML private RadioButton receiptRadio, invoiceRadio;
    @FXML private HBox invoiceBox;
    @FXML private TextField afmField, doyField, companyField;
    @FXML private TextArea notesArea;
    @FXML private Label errorLbl;

    @FXML private VBox orderItemsMiniList;
    @FXML private Label subLbl, extraLbl, grandTotalLbl;

    private StackPane rootStack;
    private Map<Product, Integer> cart;
    private CustomerProfile loggedInUser;
    private OrderService orderService;
    private Runnable onBackToCart;
    private Runnable onOrderSuccess;
    private double subtotal = 0.0;

    @FXML
    public void initialize() {
        ToggleGroup shipGroup = new ToggleGroup();
        shipCourierRadio.setToggleGroup(shipGroup);
        shipPickupRadio.setToggleGroup(shipGroup);

        ToggleGroup payGroup = new ToggleGroup();
        payCardRadio.setToggleGroup(payGroup);
        payCodRadio.setToggleGroup(payGroup);
        payBankRadio.setToggleGroup(payGroup);

        ToggleGroup docGroup = new ToggleGroup();
        receiptRadio.setToggleGroup(docGroup);
        invoiceRadio.setToggleGroup(docGroup);

        setupDemoCardBox();
    }

    private void setupDemoCardBox() {
        if (stripeInfoBox == null) return;
        payCardRadio.setText("Κάρτα (Χρεωστική / Πιστωτική)");

        VBox cardBox = new VBox(8);
        HBox.setHgrow(cardBox, Priority.ALWAYS);

        Label info = new Label("Δοκιμαστική πληρωμή με κάρτα (Demo — δεν γίνεται πραγματική χρέωση)");
        info.setStyle("-fx-text-fill: #1D4ED8; -fx-font-weight: bold; -fx-font-size: 12px;");

        String fieldStyle = "-fx-background-color: #FFFFFF; -fx-border-color: #BFDBFE; -fx-border-radius: 7; "
            + "-fx-background-radius: 7; -fx-padding: 7 10; -fx-font-size: 12px;";

        TextField cardNum = new TextField("4242 4242 4242 4242");
        cardNum.setPromptText("Αριθμός Κάρτας");
        cardNum.setStyle(fieldStyle);
        HBox.setHgrow(cardNum, Priority.ALWAYS);

        TextField expField = new TextField("12/28");
        expField.setPromptText("MM/YY");
        expField.setPrefWidth(80);
        expField.setStyle(fieldStyle);

        TextField cvvField = new TextField("123");
        cvvField.setPromptText("CVV");
        cvvField.setPrefWidth(65);
        cvvField.setStyle(fieldStyle);

        HBox inputs = new HBox(8, cardNum, expField, cvvField);
        cardBox.getChildren().addAll(info, inputs);

        stripeInfoBox.getChildren().setAll(cardBox);
    }

    public void init(StackPane rootStack, Map<Product, Integer> cart, CustomerProfile loggedInUser,
                     OrderService orderService, Runnable onBackToCart, Runnable onOrderSuccess) {
        this.rootStack = rootStack;
        this.cart = cart;
        this.loggedInUser = loggedInUser;
        this.orderService = orderService;
        this.onBackToCart = onBackToCart;
        this.onOrderSuccess = onOrderSuccess;

        if (loggedInUser != null) {
            modeBadgeLbl.setText("Συνδεδεμένος: " + loggedInUser.firstName() + " " + loggedInUser.lastName());
            modeBadgeLbl.setStyle("-fx-background-color: #DCFCE7; -fx-text-fill: #15803D; -fx-font-weight: bold; -fx-padding: 5 12; -fx-background-radius: 20; -fx-font-size: 12px;");
            firstNameField.setText(loggedInUser.firstName());
            lastNameField.setText(loggedInUser.lastName());
            emailField.setText(loggedInUser.email());
            phoneField.setText(loggedInUser.phone());
            shipAddressField.setText(loggedInUser.address());
            shipCityField.setText(loggedInUser.city());
            shipZipField.setText(loggedInUser.zip());
        } else {
            modeBadgeLbl.setText("Αγορά ως Επισκέπτης");
        }

        populateMiniList();
        recalculateTotals();
    }

    private void populateMiniList() {
        orderItemsMiniList.getChildren().clear();
        subtotal = 0.0;
        for (Map.Entry<Product, Integer> e : cart.entrySet()) {
            double line = e.getKey().getPrice() * e.getValue();
            subtotal += line;
            HBox row = new HBox(8);
            Label name = new Label(e.getValue() + "x " + e.getKey().getName());
            name.setStyle("-fx-text-fill: #334155; -fx-font-size: 12px;");
            name.setMaxWidth(190);
            Region sp = new Region();
            HBox.setHgrow(sp, Priority.ALWAYS);
            Label price = new Label(String.format("%.2f €", line));
            price.setStyle("-fx-font-weight: bold; -fx-font-size: 12px;");
            row.getChildren().addAll(name, sp, price);
            orderItemsMiniList.getChildren().add(row);
        }
    }

    @FXML
    private void handleToggleBilling() {
        boolean showBilling = !sameAsShippingCheck.isSelected();
        billingBox.setVisible(showBilling);
        billingBox.setManaged(showBilling);
    }

    @FXML
    private void handlePaymentChanged() {
        boolean isCard = payCardRadio.isSelected();
        stripeInfoBox.setVisible(isCard);
        stripeInfoBox.setManaged(isCard);
        recalculateTotals();
    }

    @FXML
    private void handleInvoiceToggle() {
        boolean isInvoice = invoiceRadio.isSelected();
        invoiceBox.setVisible(isInvoice);
        invoiceBox.setManaged(isInvoice);
    }

    @FXML
    private void recalculateTotals() {
        shipCourierRadio.setText(subtotal >= 100.0 ? "Courier (Δωρεάν)" : "Courier (4,90 €)");

        double shipping = (shipPickupRadio.isSelected() || subtotal >= 100.0) ? 0.0 : 4.90;
        double codFee = payCodRadio.isSelected() ? 2.00 : 0.0;
        double extra = shipping + codFee;

        subLbl.setText(String.format("%.2f €", subtotal));
        extraLbl.setText(extra == 0.0 ? "Δωρεάν" : String.format("%.2f €", extra));
        grandTotalLbl.setText(String.format("%.2f €", subtotal + extra));
    }

    @FXML
    private void handleBackToCart() {
        if (onBackToCart != null) onBackToCart.run();
    }

    @FXML
    private void handleSubmitOrder(ActionEvent event) {
        if (isBlank(firstNameField) || isBlank(lastNameField) || isBlank(emailField) || isBlank(phoneField)
                || isBlank(shipAddressField) || isBlank(shipCityField) || isBlank(shipZipField)) {
            showError("Ελλιπή στοιχεία", "Συμπλήρωσε όλα τα υποχρεωτικά πεδία (*) επικοινωνίας και αποστολής.");
            return;
        }
        if (!sameAsShippingCheck.isSelected() && (isBlank(billAddressField) || isBlank(billCityField) || isBlank(billZipField))) {
            showError("Ελλιπή στοιχεία", "Συμπλήρωσε τα πεδία της διεύθυνσης χρέωσης ή επίλεξε να είναι ίδια με την αποστολή.");
            return;
        }
        if (invoiceRadio.isSelected() && (isBlank(afmField) || isBlank(doyField) || isBlank(companyField))) {
            showError("Ελλιπή στοιχεία τιμολογίου", "Συμπλήρωσε ΑΦΜ, ΔΟΥ και Επωνυμία για έκδοση τιμολογίου.");
            return;
        }

        errorLbl.setVisible(false);
        errorLbl.setManaged(false);

        boolean sameBilling = sameAsShippingCheck.isSelected();
        String firstName = text(firstNameField);
        String totalStr = grandTotalLbl.getText();
        OrderRequest request = new OrderRequest(
            loggedInUser != null ? loggedInUser.email() : null,
            firstName, text(lastNameField), text(emailField), text(phoneField),
            text(shipAddressField), text(shipCityField), text(shipZipField),
            sameBilling ? null : text(billAddressField),
            sameBilling ? null : text(billCityField),
            sameBilling ? null : text(billZipField),
            shipPickupRadio.isSelected() ? ShippingMethod.PICKUP : ShippingMethod.COURIER,
            payCodRadio.isSelected() ? PaymentMethod.COD : payBankRadio.isSelected() ? PaymentMethod.BANK : PaymentMethod.CARD,
            invoiceRadio.isSelected(), text(afmField), text(doyField), text(companyField),
            notesArea.getText()
        );
        Map<Product, Integer> cartSnapshot = new LinkedHashMap<>(cart);

        Button submitBtn = (event != null && event.getSource() instanceof Button b) ? b : null;
        String originalText = submitBtn != null ? submitBtn.getText() : "Ολοκλήρωση Παραγγελίας";
        if (submitBtn != null) {
            ProgressIndicator spinner = new ProgressIndicator();
            spinner.setPrefSize(16, 16);
            spinner.setStyle("-fx-progress-color: white;");
            submitBtn.setDisable(true);
            submitBtn.setGraphic(spinner);
            submitBtn.setGraphicTextGap(8);
            submitBtn.setText("Καταχώρηση...");
        }

        CompletableFuture.supplyAsync(() -> orderService.placeOrder(request, cartSnapshot))
            .whenComplete((orderId, ex) -> Platform.runLater(() -> {
                if (submitBtn != null) {
                    submitBtn.setDisable(false);
                    submitBtn.setGraphic(null);
                    submitBtn.setText(originalText);
                }
                if (ex != null) {
                    Throwable cause = ex.getCause() != null ? ex.getCause() : ex;
                    showError("Η παραγγελία δεν ολοκληρώθηκε", DbErrors.userMessage(cause));
                    return;
                }
                cart.clear();
                showOrderSuccessModal(orderId, firstName, totalStr);
            }));
    }

    private void showOrderSuccessModal(int orderId, String firstName, String totalStr) {
        if (rootStack == null) {
            if (onOrderSuccess != null) onOrderSuccess.run();
            return;
        }

        StackPane backdrop = new StackPane();
        backdrop.setStyle("-fx-background-color: rgba(15, 23, 42, 0.55);");
        backdrop.setAlignment(Pos.CENTER);

        VBox modal = new VBox(14);
        modal.setAlignment(Pos.CENTER);
        modal.setMaxWidth(420);
        modal.setMaxHeight(Region.USE_PREF_SIZE);
        modal.setPadding(new Insets(30, 32, 26, 32));
        modal.setStyle("-fx-background-color: #FFFFFF; -fx-background-radius: 16; "
            + "-fx-effect: dropshadow(gaussian, rgba(15, 23, 42, 0.25), 28, 0, 0, 8);");

        Label checkIcon = new Label("✓");
        checkIcon.setAlignment(Pos.CENTER);
        checkIcon.setPrefSize(56, 56);
        checkIcon.setStyle("-fx-background-color: #DCFCE7; -fx-text-fill: #15803D; "
            + "-fx-font-size: 28px; -fx-font-weight: bold; -fx-background-radius: 28;");

        Label title = new Label("Η παραγγελία #" + orderId + " καταχωρήθηκε!");
        title.setWrapText(true);
        title.setStyle("-fx-font-size: 18px; -fx-font-weight: bold; -fx-text-fill: #0F172A;");

        String bodyText = loggedInUser != null
            ? "Ευχαριστούμε " + firstName + "! Μπορείς να δεις την παραγγελία σου στο ιστορικό του λογαριασμού σου."
            : "Ευχαριστούμε " + firstName + "! Η παραγγελία σου καταχωρήθηκε επιτυχώς στο σύστημα.";
        Label body = new Label(bodyText);
        body.setWrapText(true);
        body.setStyle("-fx-font-size: 13px; -fx-text-fill: #475569; -fx-text-alignment: center;");

        Label totalBadge = new Label("Σύνολο: " + totalStr);
        totalBadge.setStyle("-fx-background-color: #EFF6FF; -fx-text-fill: #2563EB; -fx-font-weight: bold; "
            + "-fx-font-size: 13px; -fx-padding: 6 16; -fx-background-radius: 20;");

        Button okBtn = new Button("Επιστροφή στον Κατάλογο");
        okBtn.setMaxWidth(Double.MAX_VALUE);
        okBtn.setStyle("-fx-background-color: #2563EB; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; "
            + "-fx-font-size: 14px; -fx-padding: 11 20; -fx-background-radius: 10; -fx-cursor: hand;");
        okBtn.setOnAction(e -> {
            rootStack.getChildren().remove(backdrop);
            if (onOrderSuccess != null) onOrderSuccess.run();
        });

        modal.getChildren().addAll(checkIcon, title, body, totalBadge, okBtn);
        backdrop.getChildren().add(modal);
        rootStack.getChildren().add(backdrop);
    }

    private void showErrorModal(String titleText, String msg) {
        if (rootStack == null) return;

        StackPane backdrop = new StackPane();
        backdrop.setStyle("-fx-background-color: rgba(15, 23, 42, 0.55);");
        backdrop.setAlignment(Pos.CENTER);

        VBox modal = new VBox(14);
        modal.setAlignment(Pos.CENTER);
        modal.setMaxWidth(420);
        modal.setMaxHeight(Region.USE_PREF_SIZE);
        modal.setPadding(new Insets(28, 32, 24, 32));
        modal.setStyle("-fx-background-color: #FFFFFF; -fx-background-radius: 16; "
            + "-fx-effect: dropshadow(gaussian, rgba(15, 23, 42, 0.25), 28, 0, 0, 8);");

        Label errIcon = new Label("!");
        errIcon.setAlignment(Pos.CENTER);
        errIcon.setPrefSize(54, 54);
        errIcon.setStyle("-fx-background-color: #FEE2E2; -fx-text-fill: #DC2626; "
            + "-fx-font-size: 28px; -fx-font-weight: bold; -fx-background-radius: 27;");

        Label title = new Label(titleText);
        title.setWrapText(true);
        title.setStyle("-fx-font-size: 17px; -fx-font-weight: bold; -fx-text-fill: #0F172A; -fx-text-alignment: center;");

        Label body = new Label(msg);
        body.setWrapText(true);
        body.setStyle("-fx-font-size: 13px; -fx-text-fill: #475569; -fx-text-alignment: center;");

        Button closeBtn = new Button("Εντάξει");
        closeBtn.setMaxWidth(Double.MAX_VALUE);
        closeBtn.setStyle("-fx-background-color: #DC2626; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; "
            + "-fx-font-size: 14px; -fx-padding: 10 20; -fx-background-radius: 10; -fx-cursor: hand;");
        closeBtn.setOnAction(e -> rootStack.getChildren().remove(backdrop));

        backdrop.setOnMouseClicked(e -> {
            if (e.getTarget() == backdrop) rootStack.getChildren().remove(backdrop);
        });

        modal.getChildren().addAll(errIcon, title, body, closeBtn);
        backdrop.getChildren().add(modal);
        rootStack.getChildren().add(backdrop);
    }

    private String text(TextField tf) {
        return tf.getText() == null ? "" : tf.getText().trim();
    }

    private boolean isBlank(TextField tf) {
        return tf.getText() == null || tf.getText().trim().isEmpty();
    }

    private void showError(String title, String msg) {
        errorLbl.setText(msg);
        errorLbl.setVisible(true);
        errorLbl.setManaged(true);
        showErrorModal(title, msg);
    }
}