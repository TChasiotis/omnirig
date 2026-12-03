package com.omnirig.controllers;

import com.omnirig.models.Category;
import com.omnirig.models.Product;
import com.omnirig.models.SavedBuild;
import com.omnirig.db.DbErrors;
import com.omnirig.db.HibernateUtil;
import com.omnirig.services.AuthService;
import com.omnirig.services.HibernateAuthService;
import com.omnirig.services.HibernateProductService;
import com.omnirig.services.OrderService;
import com.omnirig.services.ProductService;
import com.omnirig.services.SavedBuildService;
import com.omnirig.utils.AuthModalHelper;
import com.omnirig.utils.CatalogFilterBarHelper;
import com.omnirig.utils.ModalOverlayHelper;
import com.omnirig.utils.ProductUiFactory;
import com.omnirig.utils.WindowControlsHelper;

import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.Group;
import javafx.scene.Node;
import javafx.scene.control.*;
import javafx.scene.layout.*;
import javafx.scene.paint.Color;
import javafx.scene.shape.SVGPath;
import javafx.scene.shape.StrokeLineCap;
import javafx.scene.shape.StrokeLineJoin;

import java.io.IOException;
import java.util.*;
import java.util.concurrent.CompletableFuture;

public class CustomerDashboardController {

    private static final int PAGE_SIZE = 32;

    private static final String SVG_USER =
        "M 12 10 m -3.5 0 a 3.5 3.5 0 1 0 7 0 a 3.5 3.5 0 1 0 -7 0 " +
        "M 5 20 C 5 16.5 8 14.5 12 14.5 C 16 14.5 19 16.5 19 20";

    private static final String SVG_CART =
        "M 3 5 L 6 5 L 8.5 14.5 L 18.5 14.5 L 20.5 7.5 L 7 7.5 " +
        "M 9.5 18.5 m -1.3 0 a 1.3 1.3 0 1 0 2.6 0 a 1.3 1.3 0 1 0 -2.6 0 " +
        "M 17.5 18.5 m -1.3 0 a 1.3 1.3 0 1 0 2.6 0 a 1.3 1.3 0 1 0 -2.6 0";

    @FXML private StackPane rootStack;
    @FXML private BorderPane mainPane;
    @FXML private ScrollPane catalogScroll;
    @FXML private HBox topBar;
    @FXML private Button btnMinimize;
    @FXML private Button btnMaximize;
    @FXML private Button btnClose;

    @FXML private TextField searchNameField;
    @FXML private Button searchButton;
    @FXML private Button pcBuilderButton;
    @FXML private Label adminModeBadge;
    @FXML private Button adminExitButton;
    @FXML private FlowPane categoryPillsBox;
    @FXML private FlowPane filterBarBox;
    @FXML private Button accountButton;
    @FXML private FlowPane productGrid;
    @FXML private Label sectionTitle;
    @FXML private Button cartButton;

    private final ProductService productService = new HibernateProductService();
    private final AuthService authService = new HibernateAuthService();
    private final OrderService orderService = new OrderService();
    private final SavedBuildService buildService = new SavedBuildService();
    private final Map<Product, Integer> cart = new LinkedHashMap<>();
    private CheckoutController.CustomerProfile loggedInUser = null;

    // Cache στη RAM + pagination για 0ms σε κατηγορίες, φίλτρα, hover και PC Builder
    private List<Product> allProductsCache = new ArrayList<>();
    private final Map<Product, Node> cardCache = new HashMap<>();
    private List<Product> currentFilteredProducts = new ArrayList<>();
    private int displayedCount = 0;
    private boolean isLoading = true;
    private boolean inAdminMode = false;

    private Category selectedCategory = null;
    private WindowControlsHelper windowControls;
    private CatalogFilterBarHelper filterBarHelper;

