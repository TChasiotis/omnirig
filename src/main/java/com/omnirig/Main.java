package com.omnirig;

import com.omnirig.db.DbErrors;
import com.omnirig.db.HibernateUtil;

import javafx.application.Application;
import javafx.application.Platform;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.stage.Stage;
import javafx.stage.StageStyle;

public class Main extends Application {
    @Override
    public void start(Stage primaryStage) throws Exception {
        // Σύνδεση με τη βάση πριν ανοίξει το παράθυρο (απαιτείται VPN της σχολής)
        try {
            HibernateUtil.getSessionFactory();
        } catch (RuntimeException e) {
            Alert alert = new Alert(Alert.AlertType.ERROR);
            alert.setTitle("OmniRig");
            alert.setHeaderText("Δεν ήταν δυνατή η σύνδεση με τη βάση δεδομένων");
            alert.setContentText(DbErrors.userMessage(e)
                + "\n\nΈλεγξε ότι το VPN της σχολής είναι ενεργό και ότι το αρχείο .env έχει τα σωστά στοιχεία.");
            alert.showAndWait();
            Platform.exit();
            return;
        }

        // Φορτώνει το FXML από τον φάκελο resources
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
        launch(args);
    }
}
