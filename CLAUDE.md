# REM Appli iOS (dossier rem-appli-ios)

Appli iPhone de REM pour l'App Store. Projet créé le 2026-11-27. Compile sur GitHub depuis le 2026-12-04 ; premier envoi TestFlight réussi le 2026-12-17 (build 4).

## But

Publier l'appli de REM sur l'App Store, au nom de l'association (compte développeur Apple de l'AIETEM).
L'appli iPhone est une enveloppe : elle affiche l'appli web de REM (remradio.fr/appli, extension WordPress rem-appli)
et lui ajoute ce que Safari ne donne pas : alertes par le service d'Apple, écoute écran éteint garantie, présence sur l'App Store.

Le contenu de l'appli (direct, actualité, grille, podcasts, vocal) reste dans rem-appli. Une correction du contenu se fait là-bas,
pas ici. Ce dépôt ne contient que l'enveloppe iPhone.

## Noms et identifiants

- Nom du projet : REM Appli iOS. Dossier et dépôt Git : `rem-appli-ios`.
- Nom affiché sous l'icône : REM Radio (comme sur Android).
- Identifiant de l'appli (bundle ID) : `fr.remradio.appli`, le même que le paquet Android.
- Cible Xcode : REM. iPhone seulement (pas d'iPad : pas de captures iPad à fournir). iOS 16 minimum.
- Version : `MARKETING_VERSION` dans project.yml (1.0.0). Le numéro de compilation est celui de l'exécution GitHub Actions.

## Organisation

- `project.yml` : description du projet Xcode (outil XcodeGen). Le `.xcodeproj` n'est pas dans Git ; la compilation le fabrique.
- `REM/` : code Swift et images.
  - `Reglages.swift` : adresse de l'appli web, domaines, marque `REMAppliIOS/1` ajoutée à l'identité du navigateur.
  - `VueWeb.swift` : l'écran unique (vue web), règles des liens, micro, barre d'état.
  - `Pont.swift` : pont JavaScript `window.webkit.messageHandlers.remNatif` (actions etat, demander, jeton, reglages).
  - `Alertes.swift` : autorisation d'iOS, jeton Firebase, alerte touchée.
  - `EcranAttente.swift` : écran natif de chargement et d'absence de réseau.
  - `Assets.xcassets` : icône 1024, logo de lancement, couleur de fond.
- `Config/Info.plist` : textes et réglages d'iOS (micro, arrière-plan audio, domaines de l'appli).
- `Config/REM.entitlements` : droit aux alertes (aps-environment).
- `ExportOptions.plist` : envoi vers App Store Connect.
- `.github/workflows/iphone.yml` : compilation sur un Mac de GitHub, envoi sur TestFlight à la demande.

## Fonctionnement

- Liens : remradio.fr/appli/ s'ouvre dans l'appli ; les autres pages de remradio.fr (confidentialité) dans une fiche Safari
  par-dessus l'appli ; les autres sites, `tel:` et `mailto:` sortent vers Safari, Téléphone ou Mail.
- Domaines de l'appli (WKAppBoundDomains) : remradio.fr et www.remradio.fr. Sans eux, le service worker ne tourne pas
  (hors connexion, épisodes téléchargés). Contrepartie : la vue ne peut pas naviguer vers d'autres sites.
- Son : mode d'arrière-plan « audio » et session audio « lecture ». Les commandes de l'écran verrouillé viennent de
  l'appli web (Media Session).
- Micro : accordé à remradio.fr seulement, pour le message vocal. iOS demande l'accord une fois.
- Alertes : l'appli web demande l'accord et le jeton Firebase par le pont, puis s'abonne auprès du site
  (route `rem-appli/v1/abonnement`, champ `fcm`). Le site envoie par l'API Firebase HTTP v1 (fichier `fcm.php` de rem-appli).
  Le champ `url` des données de l'alerte donne la fiche à ouvrir quand on la touche.
- Sans `REM/GoogleService-Info.plist`, Firebase reste éteint : l'appli se lance et marche, sans alertes.

## Compilation (sans Mac)