    @FXML
    public void initialize() {
        windowControls = new WindowControlsHelper(mainPane, topBar, btnMinimize, btnMaximize, btnClose);
        windowControls.attach();

        setupAccountButtonIcon();
        setupCartButtonIcon();

        filterBarHelper = new CatalogFilterBarHelper(
            categoryPillsBox,
            filterBarBox,
            this::handleCategorySelected,
            this::applySearchAndFilters
        );
        filterBarHelper.buildCategoryPills();
        updateCartButtonLabel();

        showLoadingState();
        loadCatalogAsync();
    }

    private void showLoadingState() {
        sectionTitle.setText("Φόρτωση καταλόγου...");
        ProgressIndicator spinner = new ProgressIndicator();
        spinner.setPrefSize(40, 40);
        Label msg = new Label("Σύνδεση με τη βάση δεδομένων & φόρτωση προϊόντων...");
        msg.setStyle("-fx-text-fill: #64748B; -fx-font-size: 14px; -fx-font-weight: bold;");

        VBox box = new VBox(14, spinner, msg);
        box.setAlignment(Pos.CENTER);
        box.setPadding(new Insets(60, 20, 60, 20));
        box.prefWidthProperty().bind(productGrid.widthProperty().subtract(60));
        productGrid.getChildren().setAll(box);
    }

    private void loadCatalogAsync() {
        CompletableFuture.supplyAsync(() -> {
            HibernateUtil.getSessionFactory();
            return new ArrayList<>(productService.getAllProducts());
        }).whenComplete((products, ex) -> Platform.runLater(() -> {
            if (ex != null) {
                Throwable cause = ex.getCause() != null ? ex.getCause() : ex;
                showConnectionErrorModal(DbErrors.userMessage(cause));
                return;
            }
            allProductsCache = products;
            cardCache.clear();
            isLoading = false;
            sectionTitle.setText("Όλα τα Προϊόντα");
            filterBarHelper.rebuildFiltersFor(null, allProductsCache);
            renderProducts(allProductsCache);
        }));
    }

    private void showConnectionErrorModal(String details) {
        if (rootStack == null) {
            Platform.exit();
            return;
        }
        StackPane backdrop = new StackPane();
        backdrop.setStyle("-fx-background-color: rgba(15, 23, 42, 0.62);");
        backdrop.setAlignment(Pos.CENTER);

        VBox modal = new VBox(14);
        modal.setAlignment(Pos.CENTER);
        modal.setMaxWidth(430);
        modal.setMaxHeight(Region.USE_PREF_SIZE);
        modal.setPadding(new Insets(30, 32, 26, 32));
        modal.setStyle("-fx-background-color: #FFFFFF; -fx-background-radius: 16; "
            + "-fx-effect: dropshadow(gaussian, rgba(15, 23, 42, 0.28), 28, 0, 0, 8);");

        Label icon = new Label("✕");
        icon.setAlignment(Pos.CENTER);
        icon.setPrefSize(54, 54);
        icon.setStyle("-fx-background-color: #FEE2E2; -fx-text-fill: #DC2626; "
            + "-fx-font-size: 24px; -fx-font-weight: bold; -fx-background-radius: 27;");

        Label title = new Label("Αδυναμία σύνδεσης με τη βάση");
        title.setStyle("-fx-font-size: 18px; -fx-font-weight: bold; -fx-text-fill: #0F172A;");

        Label body = new Label(details + "\n\nΑν το πρόβλημα επιμένει, έλεγξε τα στοιχεία σύνδεσης στο αρχείο .env.");        body.setWrapText(true);
        body.setStyle("-fx-font-size: 13px; -fx-text-fill: #475569; -fx-text-alignment: center;");

        Button exitBtn = new Button("Κλείσιμο Εφαρμογής");
        exitBtn.setMaxWidth(Double.MAX_VALUE);
        exitBtn.setStyle("-fx-background-color: #DC2626; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; "
            + "-fx-font-size: 14px; -fx-padding: 11 20; -fx-background-radius: 10; -fx-cursor: hand;");
        exitBtn.setOnAction(e -> Platform.exit());

        modal.getChildren().addAll(icon, title, body, exitBtn);
        backdrop.getChildren().add(modal);
        rootStack.getChildren().add(backdrop);
    }

