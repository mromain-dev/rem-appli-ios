# Fiche App Store de REM Radio

Textes saisis dans App Store Connect (appli « REM Radio », identifiant `fr.remradio.appli`, langue principale français).
Ce fichier est public : aucun secret, aucune donnée personnelle.

## Informations sur l'app

- Nom : REM Radio
- Sous-titre (30 signes max) : La radio de l'autre Gironde
- Catégorie principale : Musique. Catégorie secondaire : Actualités.
- Éditeur affiché : AIETEM (choisi le 17/12/2026, définitif).
- Droits sur le contenu : l'appli diffuse de la musique et des contenus de tiers ; réponse « oui, avec les droits »,
  REM étant une radio autorisée par l'ARCOM qui diffuse sa propre antenne. Répondu « oui » le 17/12/2026.
- Politique de confidentialité : https://remradio.fr/application-rem-politique-de-confidentialite/

## Version 1.0

**Texte promotionnel** (170 signes max)

Le direct de REM, 98.4 FM, l'actualité de l'Entre-deux-Mers et du Sud-Gironde, et les podcasts de toutes nos émissions.

**Description**

REM, c'est la radio de l'autre Gironde : de Sauveterre à La Réole, de Langon à Castillon. Avec l'appli, emportez-la partout.

ÉCOUTER LE DIRECT
- Le 98.4 FM en un geste, même écran éteint.
- Le titre en cours et l'émission du moment.
- Une minuterie de sommeil pour s'endormir avec REM.

L'ACTUALITÉ DE CHEZ VOUS
- Les infos locales de l'Entre-deux-Mers et du Sud-Gironde.
- Vos rubriques préférées : vie locale, sorties, culture et patrimoine, économie et terroir.
- Des alertes quand un article vous concerne, si vous le souhaitez.

LES ÉMISSIONS ET LES PODCASTS
- La grille des programmes, jour par jour.
- Toutes les émissions à réécouter.
- Les épisodes à télécharger, pour écouter sans réseau.
- Une étoile pour être prévenu avant votre émission.

VOTRE VOIX À L'ANTENNE
- Laissez un message vocal à la radio : une info de votre commune, une réaction, une dédicace.
- Vous vous écoutez avant d'envoyer. L'équipe écoute chaque message avant diffusion.

Sans compte, sans publicité, sans suivi. REM est une radio associative, éditée par l'association AIETEM, à Sauveterre-de-Guyenne.

**Mots-clés** (100 signes max, 96 utilisés)

radio,98.4,FM,Gironde,Entre-deux-Mers,Sauveterre,La Réole,Langon,podcast,actualité,locale,direct

- URL d'assistance : https://remradio.fr/contacts/
- URL marketing : https://remradio.fr/
- Copyright : 2026 AIETEM

## Captures (iPhone 6,3 pouces, 1206 x 2622, format obligatoire en 2026)

Dossier `captures-6.3/`. Faites le 17/12/2026 sur l'appli web en ligne, vue de 402 x 874 points à l'échelle 3,
avec un pont natif factice (pas de bandeau « Installer l'appli », pas de comptage envoyé).
Sur l'écran Écouter, la pochette du disque est remplacée par le logo REM (pas d'image d'artiste dans la fiche).
Ordre : Écouter, Actualité, Émissions, Vocal, Écouter en thème sombre. Envoyées dans App Store Connect le 17/12/2026.

## Déjà fait dans App Store Connect (17/12/2026)

App ID `fr.remradio.appli` (notifications push), fiche de l'app, textes de la version 1.0, captures, catégories,
droits sur le contenu, classification 4+, gratuit, 174 pays (tous sauf la Chine continentale, qui demande des
déclarations à part), questionnaire de confidentialité publié, statut DSA « non commerçant », publication manuelle après validation
(choix de Mathieu : annoncer la sortie le jour voulu).
Manque : une version compilée (build) envoyée par TestFlight, puis « Ajouter pour vérification ».

## Confidentialité de l'app (questionnaire App Privacy)

Aucun suivi (tracking). Données collectées :

| Type | Usage | Liée à l'identité | Pourquoi |
|---|---|---|---|
| Coordonnées : nom, e-mail, téléphone | Fonctionnalité de l'app | Oui | Formulaire du message vocal, pour répondre |
| Contenu de l'utilisateur : données audio | Fonctionnalité de l'app | Oui | Message vocal envoyé à la radio |
| Identifiants : identifiant de l'appareil | Fonctionnalité de l'app, analyse | Non | Jeton Firebase des alertes ; identifiant aléatoire du comptage des installations (haché) |

## Classification par âge

Tout public : aucune violence, aucun contenu sexuel, pas de jeu d'argent, pas de navigation web libre
(les autres sites s'ouvrent dans Safari), pas d'échange entre utilisateurs (le message vocal va à l'équipe, qui écoute avant diffusion).

Confirmé par Mathieu le 2026-12-17 : pas de références à l'alcool, pas de jeux-concours, pas de publicité dans l'appli.
Toutes les réponses du questionnaire d'Apple restent à « aucun » : 4+.

## Notes pour l'examen d'Apple (règle 4.2)

À coller dans « Informations pour la vérification de l'app ». Aucun compte n'est nécessaire.

REM Radio is the official app of REM, a licensed community FM radio station in Gironde, France (98.4 FM, ARCOM authorization 2023-1067).
Beyond the station's website, the app provides native features:
- Background live audio with lock-screen controls (audio background mode).
- Push notifications for local news by topic and reminders before favourite shows (Firebase Cloud Messaging / APNs).
- Podcast episodes downloaded for offline listening.
- Voice messages recorded with the microphone and sent to the newsroom.
- Native offline and loading screens.
No login is required. To test the voice message: tap the yellow microphone, record a few seconds, listen, then send.
