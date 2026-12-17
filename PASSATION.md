# Passation REM Appli iOS

## 2026-12-17 16 h 15 · Claude Code
- Fait : icône 1024 refaite (logo REM 3000 px). App Store Connect rempli : App ID `fr.remradio.appli` avec notifications,
  fiche « REM Radio » (éditeur affiché AIETEM), textes de la version 1.0, 5 captures 6,3 pouces, 4+, gratuit,
  174 pays sans la Chine continentale, confidentialité publiée, DSA « non commerçant ». Détail dans `AppStore/fiche.md`.
  Page « Application REM : politique de confidentialité » du site retouchée pour l'iPhone (Firebase, coordonnées du vocal).
- Fichiers touchés : `REM/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png`, `AppStore/`, `CLAUDE.md`.
- Bloqué : l'accès à l'API d'App Store Connect ne peut être demandé que par le titulaire du compte Apple.
  Sans clé d'API, pas d'envoi TestFlight depuis GitHub.
- Reste à faire : voir « Reste à faire » dans `CLAUDE.md` (clé d'API, secrets GitHub, Firebase, TestFlight, envoi en examen).
- Compilation de contrôle avec la nouvelle icône : verte le 17/12 (2e tentative ; la 1re a échoué faute de Mac libre chez GitHub).
