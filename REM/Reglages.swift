import UIKit

/// Réglages de l'appli iPhone de REM. Ce qui touche au site se change ici, et seulement ici.
enum Reglages {

    /// Adresse ouverte au lancement : l'appli web de REM (extension WordPress rem-appli).
    static let adresseAppli = URL(string: "https://remradio.fr/appli/")!

    /// Domaines du site. Ils figurent aussi dans WKAppBoundDomains (Config/Info.plist) :
    /// sans cela, le service worker de l'appli web (écoute hors connexion) ne tourne pas.
    static let domaines: Set<String> = ["remradio.fr", "www.remradio.fr"]

    /// Ajouté à l'identité du navigateur : l'appli web y lit qu'elle tourne dans l'appli iPhone.
    static let marqueNavigateur = "REMAppliIOS/1"

    /// Nom du pont entre l'appli web et l'iPhone : window.webkit.messageHandlers.remNatif
    static let nomPont = "remNatif"

    /// Bleu de REM (#1e73be).
    static let bleu = UIColor(red: 0x1E / 255.0, green: 0x73 / 255.0, blue: 0xBE / 255.0, alpha: 1)

    /// Adresse du site remradio.fr (n'importe quelle page).
    static func estDuSite(_ adresse: URL) -> Bool {
        guard let hote = adresse.host?.lowercased() else { return false }
        return domaines.contains(hote)
    }

    /// Adresse de l'appli web elle-même (/appli et tout ce qui est dessous).
    /// Note : URL.path enlève la barre finale, « /appli/ » devient « /appli ».
    static func estDansAppli(_ adresse: URL) -> Bool {
        guard estDuSite(adresse) else { return false }
        let chemin = adresse.path
        return chemin == "/appli" || chemin.hasPrefix("/appli/")
    }
}
