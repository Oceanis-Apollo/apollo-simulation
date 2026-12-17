# N40, N42 à N45, N49, N50, N52 à N64, N66 à N69, N72 à N86, N90, N97 à N99, Nouns : poussées, orbite, rendez-vous et rentrée

Noms qui affichent des vitesses, des ΔV, des paramètres d'orbite, des données de rendez-vous et de rentrée. Un nom se tape avec un verbe : **VERB nn NOUN nn ENTR** (voir **V-reguliers**). Les formats viennent du manuel AC Electronics (COLOSSUS 2A), les usages du guide E-2448 et des fiches de programmes.

## Poussées : N40, N80 à N86

| Nom | Contenu | Où |
|---|---|---|
| **N40** | R1 temps depuis l'allumage ou la coupure (TFI, TFC), R2 vitesse à gagner (VG), R3 ΔV accumulé (ft/s) | P40, P41, R40 |
| **N80** | Temps depuis l'allumage/coupure, vitesse à gagner, ΔV accumulé (AC) | AC seulement |
| **N81** | ΔV en repère de verticale locale (LV) : X, Y, Z (ft/s) | P30, P31 à P39, P72 à P77 |
| **N82** | ΔV en repère LV (X, Y, Z) | P32 (ΔV de la CDH), P72 |
| **N83** | ΔV en axes du corps (X, Y, Z), acquis | P47 (V16 N83 : ΔV acquis, rafraîchi toutes les 2 s) |
| **N84** | ΔV en repère LV de l'autre véhicule | P76 (ΔV impulsionnel de la manœuvre du LM) |
| **N85** | VG en axes du corps (X, Y, Z) | P40, P41 : vitesse à gagner ; V16 N85 après la coupure |
| **N86** | ΔV en repère LV (X, Y, Z, format XXXXX.) | AC seulement |

- **N40 :** R1 est négatif avant l'allumage, se rafraîchit chaque seconde ; R2 diminue pendant la poussée ; R3 est le ΔV accumulé. Voir **P40**, **P41**.
- **N81 :** composantes X, Y, Z du ΔV en verticale locale. Dans P30, V06 N81 clignotant : PRO si les valeurs sont correctes, sinon V25 E et les bonnes composantes (voir la remarque sur P30 dans sa fiche). Dans les programmes de rendez-vous, V06 N81 est le ΔV de la manœuvre ciblée.
- **N85 :** pendant l'attente, V06 N85 répété chaque seconde : composantes de la vitesse à gagner en axes de contrôle. Après la coupure, V16 N85 clignotant : annuler le reste avec RHC et THC jusqu'à la valeur du carnet, puis PRO (P40, P41).
- **N83 :** en P47, ΔV acquis sur les trois axes ; zéros au début ; V32 E recycle en remettant les registres à zéro.
- **N82, N84 :** N82 donne le ΔV de la CDH (repère LV, en supposant le CSM actif à la CSI) ; N84 le ΔV impulsionnel du LM (zéros si le CSM a fait la manœuvre).

## Orbite : N42, N43, N44, N50, N73

| Nom | Contenu | Où |
|---|---|---|
| **N42** | Apogée, périgée (n. mi.), ΔV requis (ft/s) | P30, P31 (résultat de la manœuvre) |
| **N43** | Latitude, longitude (°, + nord, + est), altitude (n. mi.) | P21, P22, P29 |
| **N44** | Apogée, périgée (n. mi.), temps de chute libre (TFF) | R30 (V82) |
| **N50** | Erreur d'amerrissage (n. mi.), périgée, TFF | R30 en P00, P11 |
| **N73** | Altitude (n. mi.), vitesse inertielle (ft/s), angle de trajectoire (°) | P21, P23, P37 |

Détail : fiches **P21**, **P30**, **R30**. L'altitude de N43 est mesurée à partir du rayon du pas de tir (Terre) ou du dernier site d'atterrissage (Lune). N73 sert surtout en navigation cislunaire (après P23) et près de la Lune pour déterminer l'angle de rentrée utilisé par P37.

## Rendez-vous : N45, N49, N52 à N59, N72, N75, N90

