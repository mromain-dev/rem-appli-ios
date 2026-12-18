# Réponse à Apple : demande d'informations (règle 2.1), 18/12/2026

Apple n'a pas refusé l'appli sur le fond : l'équipe demande des informations avant de juger (« Information Needed »).
Il faut répondre dans App Store Connect (Vérification de l'app > soumission > « Répondre à l'équipe de vérification
des apps », 4 000 signes au plus, fichier joint possible) ET copier les mêmes informations dans le champ « Notes »
des informations pour la vérification de l'app.

Ce fichier est public : aucun secret, aucune donnée personnelle.

## À fournir par Mathieu

1. ~~Vidéo d'écran.~~ Reçue le 18/12 (deuxième prise de Cédric, 2 min 41). Commence sur l'écran d'accueil par le
   lancement de l'appli. iPhone sous iOS 27.2.1 (vérifié dans App Store Connect), build 1.0.0 (5).
   Aucun message d'erreur (images examinées toutes les deux secondes). Copie réduite à 8,9 Mo pour l'envoi,
   hors du dépôt (elle montre des notifications de l'iPhone).
2. ~~Droits musicaux.~~ Mathieu, 18/12 : REM est en règle avec tous les organismes de gestion des droits (SACEM, etc.).

Reste : l'accord de Mathieu sur le texte final ci-dessous, puis l'envoi.

## Scénario de la vidéo (1 à 2 minutes)

Avant : faire le parcours une fois sans filmer, pour vérifier que tout marche (surtout l'écran verrouillé, les alertes
et le téléchargement). Activer « Ne pas déranger » : aucune notification privée ne doit apparaître dans la vidéo.
Enregistrement d'écran depuis le Centre de contrôle. Pas besoin du micro de l'iPhone.

1. Partir de l'écran d'accueil, appli fermée (la retirer du sélecteur d'applis). Toucher l'icône REM Radio.
2. Écouter : lancer le direct. Revenir à l'écran d'accueil, ouvrir le Centre de contrôle : montrer le lecteur REM
   (pause, lecture). Ne pas verrouiller l'iPhone : le verrouillage arrête sans doute l'enregistrement. Revenir dans l'appli.
3. Actualité : faire défiler, ouvrir un article, revenir.
4. Émissions, onglet Grille : toucher une étoile (rappel avant l'émission).
5. Émissions, onglet Réécouter : ouvrir une émission, lancer un épisode, montrer le téléchargement.
6. Message vocal : bouton jaune « Laisser un vocal à l'antenne », accord du micro, enregistrer quelques secondes,
   réécouter, envoyer. Dans le formulaire : nom « Test Apple », e-mail contact@remradio.fr, aucun numéro personnel.
7. Réglages (bouton en haut, à côté du micro) : « Recevoir des alertes », accord d'iOS ; changer de thème
   (Classique, Crépuscule) ; la liste des épisodes téléchargés.

## Texte de la réponse (anglais, à coller)

Hello,

Thank you for your review. Here is the requested information. The screen recording is attached.

1. Screen recording
The recording was made on a physical iPhone running iOS 27.2.1, with build 1.0.0 (5), the build under review, installed through TestFlight. It starts on the Home Screen with launching the app. The first two screens after launch are TestFlight's own tester information. It then shows the typical user flow:
- the notification permission prompt;
- live radio, with the system media controls on the Lock Screen;
- local news by topic, and an article;
- the show schedule, with the star that sets a reminder;
- podcasts: playback speed, and an episode downloaded for offline listening;
- a voice message to the station: recording, playback, form and sending (test data only, with the station's own e-mail address);
- settings: themes, notification topics, a test notification received on the Lock Screen, and downloaded content.
The app has no account, no login, no purchase and no advertising. Voice messages are not shown to other users (see point 2).

2. Purpose and target audience
REM Radio is the official app of REM, 98.4 FM, a non-profit community radio station in Gironde, France. It is published by AIETEM, the non-profit association that runs the station in Sauveterre-de-Guyenne. The audience is the people of the Entre-deux-Mers and Sud-Gironde area (about 200 towns, 180,000 inhabitants) and anyone interested in local life there.
The app brings the local station to listeners' phones wherever they are, including outside FM coverage. It gives background live listening with lock-screen controls, local news, the program schedule, podcasts that can be downloaded for offline listening, push alerts (news by topic, reminders before a favourite show) and a voice message feature so listeners can send local information or reactions to the newsroom.
Voice messages are sent privately to the station team. They are never visible to other users in the app. The team listens to every message before any use on air.

3. Setup and access
No login or account is needed. Open the app and tap play on the "Écouter" screen. The bottom bar gives the three screens: "Écouter" (live), "Actualité" (news) and "Émissions" (schedule in "Grille", podcasts in "Réécouter").
Voice message: tap the yellow button "Laisser un vocal à l'antenne" (or the microphone at the top), allow the microphone, record a few seconds, listen, then send.
Settings ("Réglages", button at the top, next to the microphone): themes, notifications ("Recevoir des alertes"), offline articles and downloaded episodes. Notifications can also be enabled with "Recevoir une alerte pour mes rubriques" on the "Actualité" screen, or the star next to a show on the "Émissions" screen.

4. External services
- remradio.fr: the station's own website (WordPress), which provides the content, the podcasts and receives voice messages. It is served through Cloudflare.
- Infomaniak (Switzerland): live audio streaming.
- Google Firebase Cloud Messaging and Apple Push Notification service: push notifications.
No authentication service, payment processor, data provider or AI service is used.

5. Regional differences
None. The app works the same way in every country where it is available. Content is in French and focused on Gironde.

6. Regulation and third-party material
REM is an FM broadcaster licensed by ARCOM, the French broadcasting regulator (agreement 2023-1067). The app streams the station's own licensed broadcast. Music rights are covered by REM's agreements with the French collective management organisations (including SACEM), for its FM broadcast and its online streaming.

7. In-App Purchase
None. The app is free, with no purchases, subscriptions or advertising.

Best regards,
REM

## Texte pour le champ Notes (remplace l'ancien, 672 signes, limite 4 000)

Information for App Review, as sent in our reply of 18 December 2026 to the Guideline 2.1 request. The screen recording was attached to that reply.

1. Screen recording
The recording was made on a physical iPhone running iOS 27.2.1, with build 1.0.0 (5), the build under review, installed through TestFlight. It starts on the Home Screen with launching the app. The first two screens after launch are TestFlight's own tester information. It then shows the typical user flow:
- the notification permission prompt;
- live radio, with the system media controls on the Lock Screen;
- local news by topic, and an article;
- the show schedule, with the star that sets a reminder;
- podcasts: playback speed, and an episode downloaded for offline listening;
- a voice message to the station: recording, playback, form and sending (test data only, with the station's own e-mail address);
- settings: themes, notification topics, a test notification received on the Lock Screen, and downloaded content.
The app has no account, no login, no purchase and no advertising. Voice messages are not shown to other users (see point 2).

2. Purpose and target audience
REM Radio is the official app of REM, 98.4 FM, a non-profit community radio station in Gironde, France. It is published by AIETEM, the non-profit association that runs the station in Sauveterre-de-Guyenne. The audience is the people of the Entre-deux-Mers and Sud-Gironde area (about 200 towns, 180,000 inhabitants) and anyone interested in local life there.
The app brings the local station to listeners' phones wherever they are, including outside FM coverage. It gives background live listening with lock-screen controls, local news, the program schedule, podcasts that can be downloaded for offline listening, push alerts (news by topic, reminders before a favourite show) and a voice message feature so listeners can send local information or reactions to the newsroom.
Voice messages are sent privately to the station team. They are never visible to other users in the app. The team listens to every message before any use on air.

3. Setup and access
No login or account is needed. Open the app and tap play on the "Écouter" screen. The bottom bar gives the three screens: "Écouter" (live), "Actualité" (news) and "Émissions" (schedule in "Grille", podcasts in "Réécouter").
Voice message: tap the yellow button "Laisser un vocal à l'antenne" (or the microphone at the top), allow the microphone, record a few seconds, listen, then send.
Settings ("Réglages", button at the top, next to the microphone): themes, notifications ("Recevoir des alertes"), offline articles and downloaded episodes. Notifications can also be enabled with "Recevoir une alerte pour mes rubriques" on the "Actualité" screen, or the star next to a show on the "Émissions" screen.

4. External services
- remradio.fr: the station's own website (WordPress), which provides the content, the podcasts and receives voice messages. It is served through Cloudflare.
- Infomaniak (Switzerland): live audio streaming.
- Google Firebase Cloud Messaging and Apple Push Notification service: push notifications.
No authentication service, payment processor, data provider or AI service is used.

5. Regional differences
None. The app works the same way in every country where it is available. Content is in French and focused on Gironde.

6. Regulation and third-party material
REM is an FM broadcaster licensed by ARCOM, the French broadcasting regulator (agreement 2023-1067). The app streams the station's own licensed broadcast. Music rights are covered by REM's agreements with the French collective management organisations (including SACEM), for its FM broadcast and its online streaming.

7. In-App Purchase
None. The app is free, with no purchases, subscriptions or advertising.