    private void reloadCatalogFromDbAsync() {
        CompletableFuture.supplyAsync(() -> new ArrayList<>(productService.getAllProducts()))
            .whenComplete((products, ex) -> Platform.runLater(() -> {
                if (ex != null || products == null) return;
                allProductsCache = products;
                cardCache.clear();
                List<Product> catProducts = getCachedProductsByCategory(selectedCategory);
                filterBarHelper.rebuildFiltersFor(selectedCategory, catProducts);
                applySearchAndFilters();
            }));
    }

    private List<Product> getCachedProductsByCategory(Category category) {
        if (category == null) return allProductsCache;
        return allProductsCache.stream()
            .filter(p -> p.getCategory() == category)
            .toList();
    }

    private ProductService cachedProductService() {
        return new ProductService() {
            @Override
            public List<Product> getAllProducts() {
                return List.copyOf(allProductsCache);
            }

            @Override
            public List<Product> getProductsByCategory(Category category) {
                return getCachedProductsByCategory(category);
            }

            @Override
            public List<Product> searchProducts(String keyword, Double maxPrice, Category category) {
                String q = keyword == null ? "" : keyword.trim().toLowerCase(Locale.ROOT);
                return getCachedProductsByCategory(category).stream()
                    .filter(p -> q.isEmpty()
                        || (p.getName() != null && p.getName().toLowerCase(Locale.ROOT).contains(q))
                        || (p.getBrand() != null && p.getBrand().toLowerCase(Locale.ROOT).contains(q)))
                    .filter(p -> maxPrice == null || p.getPrice() <= maxPrice)
                    .toList();
            }

            @Override
            public Product createProduct(Product product) {
                return productService.createProduct(product);
            }

            @Override
            public void updateProduct(int productId, Product edited) {
                productService.updateProduct(productId, edited);
            }

            @Override
            public void deleteProduct(int productId) {
                productService.deleteProduct(productId);
            }
        };
    }

    private void setupAccountButtonIcon() {
        if (accountButton == null) return;
        accountButton.setGraphic(createNavIcon(SVG_USER, "#E2E8F0"));
        accountButton.setGraphicTextGap(7);
        accountButton.setMinWidth(Region.USE_PREF_SIZE);
    }

    private void setupCartButtonIcon() {
        if (cartButton == null) return;
        cartButton.setGraphic(createNavIcon(SVG_CART, "#E2E8F0"));
        cartButton.setGraphicTextGap(7);
        cartButton.setMinWidth(Region.USE_PREF_SIZE);
    }

    private StackPane createNavIcon(String svgPath, String strokeHex) {
        SVGPath svg = new SVGPath();
        svg.setContent(svgPath);
        svg.setFill(Color.TRANSPARENT);
        svg.setStroke(Color.web(strokeHex));
        svg.setStrokeWidth(1.8);
        svg.setStrokeLineCap(StrokeLineCap.ROUND);
        svg.setStrokeLineJoin(StrokeLineJoin.ROUND);
        svg.setScaleX(0.75);
        svg.setScaleY(0.75);

        StackPane iconBox = new StackPane(new Group(svg));
        iconBox.setPrefSize(18, 18);
        iconBox.setMinSize(18, 18);
        iconBox.setMaxSize(18, 18);
        return iconBox;
    }

    private void setAdminTopBarMode(boolean admin) {
        inAdminMode = admin;
        Node[] storeNodes = { searchNameField, searchButton, pcBuilderButton, cartButton, accountButton };
        for (Node n : storeNodes) {
            if (n != null) {
                n.setVisible(!admin);
                n.setManaged(!admin);
            }
        }
        Node[] adminNodes = { adminModeBadge, adminExitButton };
        for (Node n : adminNodes) {
            if (n != null) {
                n.setVisible(admin);
                n.setManaged(admin);
            }
        }
    }

    private void exitAdminMode() {
        setAdminTopBarMode(false);
        showCatalogView();
        reloadCatalogFromDbAsync();
    }