GitHub Actions, machine `macos-26` (Xcode 26).
- Envoi sur la branche main : compilation de contrôle pour le simulateur, sans signature.
- Actions > Appli iPhone > Run workflow, case « Envoyer sur TestFlight » : archive signée dans le nuage par Apple,
  puis envoi sur App Store Connect.

Dépôt public : minutes de Mac gratuites. Dépôt privé : quota gratuit limité, les minutes de Mac comptent davantage.
Le dépôt ne contient aucun secret.

### Secrets GitHub (Settings > Secrets and variables > Actions)

- `APPLE_TEAM_ID` : identifiant d'équipe Apple (10 caractères, page Membership du compte développeur).
- `ASC_KEY_ID`, `ASC_ISSUER_ID`, `ASC_KEY_P8` : clé d'API App Store Connect (Users and Access > Integrations >
  App Store Connect API). Rôle Admin, nécessaire pour la signature dans le nuage. `ASC_KEY_P8` = contenu du fichier .p8.
- `GOOGLE_SERVICE_INFO_PLIST` : fichier GoogleService-Info.plist de l'appli iOS du projet Firebase, encodé en base64.

Ne jamais écrire ces valeurs dans un fichier du dépôt, un message ou une fiche.

## État

- 2026-11-27 : projet créé, code écrit. Syntaxe Swift vérifiée sous Linux (swift-frontend -parse). Les types et UIKit
  ne sont vérifiés qu'à la première compilation sur Mac : s'attendre à une ou deux corrections.
- 2026-12-04 : dépôt GitHub `mromain-dev/rem-appli-ios` (public depuis le 2026-12-04, licence GPL v3 ajoutée par GitHub). Commits signés
  de l'adresse neutre GitHub (réglée dans `.git/config` du dépôt), jamais d'adresse personnelle.
  Première compilation : une erreur (Pont.swift, `UIApplication.open` à attendre avec `await`), corrigée.
  Deuxième compilation de contrôle verte (BUILD SUCCEEDED, environ 6 minutes, Firebase sans fichier donc sans alertes).
- Dépôt public : minutes de Mac gratuites. Tout ce qui est écrit ici est lisible par tous : aucun secret, aucune
  donnée personnelle. `[skip ci]` dans le message d'un commit qui ne touche que la documentation.
- Côté site : le pont iPhone et l'envoi Firebase sont en ligne (rem-appli 1.36.0 sur remradio.fr, vérifié le 2026-12-17).
- 2026-12-17 : icône 1024 refaite à partir du logo REM en 3000 px. App Store Connect rempli (voir `AppStore/fiche.md`) :
  App ID avec notifications, fiche « REM Radio » (nom libre), éditeur affiché AIETEM, textes, 5 captures 6,3 pouces,
  4+, gratuit, 174 pays sans la Chine continentale, confidentialité publiée, DSA « non commerçant ».
  Politique de confidentialité de l'appli mise à jour pour l'iPhone (Firebase, coordonnées du vocal).
- Levé le soir même (le titulaire a cliqué). Blocage du 2026-12-17 : la clé d'API d'App Store Connect demande que le titulaire du compte Apple « demande l'accès »
  (Utilisateurs et accès > Intégrations > API App Store Connect). Un administrateur ne peut pas le faire.

