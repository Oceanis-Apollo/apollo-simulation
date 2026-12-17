# V46, V48, V49, V58, V60 à V64, V94, Verbes étendus : DAP et manœuvres d'attitude

Verbes étendus qui règlent le pilote automatique numérique (DAP), lancent des manœuvres d'attitude et choisissent ce que les aiguilles d'erreur de la FDAI affichent. Les règles communes à tous les verbes étendus (verrou, OPR ERR, redémarrage) sont dans la fiche **V-IMU-et-optiques**.

## Résumé

| Verbe | Action | Fiche liée |
|---|---|---|
| **V46** | Établir le contrôle du pilote automatique (activer le DAP choisi) | R03 |
| **V48** | Charger les données du DAP (R03) | R03 |
| **V49** | Manœuvre d'attitude définie par l'équipage (R62) | R62, R60 |
| **V58** | Remettre STIKFLAG à zéro et autoriser une manœuvre automatique (R60) | R60, R61 |
| **V60** | Copier l'attitude actuelle (N20) dans l'attitude de l'astronaute (N17) | |
| **V61** | Aiguilles d'erreur : mode 1, erreur de suivi du DAP | |
| **V62** | Aiguilles d'erreur : mode 2, erreur d'attitude totale (N22 − N20) | |
| **V63** | Aiguilles d'erreur : mode 3, erreur d'attitude de l'astronaute (N17 − N20) | |
| **V64** | Routine de l'antenne en bande S (R05) | R05 |
| **V94** | Recycler P23 (navigation cislunaire) | P23, R52, R53 |

## V48 puis V46 : régler puis activer le DAP

**V48** appelle **R03** : on charge la configuration du véhicule (N46), les masses (N47) et le calage du moteur (N48), puis on active le DAP voulu avec **V46**. V48 allume OPR ERR si un autre verbe étendu est actif ou si le DAP de poussée (TVC) fonctionne. Voir la fiche R03 pour le détail des affichages et des codes.

**V46 E** établit le contrôle du pilote automatique. R03 (V48) doit avoir été fait avant. Le résultat dépend du chiffre A de la configuration (R1 de N46) et de l'état du DAP de poussée (TVC) :

| Situation | Effet de V46 |
|---|---|
| TVC arrêté, configuration 1 (CSM seul), 2 (CSM + LM complet) ou 6 (CSM + LM, étage de montée seul) | Le DAP RCS démarre son initialisation, même s'il tournait déjà. Si l'IMU est en marche et utilisable, il est pleinement opérationnel en 1,7 s |
| TVC arrêté, configuration 0 | Le DAP actuel est arrêté (pas de DAP) |
| TVC arrêté, configuration 3 (SIVB) | Le pilote automatique de Saturn est activé : les ordres de la manette RHC sont disponibles pour le pilote du S-IVB et pour les tuyères de pilotage, en contrôle manuel de vitesse |
| TVC en marche, configuration autre que CSM + LM | OPR ERR |
| TVC en marche, configuration CSM + LM | Le filtre de stabilité (anti-ballottement) passe de la grande à la petite bande passante |

- Pendant la poussée TVC, V46 n'agit pas sur le DAP RCS (non opérationnel). Pendant la rentrée, il n'a aucun effet : le DAP de rentrée impose la configuration 0.
- Au terme de R03, le CMC passe tout seul d'un DAP RCS à un autre. Passer entre pilote de Saturn, DAP RCS et pas de DAP exige V46.
- Selon l'Exploite DSKY : placer SC CONT sur CMC avant V46, puis V37 E 00 E pour remettre le CMC en attente. Pour couper le DAP : CMC MODE sur FREE, V34 E, V48 E, V21 E avec 0NNNN dans R1 (le chiffre 0 en tête désactive le DAP), V46 E, V34 E.

## V49, manœuvre définie par l'équipage

V49 appelle **R62** puis **R60**. Il ne se lance que depuis **P00** (ou sans programme actif, mode majeur vide) ; sinon, ou si un autre verbe étendu est en cours : OPR ERR.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V49 E** | |
| 2 | V06 N22 clignotant : angles de cardan finaux (OGA, IGA, MGA) | Charger les angles voulus (V25 E, ou V21, V22, V23 E) puis **PRO** |
| 3 | V50 N18 clignotant (R60) | CMC MODE sur AUTO et SC CONT sur CMC, puis **PRO** ; ou **ENTR** pour renoncer à l'automatisme et manœuvrer à la main |
| 4 | Fin de la manœuvre : V50 N18 revient | **ENTR** si l'attitude convient, **PRO** pour recommencer la manœuvre |