    // --- WINDOW CONTROLS ---
    @FXML private void handleMinimize() { windowControls.minimize(); }
    @FXML private void handleMaximize() { windowControls.toggleMaximize(); }
    @FXML private void handleClose()    { windowControls.close(); }
    @FXML private void handleLogoClick(){ if (!inAdminMode) showCatalogView(); }
    @FXML private void handleExitAdminFromTopBar() { exitAdminMode(); }

    // --- CATALOG & FILTERS ---
    private void handleCategorySelected(Category category) {
        if (isLoading) return;
        selectedCategory = category;
        sectionTitle.setText(category == null ? "Όλα τα Προϊόντα" : category.getDisplayName());
        List<Product> catProducts = getCachedProductsByCategory(category);
        filterBarHelper.rebuildFiltersFor(category, catProducts);
        showCatalogView();
        applySearchAndFilters();
    }

    private void applySearchAndFilters() {
        if (isLoading) return;
        String q = searchNameField.getText() == null ? "" : searchNameField.getText().trim().toLowerCase(Locale.ROOT);
        List<Product> base = getCachedProductsByCategory(selectedCategory);
        List<Product> searched = q.isEmpty() ? base : base.stream()
            .filter(p -> (p.getName() != null && p.getName().toLowerCase(Locale.ROOT).contains(q))
                      || (p.getBrand() != null && p.getBrand().toLowerCase(Locale.ROOT).contains(q)))
            .toList();
        renderProducts(filterBarHelper.applyFiltersAndSort(searched));
    }

    private void renderProducts(List<Product> products) {
        currentFilteredProducts = products;
        displayedCount = 0;
        catalogScroll.setVvalue(0);

        if (products.isEmpty()) {
            Label empty = new Label("Δεν βρέθηκαν προϊόντα.");
            empty.setStyle("-fx-text-fill: #64748B; -fx-font-size: 15px;");
            productGrid.getChildren().setAll(empty);
            return;
        }
        productGrid.getChildren().clear();
        loadNextPage();
    }

    private void loadNextPage() {
        int end = Math.min(displayedCount + PAGE_SIZE, currentFilteredProducts.size());
        List<Node> batch = new ArrayList<>(end - displayedCount + 1);
        for (int i = displayedCount; i < end; i++) {
            Product p = currentFilteredProducts.get(i);
            batch.add(cardCache.computeIfAbsent(p, prod ->
                ProductUiFactory.createProductCard(prod, this::addToCart, this::showProductDetails)
            ));
        }
        displayedCount = end;

        if (displayedCount < currentFilteredProducts.size()) {
            int remaining = currentFilteredProducts.size() - displayedCount;
            Button loadMoreBtn = new Button("Φόρτωση περισσότερων (" + displayedCount + " από " + currentFilteredProducts.size() + " • +" + remaining + ")");
            loadMoreBtn.setStyle("-fx-background-color: #FFFFFF; -fx-text-fill: #2563EB; -fx-font-weight: bold; -fx-font-size: 13px; "
                + "-fx-padding: 10 24; -fx-background-radius: 20; -fx-border-color: #BFDBFE; -fx-border-radius: 20; -fx-cursor: hand;");
            HBox wrapper = new HBox(loadMoreBtn);
            wrapper.setAlignment(Pos.CENTER);
            wrapper.setPadding(new Insets(12, 0, 20, 0));
            wrapper.prefWidthProperty().bind(productGrid.widthProperty().subtract(60));
            loadMoreBtn.setOnAction(e -> {
                productGrid.getChildren().remove(wrapper);
                loadNextPage();
            });
            batch.add(wrapper);
        }

        productGrid.getChildren().addAll(batch);
    }

    private void showCatalogView() {
        if (mainPane.getCenter() != catalogScroll) {
            setCenterView(catalogScroll);
        }
    }

    private void showProductDetails(Product p) {
        ScrollPane details = ProductUiFactory.createProductDetailsView(p, this::showCatalogView, this::addToCart);
        setCenterView(details);
    }

    private void setCenterView(Node view) {
        mainPane.setCenter(view);
        ProductUiFactory.playViewEnterAnimation(view);
    }

    @FXML
    public void handleSearch() {
        if (inAdminMode) return;
        showCatalogView();
        applySearchAndFilters();
    }

