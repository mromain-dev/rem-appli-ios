import UIKit
import WebKit
import SafariServices

/// L'écran unique de l'appli : l'appli web de REM dans une vue web.
///
/// Règles de navigation :
///  - remradio.fr/appli/… s'ouvre dans la vue ;
///  - les autres pages de remradio.fr (confidentialité…) s'ouvrent dans une fiche Safari par-dessus l'appli ;
///  - les autres sites, le téléphone et l'e-mail sortent de l'appli (Safari, Téléphone, Mail).
final class VueWeb: UIViewController {

    private var webView: WKWebView!
    private lazy var attente = EcranAttente()
    /// Vrai dès que la page a été affichée une fois.
    private var pageAffichee = false
    private var observations: [NSKeyValueObservation] = []
    private var styleBarre: UIStatusBarStyle = .darkContent

    override var preferredStatusBarStyle: UIStatusBarStyle { styleBarre }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Fond")

        let config = WKWebViewConfiguration()
        config.limitsNavigationsToAppBoundDomains = true
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.applicationNameForUserAgent = "Mobile/15E148 " + Reglages.marqueNavigateur
        config.userContentController.addScriptMessageHandler(Pont(), contentWorld: .page, name: Reglages.nomPont)

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        // La page gère elle-même les bords de l'écran (viewport-fit=cover et env(safe-area-inset-*)).
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.isHidden = true
        #if DEBUG
        if #available(iOS 16.4, *) { webView.isInspectable = true }
        #endif
        view.addSubview(webView)

        attente.frame = view.bounds
        attente.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        attente.reessayer = { [weak self] in self?.charger(Reglages.adresseAppli) }
        view.addSubview(attente)

        // Barre d'état lisible : texte sombre sur fond clair, clair sur fond sombre (thèmes de l'appli).
        observations = [
            webView.observe(\.underPageBackgroundColor, options: [.new]) { [weak self] _, _ in
                Task { @MainActor in self?.suivreFond() }
            },
            webView.observe(\.themeColor, options: [.new]) { [weak self] _, _ in
                Task { @MainActor in self?.suivreFond() }
            },
        ]

        Alertes.shared.ouvrir = { [weak self] adresse in self?.ouvrirAlerte(adresse) }
        NotificationCenter.default.addObserver(self, selector: #selector(jetonChange), name: .remJetonChange, object: nil)

        // Lancement par une alerte touchée : on ouvre directement son adresse (/appli/?article=…).
        let depart = Alertes.shared.adresseEnAttente ?? Reglages.adresseAppli
        Alertes.shared.adresseEnAttente = nil
        charger(depart)
    }

    private func charger(_ adresse: URL) {
        if !pageAffichee { attente.montrer(erreur: false) }
        webView.load(URLRequest(url: adresse))
    }

    private func suivreFond() {
        let fond = (webView.underPageBackgroundColor ?? .white).resolvedColor(with: traitCollection)
        view.backgroundColor = fond
        let style: UIStatusBarStyle = fond.estClair ? .darkContent : .lightContent
        if style != styleBarre {
            styleBarre = style
            setNeedsStatusBarAppearanceUpdate()
        }
    }

    /// Alerte touchée, appli déjà ouverte : la page ouvre la fiche sans se recharger.
    private func ouvrirAlerte(_ adresse: URL) {
        guard pageAffichee, let actuelle = webView.url, Reglages.estDansAppli(actuelle) else {
            charger(adresse)
            return
        }
        webView.callAsyncJavaScript(
            "if (typeof window.remOuvrirAlerte !== 'function') { return false; } window.remOuvrirAlerte(adresse); return true;",
            arguments: ["adresse": adresse.absoluteString],
            in: nil,
            in: .page
        ) { [weak self] resultat in
            var fait = false
            if case .success(let valeur) = resultat, (valeur as? Bool) == true { fait = true }
            if fait { return }
            Task { @MainActor in self?.charger(adresse) }
        }
    }

    @objc private func jetonChange() {
        guard pageAffichee else { return }
        webView.evaluateJavaScript("window.dispatchEvent(new Event('rem-jeton'))", completionHandler: nil)
    }

