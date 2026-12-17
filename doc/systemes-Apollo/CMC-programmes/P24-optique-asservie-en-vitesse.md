# P24, Rate-aided Optics Tracking

**Version :** P24 n'apparaît pas dans la liste des programmes de COLOSSUS 2A (manuel AC Electronics). Il figure dans le guide E-2448 (COLOSSUS 3).

P24 aide le pilote du module de commande (CMP) à acquérir automatiquement un amer et à le suivre avec l'assistance du CMC. Elle diffère de P22 sur deux points : P22 n'apporte aucune aide au suivi, et P24 ne fait, hormis pour son propre usage, aucun calcul embarqué sur les données de suivi : elles sont envoyées automatiquement au sol, qui les traite pour affiner la connaissance de l'orbite du CSM ou de la position de l'amer.

**Intérêt :** le suivi d'un amer devient possible à des altitudes bien plus basses qu'en suivi manuel. À 8 n. mi. d'altitude, le CSM va de l'horizon au zénith de l'amer en environ 128 s ; il n'est visible à l'œil qu'à partir de 26° au-dessus de l'horizon, ce qui donne environ 40 s de suivi (20 s avant et 20 s après le point de plus grande proximité, TCA), pour un arc de suivi de 128°.

## Entrées

- **Coordonnées de l'amer** : latitude, longitude (divisée par deux) et altitude au-dessus du rayon lunaire moyen (ou au-dessus du rayon terrestre en orbite terrestre).
- **Données de la mission** (bloc-notes ou P27) : attitude préliminaire du CSM, heure de début de la rotation en tangage, vitesse de rotation, bande morte, axe de rotation, heure de début des marques, heure du TCA.
- **Données transmises** : trois angles de l'IMU, deux angles des optiques (arbre et trunnion) et l'heure de chaque marque.

## Plan de marques

Nominal : cinq marques, à TCA −20 s, −10 s, 0, +10 s et +20 s. L'équipage peut en faire davantage et continuer jusqu'à la perte d'acquisition : le sol exploite toutes les marques.

## Géométrie

L'axe fixe de l'arbre des optiques est dans le plan X-Z du vaisseau et abaissé de 57° par rapport à l'axe X. L'arbre tourne de 360° et le trunnion s'élève de 0 à environ 45° : on acquiert toute cible dans un cône de 90°. Hors du cône, il faut faire tourner le vaisseau. La rotation du vaisseau pendant P24 sert à garder la cible dans le cône, à réduire la vitesse de suivi des optiques et à orienter l'arbre légèrement hors du plan orbital pour éviter une rotation brutale de 180° au sommet du cône. Elle est commandée par l'option 2 de P20.

Attitude au TCA : les procédures actuelles demandent l'axe de l'arbre aligné sur la ligne de visée au TCA, soit l'axe X du vaisseau à 33° sous l'horizontale locale. Les vitesses d'arbre et de ligne de visée maximales simultanées n'ont pas posé de problème dans les orbites actuelles. Conditions optimales à basse altitude : tangage à 2°/s et axe de l'arbre à environ 20° hors du plan de suivi.

## Séquence

### A. Préparation (environ 10 minutes avant le TCA)

| Étape | Action |
|---|---|
| 1 | SC CONT sur CMC, CMC MODE sur AUTO |
| 2 | En P00 (V37 E 00 E), V49 E (R62) : à V06 N22, V25 E et charger les angles de cardan finaux pour l'attitude initiale de suivi. PRO appelle R60 |
| 3 | V50 N18 clignotant : PRO pour la manœuvre automatique |
| 4 | Surveiller la FDAI ; être prêt à utiliser le RHC si le blocage de cardan menace. Pendant la manœuvre : V06 N18. Un MGA de ±75° termine la manœuvre : finir au RHC |
| 5 | À la fin, V50 N18 clignote : PRO pour recycler (affiner) si les angles ne coïncident pas ; ENTR quand l'attitude est atteinte |
| 6 | V37 E 20 E (P20). À V04 N06 : V22 E, charger 00002 (option 2) dans R2 |
| 7 | PRO. V06 N78 clignotant : V24 E, charger R1 et R2 (axe de rotation du vaisseau, GAMMA et RHO) |
| 8 | PRO. V06 N79 clignotant : V24 E, charger R1 et R2 (vitesse de rotation, bande morte ; 0,5° minimum si R2 contient zéro) |
| 9 | PRO. V06 N34 clignotant : V25 E, charger l'heure de début de rotation (GET, tirée des abaques de la mission) ; PRO. Une heure passée lance la rotation à PRO |