| Nom | Contenu | Où |
|---|---|---|
| **N45** | R1 marques (VHF/optique), R2 temps avant l'allumage suivant, R3 angle de cardan moyen | V16 N45 clignotant des programmes de ciblage |
| **N49** | R1 ΔR (n. mi.), R2 ΔV (ft/s), R3 code VHF ou optique | R22 : mise à jour excessive |
| **N52** | Angle central du véhicule actif (°) | P35, P38 |
| **N53** | Distance, vitesse de rapprochement, phi | R34 (V85) |
| **N54** | Distance, vitesse de rapprochement, thêta | R31 (V83), P79 |
| **N55** | N (nombre de passages aux apsides), E (élévation, °), angle central du véhicule passif (°) | P32, P34, P17 |
| **N56** | Angle de rentrée (°), ΔV (ft/s) | P37 |
| **N57** | ΔR (AC) : décalage du point d'orbite stable (n. mi.) | P38 |
| **N58** | Altitude du périgée après TPI, ΔV TPI, ΔV TPF | P34, P38, P17 |
| **N59** | ΔV en ligne de visée : LOS 1, 2, 3 (ft/s) | P34, P35 (V06 N59 E sur V16 N45) |
| **N72** | ΔΘ du TPI (°), Δ altitude du TPI (n. mi.), option de recherche | P17 (COLOSSUS 2A) |
| **N75** | Δ altitude de la CDH, Δ temps (CDH-CSI ou TPI-CDH), Δ temps (TPI-CDH ou TPI-TPI nominal) | P32, P33, P72, P73 |
| **N90** | Paramètres hors plan : Y, Ẏ, ψ | R36 (AC, Exploite DSKY) |

- **N45 :** les marques (R1) et le temps avant l'allumage (R2) s'affichent pendant les cycles de calcul ; **R3 = −00001** pendant l'attente de P34. **V32 E** lance un cycle préliminaire, **PRO** le calcul final. On peut prendre des marques optiques pendant tout affichage clignotant d'un programme compatible (en général V16 N45) ; les marques VHF s'accumulent pendant tout le programme. Voir P20, P32 à P35.
- **N49 :** affichage prioritaire de R22. R3 : 1 = optique, 2 = distance VHF. Après 2 s, **PRO** incorpore la donnée ; **V32 E** la rejette. Voir **R22**.
- **N55 :** R1 = N : numéro du passage à l'apside après CSI où la CDH a lieu (00001 par défaut, pour N supérieur à 1 voir le guide), R2 = E : angle d'élévation de la ligne de visée CSM/LM (208,30° par défaut, référencé à la direction de vol). Voir **P32**.
- **N59 :** consulter le ΔV en repère de ligne de visée : V06 N59 E sur V16 N45 à la fin d'un cycle. X(LOS) = ligne de visée actif-passif ; Y(LOS) perpendiculaire à X(LOS) dans le plan de X(LOS) et Y(LV) ; Z(LOS) complète le trièdre direct. Voir **P34**, **P35**.
- **N58 :** R1 altitude du périgée après TPI, R2 ΔV de TPI (impulsion initiale), R3 ΔV de TPF (impulsion finale). Voir **P34**.
- **N72, N57 :** formats AC Electronics (COLOSSUS 2A). N72 R3 : 00001 = interception à angle central < 180°, 00002 = angle central > 180° (voir P17, P38).
- **N75 :** R1 différence d'altitude à la CDH, R2 intervalle CDH/TPI, R3 écart entre l'heure du TPI calculée et celle saisie. Les minutes de R2 et R3 sont modulo 60 : un écart de moins de 10 minutes peut cacher une ou deux heures. Voir **P33**. En MINKEY, N75 et N82 ne s'affichent pas (ils restent accessibles en tapant le nom puis E sur V16 N45).
- **N90 :** voir la fiche **R36** (N96 ou N90 ?).

## Suivi de rendez-vous : N78, N79

