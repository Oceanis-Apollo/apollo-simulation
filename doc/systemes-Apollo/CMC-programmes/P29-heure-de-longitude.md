# P29, Time of Longitude

**Version :** P29 n'apparaît pas dans la liste des programmes de COLOSSUS 2A (manuel AC Electronics). Il figure dans le guide E-2448 (COLOSSUS 3).

P29 calcule et affiche l'heure (GET) à laquelle le CSM ou le LM passera sur une longitude choisie par l'équipage. Le calcul suppose le véhicule en chute libre depuis l'heure de base choisie jusqu'au passage. P29 s'emploie en orbite terrestre ou lunaire ; surtout en orbite lunaire, car le CSM ne reste pas assez longtemps en orbite terrestre.

Il affiche aussi la latitude et l'altitude du véhicule au point de passage. L'heure affichée est celle du **premier** passage sur la longitude après l'heure de base.

## Quand l'utiliser

- Les informations de P29 sont normalement uplinkées depuis le sol : le programme est surtout utile en cas de perte de communication.
- Pour viser des amers prévus ou non (suivi, photographie), ou obtenir la trace au sol du site d'atterrissage. Par exemple après l'injection en orbite lunaire, pour connaître l'heure exacte de passage du CSM sur le site d'atterrissage lors du premier passage.
- Avant P24, pour donner l'heure de plus grande proximité (TCA) de l'orbite.
- P29 peut tourner avec les options 0, 1, 2, 4 et 5 de P20 en arrière-plan, pour du suivi seulement (pas de navigation).

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 29 E. V04 N06 clignotant : R1 00002 (choix du véhicule), R2 00001 (CSM, supposé) | PRO pour le CSM. V22 E et 00002 pour le LM, puis PRO |
| 2 | V06 N34 clignotant : heure de base (GET). Tous zéros = heure actuelle | PRO pour l'heure actuelle. Sinon V25 E, charger l'heure voulue, PRO. Le CMC intègre le vecteur d'état en avant ou en arrière jusqu'à l'heure de base |
| 3 | V06 N43 clignotant : longitude voulue en R2 (+ Est, − Ouest, pour la Terre comme pour la Lune) | V22 E, charger la longitude, PRO |
| 4 | V06 N34 clignotant : heure calculée du premier passage sur la longitude | PRO pour continuer. V32 E : respécifier la longitude avec la même heure de base (retour à l'étape 3) |
| 5 | V06 N43 clignotant : R1 latitude (+ Nord), R2 longitude (+ Est), R3 altitude (n. mi.) au passage | PRO termine P29. V32 E : tout respécifier (retour à V04 N06) |
| 6 | V37 clignotant | xx E pour le programme suivant |

Le choix de l'heure de base est crucial : la prendre pour permettre l'enchaînement optimal des tâches.

## Alarmes et redémarrage

Le texte extrait ne donne ni alarme ni règle de redémarrage propres à P29.

## Programmes et routines liés

- **P21** (trace au sol à une heure donnée), **P24** (TCA), **P22**, **P20**.

*Remarques :*
- L'unité de l'altitude de N43 est en n. mi. dans le guide ; le tutoriel (Orbiter) l'affiche en km. Voir la fiche P21.