    /// Adresse qui ne s'ouvre pas dans la vue principale.
    private func ouvrirHorsAppli(_ adresse: URL) {
        let schema = adresse.scheme?.lowercased() ?? ""
        if (schema == "https" || schema == "http") && Reglages.estDuSite(adresse) {
            let fiche = SFSafariViewController(url: adresse)
            fiche.preferredControlTintColor = Reglages.bleu
            presentateur.present(fiche, animated: true)
        } else {
            UIApplication.shared.open(adresse)
        }
    }

    /// Écran du dessus : une fiche peut déjà être ouverte.
    private var presentateur: UIViewController {
        var haut: UIViewController = self
        while let suivant = haut.presentedViewController, !suivant.isBeingDismissed {
            haut = suivant
        }
        return haut
    }
}

// MARK: - Navigation

extension VueWeb: WKNavigationDelegate {

    func webView(_ webView: WKWebView,
                 decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let adresse = navigationAction.request.url else {
            decisionHandler(.cancel)
            return
        }
        let schema = adresse.scheme?.lowercased() ?? ""
        if schema == "about" || schema == "blob" || schema == "data" {
            decisionHandler(.allow)
            return
        }
        // Cadres intérieurs : laissés à la page.
        if let cadre = navigationAction.targetFrame, !cadre.isMainFrame {
            decisionHandler(.allow)
            return
        }
        if schema == "https" && Reglages.estDansAppli(adresse) {
            decisionHandler(.allow)
            return
        }
        decisionHandler(.cancel)
        ouvrirHorsAppli(adresse)
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        pageAffichee = true
        webView.isHidden = false
        attente.cacher()
        suivreFond()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        echec(error)
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        echec(error)
    }

    private func echec(_ error: Error) {
        let e = error as NSError
        // Navigation annulée (par l'appli ou par la page) : rien à signaler.
        if e.code == NSURLErrorCancelled { return }
        if e.domain == "WebKitErrorDomain" && e.code == 102 { return }
        if !pageAffichee { attente.montrer(erreur: true) }
    }

    /// Le moteur de la page s'est arrêté (mémoire, longue veille) : on recharge l'appli.
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        pageAffichee = false
        webView.isHidden = true
        charger(Reglages.adresseAppli)
    }
}

// MARK: - Fenêtres, micro, messages de la page

extension VueWeb: WKUIDelegate {

    /// Lien « nouvel onglet » ou window.open : pas d'onglet dans l'appli.
    func webView(_ webView: WKWebView,
                 createWebViewWith configuration: WKWebViewConfiguration,
                 for navigationAction: WKNavigationAction,
                 windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let adresse = navigationAction.request.url {
            if adresse.scheme?.lowercased() == "https" && Reglages.estDansAppli(adresse) {
                webView.load(navigationAction.request)
            } else {
                ouvrirHorsAppli(adresse)
            }
        }
        return nil
    }

    /// Micro accordé à remradio.fr seulement, pour le message vocal.
    /// iOS demande en plus l'accord de l'auditeur, une fois (texte NSMicrophoneUsageDescription).
    func webView(_ webView: WKWebView,
                 requestMediaCapturePermissionFor origin: WKSecurityOrigin,
                 initiatedByFrame frame: WKFrameInfo,
                 type: WKMediaCaptureType,
                 decisionHandler: @escaping (WKPermissionDecision) -> Void) {
        let accord = type == .microphone && Reglages.domaines.contains(origin.host.lowercased())
        decisionHandler(accord ? .grant : .deny)
    }

    func webView(_ webView: WKWebView,
                 runJavaScriptAlertPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping () -> Void) {
        let fenetre = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        fenetre.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler() })
        presentateur.present(fenetre, animated: true)
    }

    func webView(_ webView: WKWebView,
                 runJavaScriptConfirmPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping (Bool) -> Void) {
        let fenetre = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        fenetre.addAction(UIAlertAction(title: "Annuler", style: .cancel) { _ in completionHandler(false) })
        fenetre.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler(true) })
        presentateur.present(fenetre, animated: true)
    }
}

// MARK: - Outils

private extension UIColor {
    /// Couleur claire (texte sombre lisible dessus).
    var estClair: Bool {
        var r: CGFloat = 0, v: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        guard getRed(&r, green: &v, blue: &b, alpha: &a) else { return true }
        return 0.299 * r + 0.587 * v + 0.114 * b > 0.55
    }
}