### B. Suivi

| Étape | Action |
|---|---|
| 1 | V37 E 24 E. Au V06 N89 clignotant : OPTICS ZERO sur OFF, OPTICS SPEED sur HI, vérifier OPTICS MODE sur CMC, SC CONT sur CMC et CMC MODE sur AUTO ; V25 E et charger latitude, longitude/2 et altitude de l'amer ; PRO |
| 2 | Surveiller V06 N92 (angles d'arbre et de trunnion calculés par R52 qui positionne les optiques). Si le trunnion demandé dépasse 90° : alarme 00404, qui indique une anomalie et demande probablement d'abandonner la passe. Causes possibles : attitude initiale non atteinte, mauvaises coordonnées d'amer, tangage lancé trop tôt, mauvais vecteur d'état, mauvaise REFSMMAT |
| 3 | Quand l'amer est visible dans le télescope (SCT), OPTICS MODE sur MAN : V51 « marquer » clignote. L'OHC centre l'amer dans le réticule ; MARK autant de fois que la mission le demande |

Si OPTICS ZERO n'est pas sur OFF à l'étape 1, ou si OPTICS MODE est sur MAN, PRO envoie directement à V51 : V16 N92 E est alors à taper à la main pour voir les angles.

### C. Après le suivi

V37 E 00 E (P00) termine P24. OPTICS MODE sur CMC et OPTICS ZERO sur ZERO.

Pendant les marques, les données (trois angles de cardan, deux angles d'optique, heure) vont directement dans la zone de voie descendante. Pour éviter toute perte, l'équipage peut enregistrer sur l'enregistreur de bord. Après le suivi, P27 permet d'envoyer les résultats calculés au sol. Si la position du site d'atterrissage est la variable mise à jour, un P52 option 1 ultérieur incorpore les nouvelles données.

## Hypothèses et limites

- Un détail reconnaissable de la surface, de position approximativement connue, est identifiable à l'œil.
- IMU en marche et alignée sur une référence connue (typiquement P52 option 1, orientation du site d'atterrissage) ; R03 fait pour la configuration actuelle ; contact télémétrique avec le sol.
- Le programme ne dispense pas de centrer et suivre la cible : si l'on lâche l'OHC, la cible reste près du réticule mais il faut recentrer avant la marque suivante.
- Choix de l'optique : SXT à haute altitude (grossissement), SCT à basse altitude (grand champ).

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJ sans marque à rejeter | RSET |
| 00116 | OPT ZERO sorti de ZERO avant 15 s | ZERO, RSET, attendre 15 s |
| 00120 | Optiques non remises à zéro lors d'une demande de couple | OFF puis ZERO, RSET, attendre 15 s |
| 00210 | IMU non en fonctionnement | La mettre en marche et déterminer l'orientation avant le suivi |
| 00220 | IMU non alignée | RSET, puis P51 |
| 00401 | Angles voulus au blocage de cardan | RSET, nouveaux angles ou manœuvre |
| 00404 | Trunnion supérieur à 90° requis | Manœuvrer à la main jusqu'à ce que les optiques acquièrent la cible, RSET, PRO ; ou V34 E pour arrêter le positionnement automatique |

## Redémarrage

P24 est protégé contre les redémarrages.

## Programmes et routines liés

- **P20** (option 2, rotation à vitesse constante), **P22**, **P29** (donne le TCA), **P27** (envoi des résultats), **P52**, **R03**, **R52**, **R53**, **R60**, **R62** (V49).

*Remarques :*
- Le tableau des procédures du guide est illisible dans le texte extrait ; j'ai suivi la description détaillée du guide.
- Le guide donne des courbes pour l'heure de début du tangage selon l'attitude initiale : je ne les ai pas reprises.