- 2026-12-17 soir : clé d'API d'équipe et secrets Apple dans GitHub ; premier envoi TestFlight (build 4, sans alertes),
  groupe interne « Équipe REM ». Firebase : projet `rem-appli` sur le compte Google de REM, organisation remradio.fr,
  sans Analytics ni Gemini ; appli iOS `fr.remradio.appli` ; clé APNs « REM Alertes » (Sandbox & Production) importée
  en production ; secret `GOOGLE_SERVICE_INFO_PLIST` ; compte de service collé dans Réglages > Appli REM (« réglé »).
  Exception de sécurité : la règle Google « Désactiver la création de clés de compte de service »
  (iam.disableServiceAccountKeyCreation) est levée sur le seul projet rem-appli (le reste de remradio.fr l'applique).

## Reste à faire, dans l'ordre

1. ~~Dépôt GitHub, premier envoi, compilation de contrôle verte.~~ Fait le 2026-12-04.
2. ~~Accès à l'API App Store Connect (titulaire du compte).~~ Fait le 2026-12-17.
3. ~~Clé d'API d'équipe et secrets Apple dans GitHub.~~ Fait le 2026-12-17.
4. ~~Firebase (projet rem-appli, APNs, plist, compte de service).~~ Fait le 2026-12-17.
5. ~~Build 5 avec alertes sur TestFlight et rattaché à la version 1.0.~~ Fait le 2026-12-17. Installé sur l'iPhone de Mathieu (2 sessions au 18/12) ; essais complets non confirmés.
6. ~~Envoyer la version 1.0 en examen.~~ Fait le 2026-12-18 à 13 h 10 : version 1.0 (build 5) « En attente de vérification ».
   Apple annonce jusqu'à 48 heures, plus pendant les fêtes.
   18/12 à 15 h 15 : « Refusé », demande d'informations (règle 2.1) : vidéo d'écran sur iPhone, but de l'appli,
   accès, services externes, différences régionales, droits, achats. Brouillon : `AppStore/reponse-apple-2026-12-18.md`.
   Reste : vidéo et droits musicaux (Mathieu), réponse dans App Store Connect + même texte dans les Notes, puis
   vérifier si « Soumettre à nouveau » est nécessaire.
7. Après l'accord d'Apple : sortie manuelle, Mathieu clique « Publier » (Distribution > version 1.0).
   En cas de refus (règle 4.2 possible) : lire le motif dans Vérification de l'app et répondre.
8. ~~Bêta publique.~~ Build 5 approuvé par Apple le 18/12. Lien public du groupe « Auditeurs » :
   https://testflight.apple.com/join/5w3AFyx3. Post Facebook publié le 18/12 à 16 h 35, avec une vignette Canva
   (adresse et détails dans `AppStore/post-facebook-beta.md`).

## Fragile ou à vérifier

- Avertissement d'Apple ITMS-90725 (build 4, 17/12/2026) : compilé avec le SDK iOS 26.5. À partir d'avril 2027,
  Apple exige le SDK iOS 27 (Xcode 27). Avant tout envoi après mars 2027, choisir Xcode 27 dans `iphone.yml`
  (si l'image macos-26 l'a, sinon une image plus récente). Pas bloquant pour la version 1.0.
- Signature dans le nuage : si l'archive échoue faute d'appareil enregistré (profil de développement), passer à une
  signature manuelle (certificat de distribution et profil App Store en secrets).
- Écran verrouillé : commandes et pochette à vérifier sur iPhone réel, appli en arrière-plan plus de 30 minutes.
- Avertissement de compilation : `Alertes.swift:82`, `Messaging.messaging().token()` est déclaré obsolète par la
  version actuelle de Firebase (remplaçant indiqué : `register(completion:)`). Marche encore ; à changer si une
  version future de Firebase le retire.
- Images dans les alertes : ignorées sur iPhone sans extension de notification (non prévue).
- Règle 4.2 d'Apple (appli trop proche d'un site) : risque de refus au premier examen. Arguments : direct écran éteint,
  alertes, épisodes téléchargés pour l'écoute hors connexion, message vocal.

## Tester (sur iPhone, par TestFlight)

1. Lancement, direct, écran verrouillé, appli en arrière-plan.
2. Mode avion au lancement : écran « Réessayer », puis retour du réseau.
3. Réglages de l'appli > Alertes : accord d'iOS, alerte test, alerte touchée appli fermée et appli ouverte.
4. Message vocal : accord du micro, enregistrement, envoi.
5. Liens : Confidentialité (fiche Safari), Écrire à REM (Mail), lien vers un autre site (Safari).
6. Thèmes clair, sombre, crépuscule : barre d'état lisible.

## Règles

- Écrire « REM », jamais l'ancien nom de la radio.
- Couleurs : bleu #1e73be, vert #6abd44, anthracite #353535, or #f5c451.
- Code léger : pas de bibliothèque en plus de Firebase Messaging.
- Toute modification du projet Xcode passe par project.yml.
- Changer `MARKETING_VERSION` à chaque version envoyée en examen.
