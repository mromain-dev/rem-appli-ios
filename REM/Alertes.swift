import UIKit
import UserNotifications
import FirebaseCore
import FirebaseMessaging

extension Notification.Name {
    /// Le jeton Firebase du téléphone a changé : l'appli web renvoie ses choix d'alertes au site.
    static let remJetonChange = Notification.Name("REMJetonChange")
}

/// Alertes de REM sur iPhone : autorisation d'iOS, jeton Firebase, alerte touchée.
///
/// Le site envoie les alertes à Firebase, qui les remet au service d'alertes d'Apple.
/// Sans le fichier GoogleService-Info.plist dans l'appli, Firebase reste éteint :
/// l'appli fonctionne, sans alertes (utile pour compiler avant d'avoir créé le projet Firebase).
final class Alertes: NSObject {

    static let shared = Alertes()

    /// Vrai quand Firebase est configuré.
    private(set) var disponibles = false

    /// Alerte touchée avant que la vue web soit prête : elle l'ouvrira au démarrage.
    var adresseEnAttente: URL?

    /// La vue web s'inscrit ici pour ouvrir les alertes touchées.
    var ouvrir: ((URL) -> Void)?

    func demarrer() {
        UNUserNotificationCenter.current().delegate = self
        guard Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil else {
            NSLog("REM : GoogleService-Info.plist absent, alertes coupées dans cette version")
            return
        }
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        disponibles = true
        // Accord déjà donné lors d'un lancement précédent : on renouvelle l'inscription auprès d'Apple.
        UNUserNotificationCenter.current().getNotificationSettings { reglages in
            guard reglages.authorizationStatus == .authorized || reglages.authorizationStatus == .provisional else { return }
            DispatchQueue.main.async { UIApplication.shared.registerForRemoteNotifications() }
        }
    }

    func recevoirJetonApple(_ jeton: Data) {
        guard disponibles else { return }
        Messaging.messaging().apnsToken = jeton
    }

    /// Autorisation, dans les mots de l'API web : granted, denied ou default.
    func permission() async -> String {
        let reglages = await UNUserNotificationCenter.current().notificationSettings()
        switch reglages.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return "granted"
        case .denied:
            return "denied"
        default:
            return "default"
        }
    }

    /// Demande l'accord de l'auditeur (fenêtre d'iOS, une seule fois), puis inscrit le téléphone auprès d'Apple.
    func demander() async -> String {
        let accord = (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])) ?? false
        if accord && disponibles {
            await MainActor.run { UIApplication.shared.registerForRemoteNotifications() }
        }
        if accord { return "granted" }
        return await permission()
    }

    /// Jeton Firebase du téléphone. Au premier lancement, attend quelques secondes le jeton d'Apple.
    func jeton() async -> String? {
        guard disponibles else { return nil }
        var essais = 0
        while Messaging.messaging().apnsToken == nil && essais < 20 {
            essais += 1
            try? await Task.sleep(nanoseconds: 300_000_000)
        }
        guard Messaging.messaging().apnsToken != nil else { return nil }
        return try? await Messaging.messaging().token()
    }

    /// N'accepte qu'une adresse de l'appli REM (https, remradio.fr, /appli/…).
    static func adresseSure(_ lien: String) -> URL? {
        guard let adresse = URL(string: lien, relativeTo: Reglages.adresseAppli)?.absoluteURL,
              adresse.scheme == "https",
              Reglages.estDansAppli(adresse) else { return nil }
        return adresse
    }
}

extension Alertes: UNUserNotificationCenterDelegate {

    /// Appli ouverte : l'alerte s'affiche quand même en bandeau.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .list, .sound])
    }

    /// Alerte touchée : l'article, l'épisode ou l'émission s'ouvre dans l'appli.
    /// Le site place l'adresse dans le champ « url » des données de l'alerte (voir fcm.php de rem-appli).
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        let lien = response.notification.request.content.userInfo["url"] as? String
        DispatchQueue.main.async {
            if let lien = lien, let adresse = Alertes.adresseSure(lien) {
                if let ouvrir = self.ouvrir {
                    ouvrir(adresse)
                } else {
                    self.adresseEnAttente = adresse
                }
            }
            completionHandler()
        }
    }
}

extension Alertes: MessagingDelegate {

    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .remJetonChange, object: nil)
        }
    }
}