    // --- CART & CHECKOUT ---
    private boolean tryAddToCart(Product p) {
        int currentQty = cart.getOrDefault(p, 0);
        if (p.getStock() <= 0 || currentQty >= p.getStock()) {
            return false;
        }
        cart.put(p, currentQty + 1);
        updateCartButtonLabel();
        return true;
    }

    private void addToCart(Product p) {
        if (!tryAddToCart(p)) {
            String msg = p.getStock() <= 0
                ? "Το προϊόν «" + p.getName() + "» έχει εξαντληθεί."
                : "Έχεις ήδη προσθέσει το μέγιστο διαθέσιμο απόθεμα (" + p.getStock() + " τεμ.) για το «" + p.getName() + "».";
            showInfoModal("Περιορισμός Αποθέματος", msg);
        }
    }

    private void showInfoModal(String titleText, String msg) {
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

        Label icon = new Label("!");
        icon.setAlignment(Pos.CENTER);
        icon.setPrefSize(52, 52);
        icon.setStyle("-fx-background-color: #FEF3C7; -fx-text-fill: #D97706; "
            + "-fx-font-size: 26px; -fx-font-weight: bold; -fx-background-radius: 26;");

        Label title = new Label(titleText);
        title.setWrapText(true);
        title.setStyle("-fx-font-size: 17px; -fx-font-weight: bold; -fx-text-fill: #0F172A; -fx-text-alignment: center;");

        Label body = new Label(msg);
        body.setWrapText(true);
        body.setStyle("-fx-font-size: 13px; -fx-text-fill: #475569; -fx-text-alignment: center;");

        Button okBtn = new Button("Εντάξει");
        okBtn.setMaxWidth(Double.MAX_VALUE);
        okBtn.setStyle("-fx-background-color: #2563EB; -fx-text-fill: #FFFFFF; -fx-font-weight: bold; "
            + "-fx-font-size: 14px; -fx-padding: 10 20; -fx-background-radius: 10; -fx-cursor: hand;");
        okBtn.setOnAction(e -> rootStack.getChildren().remove(backdrop));

        backdrop.setOnMouseClicked(e -> {
            if (e.getTarget() == backdrop) rootStack.getChildren().remove(backdrop);
        });

        modal.getChildren().addAll(icon, title, body, okBtn);
        backdrop.getChildren().add(modal);
        rootStack.getChildren().add(backdrop);
    }

    private void updateCartButtonLabel() {
        int count = cart.values().stream().mapToInt(Integer::intValue).sum();
        cartButton.setText("Καλάθι (" + count + ")");
    }

