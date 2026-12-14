# P38, CSM Stable Orbit Rendezvous (SOR) Targeting

P38 calcule le ΔV et les conditions initiales dont le CMC a besoin pour que le CSM exécute les deux phases de la manœuvre de rendez-vous sur orbite stable (SOR). Le point d'orbite stable est la position finale du véhicule actif par rapport au véhicule passif, à la fin de la seconde phase.

Ce programme figure dans le manuel AC Electronics (COLOSSUS 2A). Il n'est pas dans le guide E-2448 rév. 4 (COLOSSUS 3), donc il n'est peut-être pas disponible dans la version simulée par NASSP : à tester.

## Entrées

| Phase | Données demandées |
|---|---|
| Phase 1 | Heure d'allumage (TIG) ; angle central de transfert (CENTANG) entre le TIG et l'instant d'interception ; décalage du point d'orbite stable, exprimé comme une distance le long de l'orbite du véhicule passif |
| Phase 2 | Nouvelle spécification du TIG, qui doit être décalé en fonction de TPF et des corrections de mi-parcours faites avec P39 ; respécification facultative de l'angle central |

Les données sont proposées à l'équipage et approuvées par lui (ou par le sol) avant le calcul.

## Affichages (ordre du manuel)

| Affichage | Contenu |
|---|---|
| V06 N33 | Heure d'allumage de la SOI (SOR), heures, minutes, secondes |
| V06 N55 | R3 : angle central du véhicule passif (°) |
| V04 N06 | Choix de la phase : R1 code d'option 00005, R2 option : 1 = première passe, 2 = seconde passe |
| V06 N57 | Décalage du point d'orbite stable (n. mi.) |
| V06 N34 | Heure d'arrivée sur l'orbite stable |
| V16 N45 | Marques (VHF ou optique), temps avant l'allumage de la SOI, angle de cardan moyen |
| V06 N58 | Altitude du péricentre (SOR), ΔV (SOR), ΔV (SOR final), en n. mi. et ft/s |
| V06 N81 | Composantes de ΔV (repère de vertical locale) pour la SOR, ft/s |
| V06 N52 | Angle central du véhicule actif (°) |

Si P20 tourne en même temps, l'équipage peut s'arrêter sur n'importe quel affichage clignotant et activer R21 ou R23 pour prendre des marques optiques, ou laisser s'accumuler des marques de distance VHF.

## Contrôles et sortie

- Une fois les paramètres entièrement spécifiés, le CMC calcule et mémorise l'angle central de transfert du véhicule actif. Il s'affiche avec V06 N52.
- **À vérifier :** cet angle ne doit pas être entre 170° et 190°. Dans cette zone, l'équipage doit réexaminer les paramètres d'entrée en fonction du ΔV et de l'heure de manœuvre attendue.
- L'ISS n'a pas besoin d'être en marche pour terminer le programme.
- Le programme remet à zéro l'indicateur de ΔV externe : le programme de poussée (P40 ou P41) utilisera donc le guidage de Lambert.
- Les paramètres cibles des phases 1 et 2 sont mémorisés pour le programme de poussée choisi.
- La seconde phase correspond à l'option 2 (seconde passe) de V04 N06.

## Programmes liés

**P20** (navigation de rendez-vous, marques), **P39** (corrections de mi-parcours de la SOR), **P40 / P41** (poussée), **R21 / R23** (marques de visée).

*Remarques :*
- Source unique : AC Electronics (COLOSSUS 2A). La séquence exacte des PRO et des valeurs à charger n'est pas détaillée, donc je donne l'ordre des affichages, pas une procédure complète.
- Alarmes : aucune alarme propre à P38 n'a été relevée dans les sources lues. Le code 00005 est le code d'option de N06 (choix de la phase), pas une alarme.
- Redémarrage : non précisé.
