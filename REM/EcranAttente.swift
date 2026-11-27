import UIKit

/// Écran natif affiché pendant le premier chargement, ou quand le réseau manque.
/// Il prend le relais de l'écran de lancement (même fond, même logo).
final class EcranAttente: UIView {

    /// Appelé par le bouton « Réessayer ».
    var reessayer: (() -> Void)?

    private let logo = UIImageView(image: UIImage(named: "LogoLancement"))
    private let roue = UIActivityIndicatorView(style: .large)
    private let message = UILabel()
    private let bouton = UIButton(type: .system)

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(named: "Fond")

        logo.contentMode = .scaleAspectFit
        logo.isAccessibilityElement = true
        logo.accessibilityLabel = "REM"

        message.text = "REM n’arrive pas à se connecter.\nVérifiez votre connexion internet, puis réessayez."
        message.numberOfLines = 0
        message.textAlignment = .center
        message.font = .preferredFont(forTextStyle: .body)
        message.adjustsFontForContentSizeCategory = true
        message.textColor = .label

        var apparence = UIButton.Configuration.filled()
        apparence.title = "Réessayer"
        apparence.baseBackgroundColor = Reglages.bleu
        apparence.baseForegroundColor = .white
        apparence.cornerStyle = .large
        apparence.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 28, bottom: 12, trailing: 28)
        bouton.configuration = apparence
        bouton.addAction(UIAction { [weak self] _ in self?.reessayer?() }, for: .primaryActionTriggered)

        let pile = UIStackView(arrangedSubviews: [logo, roue, message, bouton])
        pile.axis = .vertical
        pile.alignment = .center
        pile.spacing = 24
        pile.translatesAutoresizingMaskIntoConstraints = false
        addSubview(pile)
        NSLayoutConstraint.activate([
            pile.centerYAnchor.constraint(equalTo: safeAreaLayoutGuide.centerYAnchor),
            pile.leadingAnchor.constraint(equalTo: layoutMarginsGuide.leadingAnchor),
            pile.trailingAnchor.constraint(equalTo: layoutMarginsGuide.trailingAnchor),
            logo.heightAnchor.constraint(equalToConstant: 96),
        ])
        montrer(erreur: false)
    }

    required init?(coder: NSCoder) {
        fatalError("EcranAttente se crée seulement par le code")
    }

    /// erreur = false : roue d'attente. erreur = true : message et bouton « Réessayer ».
    func montrer(erreur: Bool) {
        isHidden = false
        alpha = 1
        roue.isHidden = erreur
        message.isHidden = !erreur
        bouton.isHidden = !erreur
        if erreur {
            roue.stopAnimating()
            UIAccessibility.post(notification: .screenChanged, argument: message)
        } else {
            roue.startAnimating()
        }
    }

    func cacher() {
        UIView.animate(withDuration: 0.25, animations: {
            self.alpha = 0
        }, completion: { _ in
            // Un nouvel appel à montrer() pendant le fondu remet alpha à 1 : on ne cache pas.
            guard self.alpha == 0 else { return }
            self.isHidden = true
            self.roue.stopAnimating()
        })
    }
}
