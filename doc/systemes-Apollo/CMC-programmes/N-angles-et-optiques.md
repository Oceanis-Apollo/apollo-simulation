# N05, N17 à N22, N41, N48, N51, N70, N71, N87 à N89, N91 à N96, Nouns : angles, attitudes et optiques

Noms qui affichent ou demandent des angles (cardans, optiques, attitudes) et les données d'identification des marques optiques. Un nom se tape avec un verbe : **VERB nn NOUN nn ENTR** (voir **V-reguliers**).

## Résumé

| Nom | Contenu | Format | Où |
|---|---|---|---|
| **N05** | Écart angulaire | XXX.XX ° | R54 |
| **N17** | Attitude totale de l'astronaute | 3 × XXX.XX ° | V60 à V63, R62 |
| **N18** | Angles de la boule FDAI pour la manœuvre automatique voulue | 3 × XXX.XX ° | R60, V50 N18 |
| **N19** | Manœuvre de contournement du calage d'attitude | 3 × XXX.XX ° | AC seulement |
| **N20** | Angles CDU actuels (IMU) | 3 × XXX.XX ° | V16 N20, V40, V41 |
| **N21** | Impulsions des accéléromètres (PIPA) | 3 × XXXXX. | AC seulement |
| **N22** | Angles CDU voulus | 3 × XXX.XX ° | V41 N22, V62, V63, R50, R60 |
| **N41** | Cible : azimut et élévation | XXX.XX °, XX.XXX ° | P03 |
| **N48** | Calage du moteur : tangage et lacet | XXX.XX ° | R03 |
| **N51** | Angles de l'antenne en bande S | alpha, bêta | R05 |
| **N70** | Code d'étoile, d'amer, d'horizon (avant la marque) | octal | P22, P23, R57 |
| **N71** | Idem (après la marque) | octal | R53, P22, P23 |
| **N87** | Données de marque : arbre et tourillon | XXX.XX °, XX.XXX ° | R57 |
| **N88** | Demi-vecteur unitaire du corps céleste | X, Y, Z .XXXXX | R57, P23 |
| **N89** | Amer : latitude, longitude/2, altitude | XX.XXX °, XX.XXX °, XXX.XX n. mi. | P22, P23 |
| **N91** | Angles des optiques | arbre XXX.XX °, tourillon XX.XXX ° | V41 N91 |
| **N92** | Nouveaux angles des optiques | idem | R52, V41 N91 |
| **N93** | Angles de torquage des gyros | 3 × XX.XXX ° | R55 |
| **N94** | Données de marque COAS : arbre et tourillon | XXX.XX °, XX.XXX ° | R23, R56, P53, P54 |
| **N95** | Voir remarque : attitude préférée (AC) ou ΔV de P15 (guide) | | P15 |
| **N96** | Angles de cardan de l'axe +X (AC) ou écart hors plan (guide) | | R36 |

## Angles de l'IMU et des attitudes : N17 à N22

- **N20** : angles CDU actuels de l'IMU. **V16 N20 E** les surveille en continu. C'est l'affichage de référence de l'attitude vue par l'IMU. Utilisé avec V40 (remise à zéro) et V41 (alignement grossier).
- **N22** : angles CDU voulus. Chargés avec **V21 N22 E** pour V41 N20 (alignement grossier), V43 (aiguilles d'erreur), V62 et V63 (erreurs d'attitude), R50 et R60 (manœuvre). Voir les fiches R50, R60, V-IMU-et-optiques, V-DAP-et-manoeuvres.
- **N17** : attitude totale de l'astronaute. V60 y copie N20. V63 affiche l'écart N17 − N20 sur les aiguilles. Voir V-DAP-et-manoeuvres.
- **N18** : angles voulus pour la manœuvre automatique (boule FDAI). Affichés par R60 avec V50 N18 clignotant ; PRO lance la manœuvre. Voir R60, R62, R63.
- **N19** et **N21** : AC Electronics seulement (« bypass attitude trim maneuver » et « PIPAs »). Je n'ai pas d'usage dans le guide.

## N05, N41, N48, N51

- **N05** : écart d'angle en recalage de l'IMU, en degrés (R54 : angle réel − angle mesuré). La carte écrit « degrés ×100 ».
- **N41** : azimut et élévation d'une cible, avec le numéro de cible en R3, en P03 (vérification optique). V06 N41 clignotant ; V24 E pour corriger ; PRO. Voir **P03**.
- **N48** : calage du moteur SPS en tangage (R1) et en lacet (R2), chargé par R03. Le guide donne les degrés, l'Exploite DSKY les degrés multipliés par 100 : à vérifier à l'affichage. Voir **R03**.
- **N51** : angles de l'antenne en bande S : R1 tangage (alpha), R2 lacet (bêta). Voir **R05**.

