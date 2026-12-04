import UIKit
import WebKit

/// Pont entre l'appli web (remradio.fr/appli) et l'iPhone.
///
/// Côté web : window.webkit.messageHandlers.remNatif.postMessage({ action: '…' }) renvoie une promesse.
/// Actions :
///  - etat      → { permission: 'granted' | 'denied' | 'default', alertes: true | false, version: '1.0.0' }
///  - demander  → { permission: … } après la fenêtre d'accord d'iOS
///  - jeton     → { jeton: '…' | null } jeton Firebase à envoyer au site
///  - reglages  → ouvre les réglages des notifications de l'appli dans iOS
final class Pont: NSObject, WKScriptMessageHandlerWithReply {

    func userContentController(_ userContentController: WKUserContentController,
                               didReceive message: WKScriptMessage,
                               replyHandler: @escaping (Any?, String?) -> Void) {
        // Seules les pages de remradio.fr parlent au pont.
        guard Reglages.domaines.contains(message.frameInfo.securityOrigin.host.lowercased()),
              let corps = message.body as? [String: Any],
              let action = corps["action"] as? String else {
            replyHandler(nil, "refusé")
            return
        }
        Task { @MainActor in
            switch action {
            case "etat":
                let permission = await Alertes.shared.permission()
                let reponse: [String: Any] = [
                    "permission": permission,
                    "alertes": Alertes.shared.disponibles,
                    "version": Pont.version,
                ]
                replyHandler(reponse, nil)
            case "demander":
                let permission = await Alertes.shared.demander()
                let reponse: [String: Any] = ["permission": permission]
                replyHandler(reponse, nil)
            case "jeton":
                let reponse: [String: Any]
                if let jeton = await Alertes.shared.jeton() {
                    reponse = ["jeton": jeton]
                } else {
                    reponse = ["jeton": NSNull()]
                }
                replyHandler(reponse, nil)
            case "reglages":
                if let adresse = URL(string: UIApplication.openNotificationSettingsURLString) {
                    // Dans une tâche asynchrone, open() est la version async : on attend la fin.
                    _ = await UIApplication.shared.open(adresse)
                }
                replyHandler(true, nil)
            default:
                replyHandler(nil, "action inconnue")
            }
        }
    }

    static var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }
}
