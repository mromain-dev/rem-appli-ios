# Passation REM Appli iOS

## 2026-12-18 20 h 55 · Claude Code
- Surveillance horaire de l'examen App Store arrêtée à la demande de Mathieu (tâche supprimée).
- Dernier contrôle vers 20 h 20 : toujours « Refusée », 1 seul message d'Apple (règle 2.1).
- Réponse à Apple toujours PAS envoyée : elle attend l'accord de Mathieu (voir l'entrée de 17 h 35).
- Plus personne ne surveille : regarder soi-même App Store Connect (Vérification de l'app) après l'envoi.

## 2026-12-18 19 h 15 · Claude Code
- Post Instagram de la bêta publié sur @remradio33 (instagram.com dans Brave) :
  https://www.instagram.com/remradio33/p/DhGXs_oOUKi/ . Détails dans `AppStore/post-instagram-beta.md`.
- Image : capture de Mathieu (écran Écouter, thème studio) posée entière sur fond bleu REM, format 4:5,
  dossier `AppStore/instagram-beta/`. Légende = texte Facebook validé, ligne du lien adaptée (non cliquable).
- Le compte Instagram n'est pas relié à la Page dans Meta Business Suite. Les liens de la bio ne se changent
  que dans l'appli Instagram du téléphone : le lien TestFlight n'y est pas.
- Contrôles App Store de 18 h et 19 h : rien de nouveau (toujours « Refusée », 1 message).
- En attente : l'accord de Mathieu sur la réponse à Apple (entrée de 17 h 35), toujours rien d'envoyé.

## 2026-12-18 17 h 35 · Claude Code
- Réponse à Apple (règle 2.1) prête, PAS envoyée : elle attend l'accord de Mathieu sur le texte final.
- Nouvelle vidéo de Cédric (2 min 41) : commence sur l'écran d'accueil par le lancement de l'appli, iOS 27.2.1,
  build 1.0.0 (5), aucun message d'erreur. Copie réduite à 8,9 Mo sur le bureau de Mathieu
  (`REM-Radio-review-1.0.0-5.mp4`), hors du dépôt : on y voit des notifications et des icônes de l'iPhone.
- Droits musicaux : Mathieu confirme que REM est en règle avec les organismes de gestion (SACEM, etc.).
- `AppStore/reponse-apple-2026-12-18.md` : point 1 réécrit d'après la vidéo, point 6 complété, version « Notes »
  ajoutée (3 808 signes ; remplacera les 672 signes actuels du champ Notes, limite 4 000).
- Formulaire de réponse vu : « Joindre un fichier », brouillon possible. « Soumettre à nouveau » semblait grisé :
  à relire après la réponse. La pièce jointe de la fiche accepte .png, .mp4, .m4v, .mov.
- Après l'accord : réponse + vidéo, puis Notes (+ vidéo en pièce jointe de la fiche), puis « Soumettre à nouveau »
  s'il est actif.

## 2026-12-18 17 h 10 · Claude Code
- Correction de l'entrée de 16 h 30 : le post de la bêta n'était pas programmé. Il est parti à 16 h 35, sans
  « À Sauveterre-de-Guyenne, » au début (cause inconnue). Adresse :
  https://www.facebook.com/remradio33/posts/pfbid02afUT1ZoBetHNaQEv5C9tWxhs9aMa8HBGnHrL7nWY7ib26QJNdVGgi1rFgVbFsqk1l
- À la demande de Mathieu : vignette Canva (DAHeGGGPyTA) à la place des trois captures, texte alternatif rempli,
  début du texte rétabli. Post modifié, pas supprimé : la réaction et le commentaire restent. Texte vérifié identique
  au fichier (1006 caractères). Aucun doublon dans les publications programmées.
- Fichiers : `AppStore/facebook-beta/vignette-beta-iphone.jpg`, `AppStore/post-facebook-beta.md`, `CLAUDE.md`.
- Tâche c182b2c5 (vérification de 18 h 41) annulée ; 76d61629 (examen App Store) continue.
- Vu en passant dans Business Suite : un post programmé le 11/12 à 14 h (marchés de Noël) est en « Échec de la publication ».

## 2026-12-18 16 h 30 · Claude Code
- Bêta : build 5 « Approuvé » par Apple pour les tests externes. Le lien public du groupe « Auditeurs » existait déjà :
  https://testflight.apple.com/join/5w3AFyx3 (aucun critère, pas de limite ; réponse 200, « Join the REM Radio beta »).
- Lien mis dans `AppStore/post-facebook-beta.md` (commit 3199df7).
- Post Facebook programmé sur la Page REM le 18/12 à 18 h 30, depuis le composeur de facebook.com (celui de Meta
  Business Suite ne propose pas de texte alternatif). Texte vérifié identique au fichier, trois photos dans l'ordre,
  chacune avec son texte alternatif. Visible dans Tableau de bord professionnel > Planificateur.
- Tâches de la session : 76d61629 (examen App Store seulement, toutes les heures de 8 h à 20 h) et c182b2c5
  (18 h 41 : vérifier la publication du post et donner son adresse à Mathieu).
- Reste : réponse à Apple (vidéo, droits musicaux, accord de Mathieu).

## 2026-12-18 16 h 15 · Claude Code
- Procédure de réponse à Apple envoyée par mail à Cédric (15 h 54), pour lui et son Claude.
- Vidéo de Cédric reçue par WhatsApp (2 min 26, réduite à 384 × 848, 23,7 Mo). Hors du dépôt : elle reste sur le
  poste de Mathieu. Elle montre presque tout le parcours (direct, actualité, étoile de la grille, épisode téléchargé,
  vocal avec accord du micro, réglages, alerte test reçue, commandes de l'écran verrouillé et du Centre de contrôle).
- Trois écarts : elle ne commence pas au lancement (Apple l'exige) ; vers 2 min 07, le direct affiche « Le direct ne
  démarre pas » puis repart au deuxième appui ; on voit l'aperçu d'un mail interne sur l'écran verrouillé.
- App Store Connect : toujours un seul message (Apple), personne n'a répondu. Le bouton « Soumettre à nouveau » existe.
- Reste : choix de Mathieu (nouvelle prise ou celle-ci), droits musicaux, accord sur le texte final, puis réponse.
- À vérifier côté rem-appli : si l'erreur du direct revient dans la nouvelle prise, c'est un vrai défaut à corriger.

## 2026-12-18 16 h 00 · Claude Code
- Apple a répondu à 15 h 15 : version 1.0 « Refusé », règle 2.1 (Information Needed). Pas un refus sur le fond :
  Apple demande une vidéo d'écran sur iPhone et sept réponses. Brouillon de réponse en anglais et scénario de la
  vidéo dans `AppStore/reponse-apple-2026-12-18.md` (3 250 signes sur 4 000). Rien n'est envoyé à Apple.
- Le formulaire de réponse accepte des fichiers joints (tout type, plusieurs). L'envoi de fichiers par Claude in
  Chrome est limité à 10 Mo : Mathieu joindra sans doute la vidéo lui-même.
- Réglages de l'appli web (bouton en haut, à côté du micro) : thèmes Classique / Crépuscule / Studio, « Recevoir des
  alertes », articles sans réseau, téléchargements.
- Tâche automatique refaite (096e2dec) : ne redit pas le refus, signale un nouveau message d'Apple ou l'accord.
- Reste : vidéo et droits musicaux (Mathieu), envoi de la réponse avec son accord, Notes, nouvelle soumission si demandée.

## 2026-12-18 13 h 15 · Claude Code
- Fait : version 1.0 (build 5) envoyée en examen App Store, à la demande de Mathieu (« Oui, envoie »). Il avait créé
  le brouillon (« Ajouter pour vérification ») à 13 h 04. État : « En attente de vérification ». Sortie manuelle.
- Bêta publique : build 5 toujours « En attente de vérification » côté TestFlight. Tâche automatique de la session
  (toutes les heures, 8 h à 20 h) : lien public puis post Facebook dès l'accord, avec notification à Mathieu.
- La session App Store Connect de Brave a expiré dans la nuit du 17 au 18 ; Mathieu s'est reconnecté le 18 au matin.

## 2026-12-17 22 h 45 · Claude Code
- Fait : le titulaire du compte Apple ajouté au groupe interne « Équipe REM » (à la demande de Mathieu), état « Invité ».
  Les testeurs internes reçoivent les builds sans vérification d'Apple. Build 5 installé sur l'iPhone de Mathieu.

## 2026-12-17 22 h 30 · Claude Code
- Fait : trois captures pour le post de la bêta, à la demande de Mathieu (`AppStore/facebook-beta/`) : Écouter en
  crépuscule, Émissions en sombre, vocal en clair. Le thème se force par localStorage `rem-theme` (light, dark,
  crepuscule). Phrase ajoutée au post : « Au choix, un thème clair, sombre ou crépuscule. » Tâche automatique
  refaite avec les trois photos (même horaire). Écarté : l'écran Actualité du jour (image d'article barrée de rouge).

## 2026-12-17 22 h 15 · Claude Code
- Décision de Mathieu : publier le post de la bêta dès que le lien public marche (plus lundi 21/12).
- Vérification automatique : tâche de cette session Claude Code, toutes les heures de 7 h à 20 h (minute 17).
  Elle lit l'état du build 5 ; si Apple valide, elle crée le lien public, le met dans le post et publie ou programme
  le post (12 h 30 ou 18 h 30). La tâche disparaît si la session Claude Code est fermée.

## 2026-12-17 22 h 00 · Claude Code
- Fait : bêta publique envoyée à Apple. Fiche de test complète (contact repris de l'examen App Store avec l'accord
  de Mathieu, contact@remradio.fr pour les commentaires, remarques en anglais). Connexion requise décochée.
  « Éléments à tester » du build 5 réécrit pour les auditeurs. Build 5 « En attente de vérification » (groupes
  Équipe REM et Auditeurs). Post Facebook validé par Mathieu : `AppStore/post-facebook-beta.md`, lundi 21/12 à 12 h 30.
- Reste à faire : essais de Mathieu sur iPhone ; quand Apple valide la bêta, créer le lien public du groupe Auditeurs,
  le mettre dans le post et programmer le post sur la Page REM (compétence post-facebook-rem). Puis examen App Store.

## 2026-12-17 21 h 30 · Claude Code
- Fait : bêta publique en préparation. Groupe externe TestFlight « Auditeurs » créé (sans build ni testeur).
  Informations sur les tests : description bêta, URL marketing et URL de confidentialité enregistrées.
  Remarques pour Apple tapées mais pas enregistrées (Apple exige d'abord la personne à contacter).
- Âge confirmé par Mathieu : 4+, aucune réponse à changer (ni alcool, ni concours, ni publicité).
- Adresse des commentaires de la bêta : contact@remradio.fr (donnée par Mathieu, enregistrée et vérifiée).
- Reste à faire : personne à contacter pour Apple (attente de Mathieu), puis remarques pour Apple à retaper ; ajouter le build 5 au groupe
  (envoi à la vérification bêta d'Apple) ; activer le lien public après les essais de Mathieu ; post Facebook rédigé,
  à publier seulement après accord, avec le lien public. Date choisie par Mathieu : lundi 21 décembre (12 h 30 proposé).
  Texte et image encore à valider par un « oui » ; lien public à mettre en place avant (vérification bêta d'Apple).

## 2026-12-17 21 h 00 · Claude Code
- Fait : build 5 rattaché à la version 1.0 et enregistré. Fiche vérifiée : champs remplis, 5 captures, iPhone seul,
  174 pays (Chine exclue, donc ses deux exigences de conformité ne s'appliquent pas), chiffrement déclaré dans Info.plist.
  Classification relue sans rien changer : 4+, toutes les réponses à « aucun » (alcool, vulgarité, concours, publicité compris).
- Reste à faire : essais de Mathieu sur iPhone ; ses réponses sur l'âge ; puis « Ajouter pour vérification » et l'envoi.

## 2026-12-17 20 h 15 · Claude Code
- Fait : Firebase branché (projet rem-appli sur le compte Google de REM, APNs, plist en secret, compte de service sur le site,
  exception de sécurité limitée au projet). Build 5 avec alertes envoyé sur TestFlight, dans le groupe « Équipe REM ».
- Reste à faire : essais de Mathieu sur iPhone (alertes comprises) ; classification par âge à confirmer ;
  puis choisir le build dans la version 1.0 et envoyer en examen. Mathieu peut retirer son rôle « Administration des
  règles de l'organisation » sur remradio.fr.

## 2026-12-17 18 h 30 · Claude Code
- Fait : clé d'API d'équipe créée et quatre secrets Apple saisis dans GitHub par Mathieu. Premier envoi TestFlight réussi
  (version 1.0.0, build 4, run 50106841209, 2e tentative faute de Mac libre). Groupe interne TestFlight « Équipe REM »
  (Mathieu seul), build 4 ajouté, invitation envoyée, points à tester remplis. Version 1.0 en publication manuelle.
- Avertissement Apple ITMS-90725 : SDK iOS 26.5 ; SDK iOS 27 exigé à partir d'avril 2027 (noté dans CLAUDE.md).
- Reste à faire : essais de Mathieu sur iPhone ; Firebase sur le compte Google de REM (obligatoire avant l'examen) ;
  confirmer la classification par âge ; choisir le build dans la version 1.0 et envoyer en examen.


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
