# R57, Optics Calibration Routine

R57 sert à **étalonner les optiques** : elle mesure le biais du tourillon (trunnion) du sextant en visant un corps céleste connu, et mémorise ce biais pour les mesures de navigation qui suivent. Elle est appelée par **P23** (navigation cislunaire). Elle n'a pas de commande DSKY propre.

Il existe une R57 dans le LM (routine MARKRUPT) : c'est une autre routine.

## Contexte

Pour de bons résultats, la mesure de navigation doit être précise à 10 secondes d'arc. Les gradients thermiques peuvent créer des biais de tourillon de 10 à 30 secondes d'arc.

## Séquence (CMC avec IMU en marche et alignée)

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V50 N25** clignotant, R1 = **00015** (« acquisition d'un corps céleste ») | **PRO** : le CMC manœuvre (R60) pour pointer la ligne de visée (LLOS, terme du guide) vers l'étoile choisie. **ENTR** : pas de manœuvre ; on manœuvre à la main si besoin |
| 2 | **V01 N70** clignotant : code du corps d'étalonnage. 00 = planète, 01 à 45 (octal) = étoile du catalogue, 46 = soleil, 47 = Terre, 50 = Lune | V21 E puis le code ; PRO. (Absent si ENTR a été tapé à l'étape 1) |
| 3 | Code 00 (planète) : **V06 N88** clignotant, composantes X, Y, Z du vecteur position de la planète | V25 E pour charger les composantes tirées des tables, puis PRO |
| 4 | Si une manœuvre a été demandée : **V50 N18** clignotant (R60) | Voir la fiche R60 |
| 5 | **V59** clignotant : « effectuer une marque d'étalonnage » | OPT ZERO sur OFF, OPT SPEED sur LO, OPT MODE sur MAN, OPT TEL TRUN sur SLAVE to SXT, OPTICS COUPLING sur DIR ; centrer l'objet d'étalonnage dans le SXT avec la manette de poussée minimale (MIC) ; superposer SLOS et LLOS (termes du guide) avec la manette des optiques (OHC) ; appuyer sur **MARK** |
| 6 | **V06 N87** clignotant : R2 = biais du tourillon mesuré, en degrés | **PRO** accepte la mesure (le biais est mémorisé). Pour refaire : viser et MARK à nouveau. **V32 E** rejette et revient à l'étape 1 (si l'IMU est alignée) |

Pour **sauter l'étalonnage** (V59) : OPTICS MODE sur CMC (si l'IMU est en marche et alignée) ou sur MAN (si elle ne l'est pas), puis ENTR. Si l'IMU est en marche et alignée, P23 passe à l'étape suivante (identification de la mesure) ; sinon P23 saute directement à ses marques de navigation.

Pour charger une valeur notée par l'équipage : V22 puis N94 (le guide écrit « VERB 22 NOUN 94 ENTR »), charger R2, puis PRO.

Les petits angles négatifs de tourillon sont affichés comme la somme de la valeur négative et de +90° : par exemple −0,1° s'affiche 89,900° dans N87.

## Fréquence de l'étalonnage

- Laisser **30 minutes** après la mise en marche des optiques avant d'étalonner (équilibre thermique du sous-système optique).
- Sauf si les optiques sont coupées ou pointées à moins de 15° du soleil, un nouvel étalonnage ne devrait pas être nécessaire.
- Un nouvel étalonnage est recommandé après chaque période de 30 minutes d'activité de P23.

## Alarmes

Les alarmes de marque sont celles de la liste générale (00110, 00112, 00113, 00114, 00121, 00122, définies pour R53). Les alarmes 00107 et 00115 « pas de marque à rejeter » de la liste d'AC Electronics sont celles du LM.

## Redémarrage

Pas de règle propre à R57 dans le guide.

## Programmes et routines liés

**P23** (appelant), **R60** (manœuvre), **R53** (marque), **V59, V32, V22**, **N87, N88, N70, N94**.

*Remarques :*
- AC Electronics indique de laisser les optiques allumées 15 minutes avant de marquer ; le guide dit 30 minutes avant l'étalonnage. Les deux valeurs ne concordent pas (versions différentes, ou deux conditions distinctes).
- Selon AC Electronics, avant chaque marque P23 demande un étalonnage qui peut être fait ou sauté selon la stabilité de l'historique d'étalonnage.
- La séquence et les affichages ci-dessus viennent du guide pour P23 (étapes 1 à 8) ; je n'ai pas relu les étapes suivantes de P23 car elles relèvent de sa fiche.
