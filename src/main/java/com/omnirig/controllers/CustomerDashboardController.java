package com.omnirig.controllers;

import com.omnirig.models.Category;
import com.omnirig.models.Product;
import com.omnirig.models.SavedBuild;
import com.omnirig.db.DbErrors;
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

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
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

public class CustomerDashboardController {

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
        filterBarHelper.rebuildFiltersFor(null, productService.getAllProducts());

        renderProducts(productService.getAllProducts());
        updateCartButtonLabel();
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

    // --- WINDOW CONTROLS ---
    @FXML private void handleMinimize() { windowControls.minimize(); }
    @FXML private void handleMaximize() { windowControls.toggleMaximize(); }
    @FXML private void handleClose()    { windowControls.close(); }
    @FXML private void handleLogoClick(){ showCatalogView(); }

    // --- CATALOG & FILTERS ---
    private void handleCategorySelected(Category category) {
        selectedCategory = category;
        sectionTitle.setText(category == null ? "Όλα τα Προϊόντα" : category.getDisplayName());
        List<Product> catProducts = (category == null)
            ? productService.getAllProducts()
            : productService.getProductsByCategory(category);
        filterBarHelper.rebuildFiltersFor(category, catProducts);
        showCatalogView();
        applySearchAndFilters();
    }

    private void applySearchAndFilters() {
        List<Product> searched = productService.searchProducts(searchNameField.getText(), null, selectedCategory);
        renderProducts(filterBarHelper.applyFiltersAndSort(searched));
    }

    private void renderProducts(List<Product> products) {
        productGrid.getChildren().clear();
        if (products.isEmpty()) {
            Label empty = new Label("Δεν βρέθηκαν προϊόντα.");
            empty.setStyle("-fx-text-fill: #64748B; -fx-font-size: 15px;");
            productGrid.getChildren().add(empty);
            return;
        }
        for (Product p : products) {
            productGrid.getChildren().add(
                ProductUiFactory.createProductCard(p, this::addToCart, this::showProductDetails)
            );
        }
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
        showCatalogView();
        applySearchAndFilters();
    }

    // --- CART & CHECKOUT ---
    private void addToCart(Product p) {
        cart.merge(p, 1, Integer::sum);
        updateCartButtonLabel();
    }

    private void updateCartButtonLabel() {
        int count = cart.values().stream().mapToInt(Integer::intValue).sum();
        cartButton.setText("Καλάθι (" + count + ")");
    }

    @FXML
    public void handleOpenCart() {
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
            controller.init(cart, user, orderService, this::handleOpenCart, () -> {
                updateCartButtonLabel();
                // Επαναφόρτωση καταλόγου ώστε να φαίνεται το νέο απόθεμα
                handleCategorySelected(selectedCategory);
            });
            setCenterView(checkoutPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- PC BUILDER & SAVED BUILDS ---
    @FXML
    public void handleOpenPcBuilder() {
        openPcBuilderWith(null);
    }

    private void openPcBuilderWith(Map<Category, Product> initialParts) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/omnirig/views/PcBuilder.fxml"));
            ScrollPane builderPane = loader.load();

            PcBuilderController controller = loader.getController();
            controller.init(
                rootStack,
                productService,
                this::showCatalogView,
                products -> {
                    for (Product p : products) addToCart(p);
                    showCatalogView();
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
            controller.init(rootStack, productService, () -> {
                handleCategorySelected(selectedCategory);
            });
            setCenterView(adminPane);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}