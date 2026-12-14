# P23, Cislunar Navigation

P23 met à jour le vecteur d'état du CSM dans l'espace cislunaire, à partir de visées successives au sextant (SXT) entre une étoile et un corps de référence (Terre ou Lune), un amer ou l'horizon. Les angles mesurés servent à une navigation récursive : le calculateur pondère chaque mesure par la matrice W. P23 s'emploie aussi bien dans la sphère d'influence de la Terre que dans celle de la Lune. On prend normalement comme référence le corps le plus proche du vaisseau, pour augmenter l'effet de parallaxe.

Le programme fait trois choses : (1) un étalonnage du sextant (biais du trunnion) ; (2) une mesure de navigation ; (3) l'incorporation de la mise à jour, dont l'amplitude est affichée pour acceptation ou rejet selon les critères du bloc-notes (PAD).

## Cibles possibles

- **Étoile** : l'une des 37 étoiles de navigation du CMC (code octal 01 à 45).
- **Planète** : code 00, avec ses coordonnées x, y, z (repère de référence de base) à l'heure de la mesure, tirées des tables embarquées. Les éphémérides des planètes varient avec le temps ; elles ne sont pas stockées.
- **Soleil, Terre, Lune** : codes octaux 46, 47 et 50 (tableau de l'étape 2).
- **Amer** : latitude, longitude et altitude connues. Cette option est peu utilisée : la visée étoile-horizon l'a largement remplacée, faute d'amers disponibles et à cause de la faible visibilité des étoiles devant une Terre brillante.

## Conditions d'emploi

- **IMU en fonctionnement et alignée** (drapeau REFSMMAT positionné) : le programme commence par la demande d'acquisition d'un corps céleste et propose des manœuvres automatiques du vaisseau (R60) et le positionnement automatique des optiques (R52). Sans IMU alignée, le programme commence directement à l'étape « marque d'étalonnage » (V51) et saute les étapes de manœuvre et de positionnement automatiques ; l'équipage manœuvre et positionne à la main.
- **Étalonnage du sextant** tous les 30 minutes pendant la navigation, et chaque fois que l'optique est passée à moins de 15° du Soleil ou a été éteinte entre deux mesures. Un biais non corrigé de 20 secondes d'arc donne environ 10 n. mi. d'erreur de position à 100 000 n. mi.
- **Plan de marques nominal** : trois marques sur une même étoile, 10 minutes d'attente, trois marques sur une deuxième étoile, 10 minutes, etc. Choisir des étoiles dont les plans de mesure sont différents (idéalement orthogonaux) ; pour le retour sur Terre (P37), le plus important est de réduire l'incertitude sur la distance de passage radiale dans le plan orbital.
- **P37** utilise le vecteur d'état tenu à jour par P23 et exige une heure d'allumage hors de la sphère d'influence lunaire.
- Près de la Terre, la lumière diffusée masque les étoiles à moins de 30° de l'horizon : il reste 3 ou 4 étoiles utilisables. L'étalonnage peut demander des manœuvres à 20 ou 30° de la Terre, à 0,2°/s (plusieurs minutes).

## Séquence

Le tableau suit les 23 étapes du guide. Les étapes 1 à 6 (étalonnage avec manœuvre automatique) et 12 à 16 (manœuvre vers l'attitude de mesure) n'apparaissent que si l'IMU est alignée.

| Étape | Affichage | Action de l'équipage |
|---|---|---|
| 1 | V37 E 23 E. V50 N25 clignotant, R1 = 00015 (« acquérir un corps céleste ») | PRO : le CMC manœuvre pour pointer la ligne de visée de l'amer (LLOS) vers l'étoile choisie. ENTR : pas de manœuvre, ou manœuvre manuelle pour acquérir une étoile dans le champ du SXT, puis passage à l'étape 7 |
| 2 | V01 N70 clignotant : code du corps pour l'étalonnage (00 planète, 01 à 45 étoile, 46 soleil, 47 Terre, 50 Lune) | V21 E, charger le code, PRO |
| 3 | V06 N88 clignotant, seulement pour une planète : vecteur position de la planète à l'heure donnée (X, Y, Z) | V25 E, charger, PRO |
| 4 | V50 N18 clignotant : angles de cardan finaux voulus | Manœuvre automatique : SC CONT sur CMC, CMC MODE sur AUTO, PRO. Manuelle : RHC en regardant par le hublot ou la FDAI, ENTR |
| 5 | V06 N18 (non clignotant) pendant la manœuvre | Surveiller. Si l'on approche du blocage de cardan, finir à la main au RHC. Un MGA de ±75° arrête la manœuvre |
| 6 | V50 N18 clignotant à la fin | PRO pour recycler (affiner) ; ENTR quand l'attitude est dans la bande morte |
| 7 | V51 clignotant (R57, « marque d'étalonnage ») | Étalonnage : OPT ZERO sur OFF, OPT SPEED sur LO, OPT MODE sur MAN, OPT TELTRUN sur SLAVE to SXT, OPTICS COUPLING sur DIR ; MIC pour centrer l'élément d'étalonnage dans le SXT ; OHC pour superposer la ligne de visée de l'étoile (SLOS) sur la ligne de visée de l'amer (LLOS) ; bouton MARK. Pour sauter l'étalonnage : OPT MODE sur CMC (si REFSMMAT positionné) ou MAN (sinon), puis ENTR |
| 8 | V06 N87 : angle de biais du trunnion (R2) | PRO : incorporer l'étalonnage. V32 E : recommencer (retour à l'étape 1 si REFSMMAT positionné, sinon à l'étape 7). V22 N94 E : charger des valeurs enregistrées par l'équipage dans R2, puis PRO |
| 9 | V05 N70 clignotant : identification de la mesure avant la marque. R1 = 000DE (étoile) ; R2 = ABCDE (amer) ; R3 = 00CD0 (horizon) | Charger par V25 E, puis PRO. Un seul de R2 et R3 non nul : R2 nul pour une mesure sur horizon, R3 nul pour une mesure sur amer |
| 10 | V06 N89 : latitude, longitude/2, altitude de l'amer | Seulement si R2 de N70 est non nul. Charger par V25 E ; PRO |
| 11 | V06 N88 : vecteur position de la planète | Seulement si R1 de N70 = 00. Charger ; PRO. Le CMC intègre alors le vecteur d'état du CSM jusqu'à l'heure actuelle et calcule l'attitude pour pointer la LLOS vers l'horizon ou l'amer |
| 12 | V50 N25 clignotant, R1 = 00202 : manœuvre sur trois axes vers l'attitude de suivi | PRO : manœuvre sur trois axes. ENTR : manœuvre utilisant VECPOINT (rotation autour du vecteur de pointage non contrainte) |
| 13 | V50 N18 clignotant : angles de cardan finaux | Comme à l'étape 4. V25 N22 E : charger des angles calculés par le sol (trois axes) |
| 14 et 15 | V06 N18, puis V50 N18 | Comme aux étapes 5 et 6 |
| 16 | V06 N92 (non clignotant) : angles voulus d'arbre et de trunnion | R52 positionne l'optique. Si l'angle de trunnion voulu dépasse 49,775°, l'arbre se positionne et le trunnion suit. Quand la cible est acquise, OPT MODE sur MAN |
| 17 | V51 clignotant : « marquer » | OPT COUPLING sur RSLV, OPT SPEED sur LO, MIC pour placer le point substellaire près du centre du champ du SXT, OHC pour superposer l'étoile ou la planète sur le point substellaire, puis MARK |
| 18 | V50 N25 clignotant, R1 = 00016 : terminer la séquence de marques | PRO : accepter la marque. MARK REJ : rejeter et retourner à V51. V94 E : arrêter R52 et R53 et revenir à l'étape 12. V34 E ou V37 E xx E : terminer P23 (la marque est perdue si on n'a pas fait PRO) |
| 19 | V05 N71 clignotant : identification après la marque (mêmes registres que N70) | IMU alignée : vérifier, PRO. Sinon : V25 E, charger les valeurs de la mesure effectuée, PRO |
| 20 | V06 N89 : coordonnées de l'amer | Seulement pour une étoile ou une planète avec amer : vérifier ou charger, PRO |
| 21 | V06 N88 : vecteur position de la planète à l'heure de la marque | Seulement pour une planète : vérifier ou charger, PRO |
| 22 | V06 N49 : ΔR (n. mi.) et Δv (ft/s) de la mise à jour | PRO : accepter. V32 E : rejeter |
| 23 | V37 clignotant | 23 E pour une nouvelle mesure, ou xx E pour un autre programme |

### Critères d'acceptation (étape 22)

- Si ΔR ou Δv dépasse **50 n. mi. / 50 ft/s**, rejeter (V32 E) et recommencer une mesure en vérifiant l'étoile et la technique. Si la deuxième mise à jour est semblable à la première, l'accepter, sauf si son amplitude suggère un mauvais sextant (voir les procédures de contingence de la liste de contrôle).
- Comportement nominal : la première mise à jour satisfait ce critère et les suivantes convergent vers zéro.

### Identification d'une mesure (N70 et N71)

- **R1 = 000DE** : DE = code de l'étoile (00 = planète quelconque, 01 à 45 = étoile de la liste).
- **R2 = ABCDE** : amer ; C = 1 amer terrestre, C = 2 amer lunaire.
- **R3 = 00CD0** : horizon ; C = 1 horizon terrestre, C = 2 horizon lunaire ; D = 1 horizon proche, D = 2 horizon lointain.
- Si R1 est différent de 00 à 45 ou si R2 et R3 sont mal configurés, l'alarme OPR ERR s'allume.

## Alarmes

Quand PROG s'allume, V05 N09 E affiche le code. Après correction, RSET.

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJ pressé alors qu'aucune marque n'a été prise | RSET, puis marquer si voulu |
| 00116 | OPT ZERO sorti de ZERO avant 15 s | Remettre sur ZERO et attendre 15 s |
| 00120 | Couple optique demandé sans remise à zéro depuis le dernier démarrage | OPT ZERO sur OFF puis ZERO, RSET, attendre environ 15 s |
| 00401 | Les angles voulus conduisent au blocage de cardan (par exemple après PRO sur V50 N25 R1 = 00202) | Répondre ENTR à V50 N25 pour la manœuvre VECPOINT |
| 00404 | Cible hors du cône de 90° des optiques | Manœuvrer à la main pour réduire l'angle de trunnion voulu, puis PRO (attendre 2 s après tout affichage prioritaire) ; ou V34 E pour terminer |

L'alarme OPR ERR de N70 et N71 est décrite plus haut.

## Redémarrage

Le texte extrait ne donne pas de règle de redémarrage propre à P23.

## Programmes et routines liés

- **P37** (utilise le vecteur d'état mis à jour), **P21** (V06 N73 pour juger la trajectoire), **P51, P52** (alignement), **R57** (acquisition d'étoile), **R52, R53** (optiques et marques), **R60**, **R30**.

*Remarques :*
- **Table lue sur les pages du PDF** : elle est lisible mais d'une qualité moyenne ; l'étape 7 apparaît dans le guide comme « V50 » avec un renvoi ; j'ai retenu V51 d'après le texte de l'étape 17.
- **Les codes 46, 47 et 50** (soleil, Terre, Lune) viennent du tableau de l'étape 2.
- **Valeurs de N94** pour recharger un biais de trunnion : le texte indique « V22 N94 E » ; je n'ai pas pu vérifier le sens de N94 dans un autre document.
- **Erreur de pointage substellaire et fonctionnement de la matrice W** : décrits dans le guide (paragraphes 4.2.4.5 à 4.2.4.8), non repris ici.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics ; la source ne donne pas de consigne de correction.

- 00112 : marque non acceptée (SXTMARK).
- 00113 : pas d'entrées de marque (SXTMARK).
- 00114 : marque faite mais non désirée (SXTMARK).
- 00122 : marque non demandée (SXTMARK).
- 00421 : débordement de la matrice W (intégration).
- 00407 : demande d'optique automatique avec un angle de trunnion supérieur à 50° (R52).
