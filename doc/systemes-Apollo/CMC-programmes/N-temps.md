# N11, N13, N16, N24, N31 à N39, N65, Nouns : temps

Noms qui donnent ou demandent une heure ou une durée : heure d'allumage, heure d'un événement, temps depuis ou jusqu'à un événement, horloge du calculateur. Un nom se tape avec un verbe : **VERB nn NOUN nn ENTR** (voir **V-reguliers**).

## Format commun

Tous ces noms affichent trois registres : **R1 heures, R2 minutes, R3 secondes** (centièmes de seconde compris).

| Registre | Format AC Electronics |
|---|---|
| R1 | OOXXX. h (heures, jusqu'à 5 chiffres) |
| R2 | 000XX. min |
| R3 | OXX.XX s |

- **Chargement :** V25 E (trois registres) puis heures E, minutes E, secondes E. Les secondes se saisissent en centièmes : 30 s s'écrit +03000 (carte COLOSSUS).
- Les données décimales exigent un signe et 5 chiffres (voir V-reguliers).
- **Heure présente :** pour plusieurs noms de choix d'heure (N16, N34), tous les registres à zéro signifient l'heure présente.

## Résumé

| Nom | Contenu | Où | Source |
|---|---|---|---|
| **N11** | Heure d'allumage de la CSI | P32, P72 | AC, guide |
| **N13** | Heure d'allumage de la CDH | P33, P73 | AC, guide |
| **N16** | Heure d'un événement (verbes étendus seulement) | V82, V90 | AC, guide |
| **N24** | Incrément de temps pour l'horloge du CMC | V55 | AC, guide |
| **N31** | Heure du site d'atterrissage | | AC |
| **N32** | Temps depuis le périgée | R30 | AC, guide |
| **N33** | Heure d'allumage (TIG) | P30, P31, P37 | AC, guide |
| **N34** | Heure d'un événement | P20 (option 2), P21, P29, P52 | AC, guide |
| **N35** | Temps depuis un événement | | AC |
| **N36** | Heure de l'horloge du CMC | Réglage de l'horloge | AC, carte |
| **N37** | Heure d'allumage du TPI | P31 à P34, P17 | AC, guide |
| **N38** | Heure du vecteur d'état en cours d'intégration | V16 N38 (P33, P37) | AC, guide |
| **N39** | Durée de transfert | P37 | AC, guide |
| **N65** | Heure échantillonnée de l'horloge du CMC | V16 N65 | AC, carte |

## N11, N13, N37 : heures de la séquence coelliptique

| Nom | Heure | Usage |
|---|---|---|
| N11 | Allumage de la CSI | Premier affichage de P32 ; à charger si P32 est le premier programme appelé |
| N13 | Allumage de la CDH | Affichée au début de P33 ; en général l'heure calculée par P32, valable seulement si le CSM a fait la CSI. Si le LM l'a faite, charger l'heure de CDH du LM |
| N37 | Allumage du TPI | À charger en P32 ; TIG(TPI) − TIG(CSI) au moins 70 min en orbite lunaire avec l'option 180°, minimum absolu 25 min (voir P32) |

Dans les trois cas : PRO valide, V25 E puis la valeur pour la changer. Détails dans les fiches **P32**, **P33**, **P34**, **P72** et **P73**.

## N16, N34 : heure de l'événement

- **N16** s'utilise avec les verbes étendus : V82 (heure à laquelle les paramètres orbitaux doivent être valables) et V90 (heure T(EVENT) de R36). Tous les registres à zéro = heure présente ; sinon V25 E et l'heure en GET. Voir R30, R36.
- **N34** : heure choisie par un programme. P20 en option 2 (heure de début de la rotation), P29, P52 (heure d'alignement) et d'autres l'affichent en clignotant : tout à zéro = heure présente ; PRO accepte ; sinon V25 E puis l'heure. Voir ces fiches.

## N24 et V55, correction de l'horloge

**V21 N24** clignotant demande l'incrément (ou décrément) en heures, minutes, secondes, après **V55 E**. Voir **V-chargement-et-systeme**.

## N33, heure d'allumage

N33 est l'heure d'allumage (TIG) de la poussée, en GET : P30 (V06 N33 clignotant : PRO si l'heure convient, sinon V25 E et l'heure), P31, P37 (voir P37). Le temps restant jusqu'à l'allumage s'affiche avec **N40** (voir **N-vitesses-orbite-et-rendez-vous**).

## N32 et N38

- **N32** : temps depuis le périgée (heures, minutes, secondes). R30 l'affiche quand l'orbite ne coupe pas l'interface atmosphérique (V06 ou V16 N32 en réponse à un affichage de R30). Voir R30.
- **N38** : heure du vecteur d'état en cours d'intégration. **V16 N38 E** permet de suivre la progression de P33 ou P37 : le temps doit augmenter jusqu'à l'heure du TPI, puis suivre la convergence. En P37, un comportement anormal du temps en N38 (avance bien au-delà de l'heure d'entrée) est le seul signe d'une solution qui ne converge pas, sans alarme. En P37, KEY REL clignote si N38 est surveillé (guide). Voir P33, P37.

## N39

Durée de transfert : en P37, la durée du vol, affichée avec les sorties 1 à 6 (V06 N39). Voir P37.

## N36 et N65, horloge du CMC

| Nom | Contenu | Usage |
|---|---|---|
| **N65** | Heure échantillonnée de l'horloge, prise dans une interruption | **V16 N65 E** : lire le GET, rafraîchi une fois par seconde |
| **N36** | Heure de l'horloge du CMC | V16 N36 E affiche aussi l'heure ; V25 N36 E la règle |

**Lire l'heure :** V16 N65 E (ou V16 N36 E). Tant que l'heure n'a pas été donnée au CMC, c'est le temps écoulé depuis la mise sous tension qui s'affiche (carte COLOSSUS). Usage courant dans les procédures : vérifier la cohérence avec le MISSION TIMER.

**Régler l'heure (carte COLOSSUS et tutoriel) :**

| Étape | Commande | Remarque |
|---|---|---|
| 1 | **V25 N36 E** | V21 N36 : saisir R1 |
| 2 | **+000HH E** | Le signe + impose le format décimal ; R1 en heures |
| 3 | **+000MM E** | V22 N36 : R2 en minutes. V23 N36 demande ensuite R3 |
| 4 | **+SSSSS E** | R3 en centièmes de seconde (ex. +03000 pour 30 s). Ce dernier E déclenche l'initialisation de l'horloge interne (carte) |

Le tutoriel NASSP donne la procédure pour recaler l'horloge sur le MISSION TIMER : lire V16 N65, noter l'écart, puis V55 E et charger la différence (voir V-chargement-et-systeme).

## Alarmes et refus

Aucun code d'alarme propre à ces noms dans mes sources. Un nom saisi sur un affichage clignotant suit les règles de V-reguliers.

## Programmes et routines liés

**P17, P20, P29, P30 à P37, P52, P72, P73**, **R30, R36**, **V16, V25, V55, V82, V90**.

*Remarques :*
- **N31, N35 :** AC Electronics les nomme (heure du site d'atterrissage, temps depuis un événement) ; je n'ai pas trouvé leur usage dans le guide.
- **N36 contre N65 :** AC Electronics distingue « heure de l'horloge du CMC » (N36) et « heure échantillonnée dans une interruption » (N65). La carte COLOSSUS donne les deux pour lire l'heure. Je ne sais pas si NASSP fait une différence.
- **Réglage de N36 :** la séquence vient de la carte et du tutoriel, pas du guide. Le guide ne décrit que V55 pour corriger l'horloge.
