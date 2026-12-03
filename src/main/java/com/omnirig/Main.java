package com.omnirig;

import com.omnirig.db.HibernateUtil;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.stage.Stage;
import javafx.stage.StageStyle;

import java.util.concurrent.CompletableFuture;

public class Main extends Application {
    @Override
    public void start(Stage primaryStage) throws Exception {
        Parent root = FXMLLoader.load(getClass().getResource("/com/omnirig/views/CustomerDashboard.fxml"));

        primaryStage.setTitle("OmniRig - Hardware Management");
        primaryStage.setScene(new Scene(root, 1200, 750));
        primaryStage.initStyle(StageStyle.UNDECORATED);
        primaryStage.show();
    }

    @Override
    public void stop() {
        HibernateUtil.shutdown();
    }

    public static void main(String[] args) {
        // Προθέρμανση του Hibernate παράλληλα με την εκκίνηση του JavaFX
        CompletableFuture.runAsync(() -> {
            try {
                HibernateUtil.getSessionFactory();
            } catch (RuntimeException ignored) {
                // Αν αποτύχει (π.χ. χωρίς VPN), θα το πιάσει και θα δείξει Alert ο CustomerDashboardController
            }
        });
        launch(args);
    }
}