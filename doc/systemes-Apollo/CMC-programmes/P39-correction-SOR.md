# P39, CSM Stable Orbit Midcourse (SOM) Targeting

P39 calcule le ΔV et les conditions initiales pour que le CSM exécute la prochaine correction de mi-parcours possible de la phase de transfert d'un rendez-vous sur orbite stable. Il fournit aussi à l'équipage les informations pour entrer dans la phase finale de rendez-vous au bon moment et achever la poussée voulue.

Ce programme figure dans le manuel AC Electronics (COLOSSUS 2A). Il n'est pas dans le guide E-2448 rév. 4 (COLOSSUS 3), donc il n'est peut-être pas disponible dans NASSP : à tester.

## Conditions

- L'heure d'interception T(INT) a été définie par l'exécution préalable de **P38** et se trouve déjà dans la mémoire du CMC.
- L'ISS n'a pas besoin d'être en marche.
- Si P20 tourne en même temps, l'équipage peut s'arrêter sur n'importe quel affichage clignotant et activer R21 ou R23 pour prendre des marques optiques, ou laisser s'accumuler des marques de distance VHF.
- Programme sélectionné par l'équipage au DSKY.

## Affichages

| Affichage | Contenu |
|---|---|
| V06 N81 | Composantes de ΔV (repère de vertical locale) pour la SOM, ft/s |
| V16 N45 | Marques (VHF ou optique), temps avant l'allumage de la SOM, angle de cardan moyen |
| V06 N52 | Angle central du véhicule actif (°) |

Une fois les paramètres spécifiés, le CMC calcule et mémorise l'angle central de transfert du véhicule actif. L'équipage le vérifie avec V06 N52 : il ne doit pas être entre 170° et 190°. Sinon, il réexamine les paramètres d'entrée en fonction du ΔV et du temps de manœuvre.

Le programme remet à zéro l'indicateur de ΔV externe : le programme de poussée utilisera donc le guidage de Lambert.

## Programmes liés

**P38** (ciblage de la SOR), **P20**, **P40 / P41**, **R21 / R23**.

*Remarques :*
- Source unique : AC Electronics (COLOSSUS 2A). La séquence de touches n'est pas détaillée dans cette source, donc la fiche donne les affichages seulement.
- Redémarrage et alarmes propres à P39 : non précisés.