Exemples du Tutoriel CSM 2 : `V49 E V25 E +14000 E +16500 E +00000 E` puis PRO. Pour revenir à la même attitude plus tard, V49 E suivi de PRO réutilise les derniers angles chargés. Pour viser un triple zéro, charger +00000 dans les trois registres. Le tutoriel recommande d'orienter d'abord le vaisseau à la main pour s'approcher de l'attitude, puis de laisser le DAP finir, car le DAP tend à osciller autour de la consigne. Il note aussi qu'à tout moment l'astronaute peut reprendre la main avec les minimanches.

## V58, reprendre l'automatisme

V58 remet **STIKFLAG** à zéro et positionne **V50N18FL**, ce qui autorise une manœuvre automatique R60 dans les options 0, 1, 4 et 5 de **P20**.

| Quand l'utiliser | Pourquoi |
|---|---|
| Après avoir terminé une manœuvre avec la manette RHC (qui positionne STIKFLAG) | Pour permettre les manœuvres automatiques suivantes |
| Quand le voyant **UPLINK ACTY** s'allume pendant le suivi de P20 (écart de plus de 10°) | Pour que R61 rappelle R60 : V50 N18 clignote de nouveau |
| Pour changer l'axe de rotation, la vitesse ou la zone morte en P20 | Charger N78 et N79, sortir la RHC de son cran puis la remettre, puis V58 E |
| Après un V50 N18 refusé avec ENTR | Pour redemander la manœuvre |

Selon l'Exploite DSKY : « Pour rétablir V50N18 : V58 E ».

## V60 à V63, mode d'affichage des aiguilles d'erreur

Les aiguilles d'erreur du FDAI montrent un des trois modes. V60 à V63 choisissent ce mode ou préparent la consigne.

| Verbe | Effet | Usage décrit |
|---|---|---|
| **V60** | Copie les trois registres de l'attitude actuelle (N20) dans ceux de l'attitude de l'astronaute (N17) | Pour mémoriser l'orientation actuelle (Exploite DSKY : « recopier l'orientation IMU actuelle ») |
| **V61** | Mode 1 : erreur d'attitude du DAP | Pas d'usage détaillé dans le texte CSM du guide |
| **V62** | Mode 2 : erreur d'attitude totale, N22 (angles CDU voulus) moins N20 (angles actuels) | Pour une manœuvre manuelle à la RHC en annulant les aiguilles ; cas de R60 : V62 E affiche l'erreur d'attitude totale, puis on annule les aiguilles à la RHC |
| **V63** | Mode 3 : erreur d'attitude totale de l'astronaute, N17 moins N20 | Voir ci-dessous |

- N17 se lit ou se charge avec V16 N17, V06 N17, puis V21, V22, V23 ou V25 (Exploite DSKY). On peut ainsi imposer une attitude de référence (V63), ou la recopier de l'attitude actuelle (V60).
- L'Exploite DSKY note que V60, V61, V62 et V63 conditionnent le mode d'affichage des aiguilles d'erreur.
- Dans les procédures NASSP (Exploite DSKY), V62 E s'utilise après V37 E 00 E pour guider une manœuvre à la main : DAP actif, les aiguilles d'erreur doivent s'animer.

## V64, antenne en bande S

V64 appelle **R05**. OPR ERR si un autre verbe étendu est actif. Voir la fiche R05 : le guide ne décrit pas cette routine.

## V94, recycler P23

V94 permet à l'astronaute de recycler le programme **P23** (navigation cislunaire). Il termine R52 et R53 avant l'acceptation d'une marque et ramène à la sélection de la cible ; si on tape V94 après une marque mais avant son acceptation, la marque est perdue.

- Il n'est valide que pendant P23, et selon le guide seulement quand R52 tourne ; sinon, le voyant OPR ERR s'allume.
- AC Electronics le nomme « Perform Cislunar Attitude maneuver » ; son indicateur interne V94FLAG autorise V94 pendant P23. La carte COLOSSUS dit « valide un cycle de poursuite cislunaire ».

## Alarmes

| Code | Signification | Verbe |
|---|---|---|
| OPR ERR seul | Verrou actif, ou conditions de départ non remplies (voir les tableaux) | V46, V48, V49, V64, V94 |
| 00401 | Les angles voulus donnent un blocage de cardan (R60) | V49 |

## Programmes et routines liés

**R03** (V48), **R60, R61, R62** (V49, V58), **R05** (V64), **P20** (V58, option 0, 1, 4, 5), **P23** (V94), **P40, P41**, **V43**, **V16 N17, N20, N22**.

*Remarques :*
- **Version :** AC Electronics (COLOSSUS 2A) dit que V62 et V63 affichent l'erreur par rapport à N22 ; le guide (COLOSSUS 3) donne V62 = N22 − N20 et V63 = N17 − N20. La liste d'AC est probablement un raccourci, mais je n'ai pas tranché.
- **V61 :** la description du guide est brève ; les tableaux détaillés (Table 4.2.1-III) sont illisibles dans mon extraction.
- **N46, N47 et N48 :** voir la fiche R03 pour le détail des codes et des unités.
