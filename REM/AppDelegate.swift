import UIKit
import AVFoundation

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        // Le direct continue écran éteint : session audio « lecture »,
        // avec le mode d'arrière-plan « audio » déclaré dans Config/Info.plist.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        Alertes.shared.demarrer()
        return true
    }

    func application(_ application: UIApplication,
                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Alertes.shared.recevoirJetonApple(deviceToken)
    }

    func application(_ application: UIApplication,
                     didFailToRegisterForRemoteNotificationsWithError error: Error) {
        NSLog("REM : inscription aux alertes refusée par Apple : %@", error.localizedDescription)
    }
}