    @FXML
    public void handleOpenCart() {
        if (inAdminMode) return;
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/Cart.fxml"));
            ScrollPane cartPane = loader.load();

            CartController controller = loader.getController();
            controller.init(cart, this::showCatalogView, this::updateCartButtonLabel, this::handleCheckoutEntry);
            setCenterView(cartPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void handleCheckoutEntry() {
        if (loggedInUser != null) {
            openCheckoutView(loggedInUser);
            return;
        }
        ModalOverlayHelper.showCheckoutAuthModal(
            rootStack,
            () -> openLoginModal(() -> openCheckoutView(loggedInUser)),
            () -> openRegisterModal(() -> openCheckoutView(loggedInUser)),
            () -> openCheckoutView(null)
        );
    }

    private void openCheckoutView(CheckoutController.CustomerProfile user) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/Checkout.fxml"));
            ScrollPane checkoutPane = loader.load();

            CheckoutController controller = loader.getController();
            controller.init(rootStack, cart, user, orderService, this::handleOpenCart, () -> {
                updateCartButtonLabel();
                showCatalogView();
                reloadCatalogFromDbAsync();
            });
            setCenterView(checkoutPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- PC BUILDER & SAVED BUILDS ---
    @FXML
    public void handleOpenPcBuilder() {
        if (isLoading || inAdminMode) return;
        openPcBuilderWith(null);
    }

    private void openPcBuilderWith(Map<Category, Product> initialParts) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/PcBuilder.fxml"));
            ScrollPane builderPane = loader.load();

            PcBuilderController controller = loader.getController();
            controller.init(
                rootStack,
                cachedProductService(),
                this::showCatalogView,
                products -> {
                    List<String> skipped = new ArrayList<>();
                    for (Product p : products) {
                        if (!tryAddToCart(p)) skipped.add(p.getName());
                    }
                    showCatalogView();
                    if (!skipped.isEmpty()) {
                        showInfoModal(
                            "Κάποια εξαρτήματα δεν προστέθηκαν",
                            "Τα παρακάτω προϊόντα δεν είχαν αρκετό απόθεμα:\n• " + String.join("\n• ", skipped)
                        );
                    }
                },
                (buildName, parts) -> {
                    if (loggedInUser == null) {
                        openLoginModal(() -> saveBuildForCurrentUser(buildName, parts));
                    } else {
                        saveBuildForCurrentUser(buildName, parts);
                    }
                }
            );
            if (initialParts != null) {
                controller.loadBuild(initialParts);
            }
            setCenterView(builderPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void saveBuildForCurrentUser(String buildName, Map<Category, Product> parts) {
        if (loggedInUser == null) return;
        try {
            buildService.saveBuild(loggedInUser.email(), buildName, parts);
        } catch (RuntimeException e) {
            showDbError("Αποθήκευση Build", e);
        }
    }

    private void showDbError(String title, Throwable e) {
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle(title);
        alert.setHeaderText("Η ενέργεια δεν ολοκληρώθηκε");
        alert.setContentText(DbErrors.userMessage(e));
        alert.showAndWait();
    }

    // --- AUTH & ACCOUNT PAGE ---
    @FXML
    private void handleAccountClick() {
        if (isLoading || inAdminMode) return;
        if (loggedInUser == null) {
            openLoginModal(null);
            return;
        }
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/Account.fxml"));
            ScrollPane accountPane = loader.load();

            String email = loggedInUser.email();
            List<SavedBuild> userBuilds = new ArrayList<>(buildService.getBuilds(email));

            AccountController controller = loader.getController();
            controller.init(
                authService,
                loggedInUser,
                userBuilds,
                () -> orderService.getOrdersForCustomer(email),
                this::showCatalogView,
                updatedUser -> {
                    loggedInUser = updatedUser;
                    accountButton.setText(updatedUser.firstName());
                },
                build -> openPcBuilderWith(build.parts()),
                build -> {
                    buildService.deleteBuild(build.id(), email);
                    userBuilds.remove(build);
                },
                () -> {
                    loggedInUser = null;
                    accountButton.setText("Λογαριασμός");
                    showCatalogView();
                },
                () -> {
                    loggedInUser = null;
                    accountButton.setText("Λογαριασμός");
                    showCatalogView();
                }
            );
            setCenterView(accountPane);
        } catch (IOException e) {
            e.printStackTrace();
        } catch (RuntimeException e) {
            showDbError("Λογαριασμός", e);
        }
    }

    private void openLoginModal(Runnable afterLoginAction) {
        AuthModalHelper.showLoginModal(
            rootStack,
            authService,
            user -> {
                loggedInUser = user;
                accountButton.setText(user.firstName());
                if (afterLoginAction != null) afterLoginAction.run();
            },
            () -> openRegisterModal(afterLoginAction),
            this::openAdminPanel
        );
    }

    private void openRegisterModal(Runnable afterRegisterAction) {
        AuthModalHelper.showRegisterModal(
            rootStack,
            authService,
            user -> {
                loggedInUser = user;
                accountButton.setText(user.firstName());
                if (afterRegisterAction != null) afterRegisterAction.run();
            },
            () -> openLoginModal(afterRegisterAction)
        );
    }

    private void openAdminPanel() {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/AdminPanel.fxml"));
            ScrollPane adminPane = loader.load();

            AdminPanelController controller = loader.getController();
            controller.init(rootStack, productService, this::exitAdminMode);
            setAdminTopBarMode(true);
            setCenterView(adminPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}   