AC Electronics liste N76 à N79 comme « spare ». Le guide (COLOSSUS 3) emploie pourtant **N78** et **N79** :
- **N78 :** vecteur de pointage (gamma, rho et, en P20, omicron en R3) : angles de l'attitude de suivi (P20) ou de l'attitude voulue (R63). Voir **P20**, **R63**.
- **N79 :** vitesse de rotation (R1) et zone morte (R2) en P20 ; la valeur minimale de 0,5° est utilisée si R2 contient zéro. Voir **P20**.

Cette différence est un indice de plus que les deux versions ne s'affichent pas à l'identique.

## Rentrée : N56, N60 à N64, N66 à N69

| Nom | Contenu | Où |
|---|---|---|
| **N56** | Angle de rentrée (°), ΔV (ft/s) | P37 |
| **N60** | R1 accélération maximale prévue (GMAX, g), R2 vitesse prévue (VPRED, ft/s), R3 angle de trajectoire à 400 000 ft (γ EI, °) | P37, P61 |
| **N61** | R1 latitude d'impact, R2 longitude d'impact, R3 code d'attitude en roulis (+00001 tête en haut, −00001 tête en bas) | P37, P61 |
| **N62** | R1 vitesse inertielle (ft/s), R2 taux d'altitude (ft/s), R3 altitude au-dessus du rayon du pas de tir (n. mi.) | P11, P15, P47, P61 |
| **N63** | R1 distance de l'altitude EMS à l'impact (n. mi.), R2 vitesse inertielle prévue (ft/s), R3 temps depuis l'altitude EMS | P61 |
| **N64** | R1 accélération de traînée (g), R2 vitesse inertielle (ft/s), R3 distance à l'impact (n. mi., + dépassement) | rentrée |
| **N66** | R1 angle de roulis commandé (°), R2 écart latéral (n. mi., + sud), R3 écart de distance (n. mi., + dépassement) | rentrée |
| **N67** | R1 distance à la cible (n. mi.), R2 latitude actuelle, R3 longitude actuelle | rentrée |
| **N68** | R1 angle de roulis commandé (°), R2 vitesse inertielle (ft/s), R3 taux d'altitude (ft/s) | rentrée |
| **N69** | R1 angle de roulis commandé (°), R2 niveau de traînée (g), R3 vitesse de sortie (ft/s) | rentrée |

- **N60 :** le ΔV scalaire peut aussi se lire avec V06 N56 E (R2) ou V06 N40 E (R2).
- **N62 :** l'altitude est invalide en orbite lunaire. En P11, V16 N62 E : vitesse, vitesse d'altitude, altitude.
- **N63 :** à noter pour initialiser l'EMS.
- **N64, N67 :** le livret NASSP affiche N64 avec R3 en distance ×10 ; N67 est affiché sous 1 000 ft/s.
- Détail des programmes de rentrée : fiche **P61-P67-rentree**.

## Test système et matrice W : N97, N98, N99

- **N97, N98 :** entrées et résultats du test système (AC Electronics : trois registres XXXXX.). Je n'ai pas de procédure.
- **N99 :** erreurs RSS de la matrice W : R1 position (ft), R2 vitesse (ft/s), R3 code d'option (00000 aucune initialisation, 00001 rendez-vous, 00002 orbite, 00003 cislunaire). Affiché par V67 : voir **V-marques-et-suivi**.

## Alarmes

Pas d'alarme propre aux noms. Les alarmes des programmes sont dans leurs fiches.

## Programmes et routines liés

**P11, P15, P17, P20, P21, P22, P29 à P41, P47, P61 à P67, P72 à P77, P79**, **R22, R30, R31, R34, R36, R40**, **V16, V25, V32, V67, V82, V83, V85, V90**.

*Remarques :*
- **Formats et unités :** les formats viennent d'AC Electronics. L'Exploite DSKY donne souvent les distances « n. mi. ×100 » et les vitesses « ft/s ×10 » (voir R31).
- **N78, N79 :** « spare » dans AC Electronics, utilisés dans le guide.
- **N74, N80, N86, N97, N98 :** peu ou pas documentés au-delà du format d'AC Electronics (N74 : angle de roulis commandé, vitesse inertielle, traînée).
- **N57, N72 :** AC Electronics seulement (programmes P17, P38 de COLOSSUS 2A).