## N70 et N71, identification d'une mesure

Trois registres octaux : étoile, amer, horizon (AC Electronics). Dans le guide :
- **N70** s'affiche avant la marque ; **N71** après la marque (mêmes registres). Dans R53, N71 apparaît en V01 N71 clignotant avec le code du corps en R1 ; dans R57, V01 N70 donne le code du corps d'étalonnage (00 planète, 01 à 45 octal étoile, 46 soleil, 47 Terre, 50 Lune).
- **Contenu en P22 et P23 (V05 N70) :**
  - **R1 = 000DE** : DE = code d'étoile (00 = planète quelconque, 01 à 45 = étoile de la liste) ;
  - **R2 = ABCDE** : amer ; C = 1 amer terrestre, C = 2 amer lunaire (en P22, A = 1 amer connu, 2 inconnu, B = indice de décalage, DE = numéro d'amer) ;
  - **R3 = 00CD0** : horizon ; C = 1 horizon terrestre, 2 lunaire ; D = 1 horizon proche, 2 lointain.
- Un seul de R2 et R3 doit être non nul (R2 nul pour une mesure sur horizon, R3 nul pour une mesure sur amer).
- Si R1 est hors de 00 à 45 ou si R2 et R3 sont mal configurés, OPR ERR.
- Chargement : V21 E (R1), V25 E (trois registres), puis PRO. Détails : **P22**, **P23**, **R53**, **R57**.

## N87, N88, N89

- **N87** : angles d'arbre (R1) et de tourillon (R2) d'une marque au sextant. Affiché par R57 (V06 N87) après la marque d'étalonnage. Voir **R57**.
- **N88** : demi-vecteur unitaire du corps céleste (X, Y, Z, format .XXXXX). Pour une planète (code 00), V06 N88 clignotant demande ses composantes ; PRO ou V25 E pour corriger. Voir P23, R53, R57.
- **N89** : amer : latitude (XX.XXX °, + nord), longitude/2 (XX.XXX °, + est), altitude (XXX.XX n. mi.). Chargé en P23 si R2 de N70 est non nul. Attention : la longitude se donne divisée par deux.

## N91, N92, N93, N94

| Nom | Contenu | Où |
|---|---|---|
| **N91** | Angles des optiques : arbre, tourillon | Affiché par V41 N91 pendant la mise en position des optiques |
| **N92** | Nouveaux angles des optiques voulus : arbre R1, tourillon R2 | **V21 N92** (V41 N91, R52) ; R52 affiche V06 N92 non clignotant |
| **N93** | Angles de torquage des gyros (X, Y, Z) en degrés | V06 N93 de R55, avant le torquage ; PRO torque, V32 E saute |
| **N94** | Angles d'arbre et de tourillon équivalents d'une marque COAS | V06 N94 : R23, R56, P53, P54. Valeurs initiales d'environ 0° et 57° ; V24 E pour les modifier |

Limites des angles d'optiques : voir R52 (49,775 ° à 90 °). Détails des séquences : **R52**, **R55**, **R56**, **R23**.

## N95 et N96, deux versions

| Nom | AC Electronics (COLOSSUS 2A) | Guide E-2448 (COLOSSUS 3) |
|---|---|---|
| **N95** | Angles de cardan de l'attitude préférée (R, P, Y) | En P15 : R1 temps depuis l'allumage (TFT), R2 vitesse à gagner (Vg), R3 vitesse actuelle (VI) |
| **N96** | Angles de cardan de l'axe +X (R, P, Y) | R36 : écart hors plan (Y(CM), Ẏ(CM), Ẏ(LM)) |

Les deux versions ne sont pas compatibles : je ne sais pas laquelle NASSP affiche. À tester (V06 N95 E, V90 E).

## Alarmes

Aucune alarme n'est propre aux noms. Les alarmes liées aux angles des optiques (00404, 00115 à 00122) sont dans les fiches R52, R53, R56 et V-IMU-et-optiques. Un code d'identification de mesure invalide donne OPR ERR (voir N70/N71).

## Programmes et routines liés

**P03, P15, P22, P23, P51 à P54**, **R03, R05, R23, R50, R52, R53, R55, R56, R57, R60**, **V16, V21, V25, V40, V41, V43, V60 à V63**.

*Remarques :*
- **Numéros :** les numéros de N70 à N99 ont été relus sur les pages du manuel AC Electronics, car le texte extrait les avait perdus.
- **N95 et N96 :** voir le tableau ci-dessus.
- **N19, N21 :** peu documentés.
- **Échelles :** N05 et N48 diffèrent entre le guide (degrés) et l'Exploite DSKY (degrés ×100).
