# P37, Return-to-Earth

P37 donne à l'équipage un moyen embarqué de cibler une manœuvre de Lambert qui ramène le vaisseau vers un état de rentrée correct. Le ciblage est entièrement indépendant des communications avec la Terre et sert aussi bien pour une poussée SPS (P40) que RCS (P41).

Il s'emploie pour revenir de :
- l'orbite terrestre ;
- une trajectoire après échec de la poussée d'injection translunaire ;
- la croisière translunaire (hors sphère d'influence lunaire) ;
- la croisière de retour, y compris les corrections à mi-parcours (hors sphère d'influence lunaire).

## Options

Trois options de base : carburant minimal, temps minimal, site d'atterrissage ajusté. Pour chacune, l'équipage saisit cinq entrées et reçoit quinze sorties.

- **Carburant minimal :** laisser zéro dans R2 de N60 (ΔV désiré). Le programme calcule la trajectoire demandant le plus petit ΔV. Depuis certaines orbites terrestres, on peut aussi réduire le carburant en choisissant un angle de rentrée plus plat que celui calculé : à 140 n. mi. d'altitude, passer de −3° à −2° réduit le ΔV d'environ 450 ft/s. Laisser zéro en R3 de N60 laisse le programme choisir l'angle au centre du couloir d'entrée.
- **Temps minimal :** saisir le ΔV maximal disponible. Si le ΔV demandé donne une vitesse d'entrée supérieure à 38 000 ± 5 ft/s, le programme limite le ΔV à la valeur qui donne cette vitesse.
- **Site d'atterrissage ajusté :** l'équipage modifie certaines entrées pour déplacer la longitude du site. Pour la procédure détaillée, voir plus bas.

## Entrées

| Entrée | Affichage | Contenu |
|---|---|---|
| 1 | V06 N33 | Heure d'allumage voulue (GET) |
| 2 | V06 N60 R2 | ΔV voulu (VPRED), ft/s. Zéro = carburant minimal |
| 3 | V06 N60 R3 | Angle de rentrée voulu (GAMMA EI), degrés. Zéro = programme libre de le calculer |
| 4 | R03 | Masse du vaisseau et nombre de jets RCS. Pas demandés par P37 : charger avant par R03 (V48 E) |
| 5 | V04 N06 | Système de propulsion : R1 = 00007, R2 = 00001 (SPS, valeur supposée) ou 00002 (RCS) |

Le signe des angles : négatif sous l'horizontale ; latitude positive Nord, longitude positive Est.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 37 E | |
| 2 | V06 N33 clignotant : heure d'allumage voulue | Charger (V25 E) si besoin ; PRO |
| 3 | V06 N60 clignotant : R2 ΔV voulu, R3 angle de rentrée voulu | Charger par V22 E ou V23 E si besoin ; PRO |
| 4 | Calcul conique (le vecteur d'état est d'abord extrapolé à l'heure d'allumage ; plusieurs minutes parfois), puis la solution conique en quelques secondes | V16 N38 E pour suivre le temps du vecteur d'état pendant l'extrapolation |
| 5 | Sorties 1 à 6 : V06 N61 (latitude et longitude du site d'impact) ; V06 N39 (durée du vol) ; V06 N60 (vitesse et angle d'entrée) ; V06 N81 (ΔV impulsionnel, repère LV) | Accepter par PRO ou recommencer avec V32 E et de nouvelles entrées |
| 6 | Calcul de précision (de 2 à 35 minutes selon la durée du vol), puis sorties 7 à 12 (mêmes affichages, calcul tenant compte des perturbations gravitationnelles) | V16 N38 E pour suivre la convergence |
| 7 | V04 N06 clignotant : option de propulsion, R2 = 00001 | V22 E pour passer en RCS (00002). Dernière occasion de charger la masse : si R03 n'a pas été fait, V48 E, R03, puis PRO |
| 8 | Sorties 13 à 15 : V06 N33 (heure d'allumage précise), puis V16 N45 (R2 TFI ; R3 MGA à l'allumage, ou −00002 si l'IMU n'est pas alignée) | PRO pour terminer |

L'heure d'allumage finale diffère un peu de celle saisie : elle tient compte de la durée de poussée, calculée d'après le système choisi et la masse. L'angle de cardan moyen est toujours positif sauf si l'IMU n'est pas alignée. Le TFI se lit jusqu'à 59 min 59 s, mais cela n'indique aucune limite sur l'avance avec laquelle P37 peut être lancé : la seule limite est la validité du vecteur d'état.

Le scalaire ΔV, qui se trouve dans le registre VPRED, peut être lu par V06 N56 E (R2) ou V06 N40 E (R2).

### Ajuster le site d'atterrissage

- En orbite terrestre, la variable la plus efficace pour déplacer la longitude est l'heure d'allumage ; en croisière translunaire ou de retour, c'est le ΔV voulu.
- La longitude du site est la variable dépendante principale ; la latitude varie peu (solution dans le plan).
- Depuis l'orbite, choisir de préférence un allumage pendant la phase périgée vers apogée (environ 25 minutes avant la rentrée). Pendant la phase apogée vers périgée, le temps avant l'entrée est d'environ 3 minutes et demie, insuffisant pour préparer le vaisseau. On peut allonger le temps en choisissant un angle d'entrée plus plat.
- Portée d'entrée : une valeur zéro dans P37RANGE active la routine AUGEKUGL (portée calculée) ; une valeur non nulle sert de portée d'entrée. Chargement : V21 N01 E, 3012 E, valeur E. L'équivalent octal d'une portée se calcule en convertissant en octal le produit de la portée par 0,758. Exemples : 1200 n. mi. = 01616 ; 1500 = 02162 ; 1800 = 02525.
- **Au retour de croisière translunaire :** saisir d'abord le ΔV maximal disponible (comme pour le temps minimal), puis, si le site n'est pas bon, relancer en diminuant ΔV jusqu'à un site acceptable. Pour trouver la sensibilité : (1) refaire la solution conique jusqu'à obtenir une longitude à moins de 15° de la longitude voulue ; (2) noter ΔV et la longitude de précision ; (3) ajouter ±10 ft/s à ΔV, relancer le conique et noter la nouvelle longitude ; (4) diviser l'écart de longitude par 10 pour obtenir le coefficient k ; (5) en tirer, à l'aide des abaques du guide, l'incrément à ajouter à ΔV ; (6) relancer conique et précision avec cette valeur. Ajouter fait aller le site vers l'est, retrancher vers l'ouest.
- **Au retour de la croisière de retour :** saisir ΔV = 0 (carburant minimal), noter le scalaire ΔV donné par N40, puis ajouter ±10 ft/s à cette valeur (et non à zéro) dans la procédure précédente.
- Près des limites de ΔV, ajouter ou retrancher 10 ft/s peut sortir des limites du programme : surveiller N40 (R2) juste après N81. S'il diffère de l'entrée, la valeur affichée est celle limitée par le programme.

## Alarmes

Les alarmes 00612, 00605 et 00613 sont des alarmes PROG avec V05 N09 clignotant. Les alarmes 20610, 20607 et 20430 sont des alarmes « POODOO » avec V37 clignotant : taper V05 N09 E pour voir le code, puis KEY REL, RSET et V37 E (puis 37 E) pour revenir à P37.

| Code | Cause | Que faire |
|---|---|---|
| 00612 | Vecteur d'état à l'heure d'allumage dans la sphère d'influence lunaire | Choisir une heure d'allumage où le vaisseau est hors de la sphère (la position actuelle n'a pas d'importance) |
| 00605 | Pas de convergence | Conique : relancer avec un angle de rentrée non nul, sinon changer l'heure d'allumage. Précision : relancer avec un ΔV plus grand (temps de transit plus court), sinon changer l'heure |
| 00613 | Angle de rentrée voulu inaccessible (jugé impossible par les concepteurs) | Augmenter ΔV ou ajuster l'angle |
| 20610 | Vecteur d'état à l'heure d'allumage sous 400 000 ft | Avancer l'heure d'allumage pour être au-dessus de 400 000 ft |
| 20607 | Échec d'une routine conique | Vérifier les entrées |
| 20430 | Vecteur d'état extrapolé sous la surface de la Terre | Phase conique : choisir une heure d'allumage plus tôt. Phase précision (rare) : augmenter ΔV ou changer l'heure pour réduire les perturbations lunaires |

## Restrictions

- Pas de ciblage depuis la sphère d'influence lunaire.
- Certaines positions proches de la Lune (hors sphère) ne convergent pas vers une solution de précision, sans alarme : seul le comportement anormal du temps affiché en N38 le révèle (avance bien au-delà de l'heure d'entrée, ou retour avant l'heure d'allumage). Corriger : V96 E pour arrêter l'intégration, puis relancer P37 avec une heure d'allumage plus tôt, un ΔV plus grand, ou les deux.
- Solutions **dans le plan seulement** (ΔVY nul), sauf quand la position et la vitesse sont presque colinéaires (moins de 1,5°) près de la Lune : un plan arbitraire est alors défini.
- Pour certaines trajectoires avant abandon, la solution est multivaluée : un petit changement de ΔV peut faire passer d'un retour direct à un retour par l'apogée. Pour localiser la discontinuité, itérer avec la moitié de l'écart entre les deux derniers ΔV.
- Ne pas utiliser P37 sur des orbites quasi polaires (risque de solutions erronées avec orbite rétrograde).

## Enchaînement avec P40 ou P41 et alignement IMU

P37 n'exige que le CMC en marche (IMU non nécessaire), mais l'IMU doit être en marche au moins 15 minutes avant P40 ou P41, et P37 prend au plus 35 à 40 minutes. Séquence recommandée quand le temps est compté et qu'une poussée suit :

1. R03 (données du pilote automatique) ;
2. P51 ;
3. P37 ;
4. P40 ou P41 ;
5. si le MGA affiché par P37 est supérieur à 45°, quitter P40 (ou P41) quand R60 affiche les angles de cardan voulus, faire P52 option 1 (orientation préférée), puis reprendre P40 (ou P41). Si le MGA est inférieur à 45° mais positif, on peut accepter l'alignement existant (économie de carburant RCS) ou faire P52.

Si la poussée n'est pas immédiate (plusieurs heures de délai) ou si l'on veut seulement exercer P37 : faire P37 jusqu'au choix du système de propulsion, R03 si une poussée est prévue, terminer P37, faire P51 dans les 3 heures avant l'allumage, puis P40 ou P41 et regarder l'angle de cardan final à R60 (moins de 45°).

Si le carburant RCS est critique, éviter P52 : orienter le vaisseau à vue pendant P51 pour que l'axe Y soit à peu près normal au plan (r, v), puis aligner grossièrement l'IMU sur des angles de cardan 0, 0, 0. P51 doit alors être terminé dans l'heure à trois heures avant l'allumage.

## Retour avec le moteur de descente du LM

Les valeurs de précision de l'heure d'allumage et du ΔV peuvent servir d'entrées manuelles de P30 pour une poussée de ΔV externe. Exception : près de la Lune, avec colinéarité à moins de 1,5°, le ΔV n'est pas valide pour P30. Vérifier l'angle de trajectoire à l'heure d'allumage par P21 : s'il est à moins de 1,5° de +90° ou −90°, ne pas utiliser le ΔV de P37 avec P30.

## Redémarrage

**P37 n'est pas protégé contre les redémarrages.** Après un redémarrage, le programme doit être resélectionné et toutes les entrées ressaisies.

## Programmes et routines liés

- **R03** (masse, jets), **P51, P52** (alignement), **P30** (ΔV externe), **P21** (N73), **P40, P41** (poussée), **R40**, **R60**, **R30** (V82).

*Remarques :*
- Les tableaux d'entrées et de sorties du guide ont été lus dans le texte ; l'ordre des affichages des sorties 1 à 6 (N61, N39, N60, N81) est à confirmer.
- Je n'ai pas repris les abaques du guide (sensibilité de la longitude, courbes de ΔV) : ce sont des figures.
- Les anciens documents ne décrivent pas P37.
- Dans la procédure d'ajustement, le texte extrait est abîmé à plusieurs endroits (symboles manquants) : le sens de « ajouter ±10 ft/s » est confirmé, mais la lecture des abaques de la fin est à vérifier sur le PDF.

## Remarque sur les codes d'alarme (AC Electronics, COLOSSUS 2A)

AC Electronics donne pour P37 les codes 00605, 00610 (lambda inférieur à 1), 00612, 00613 et 00607 (pas de solution du calcul temps-angle ou temps-rayon), alors que les fiches suivant le guide donnent certains codes avec un préfixe 2 (20607, 20610). Le préfixe 2 indique probablement un abandon du programme, mais je ne l'ai pas vérifié.
