# R41, State Vector Integration Routine

R41 intègre le vecteur d'état du vaisseau jusqu'à l'instant où le programme de poussée va lancer la routine AVERAGEG. Elle est appelée automatiquement et n'a pas de commande DSKY propre.

## Qui l'appelle

Selon le guide, R41 est sélectionnée automatiquement par **P15, P40, P41, P47, P61 et P62**. Elle s'exécute en début de programme, après le contrôle de l'IMU (R02) quand il existe.

## Fonctionnement

L'organigramme du guide distingue deux cas selon le programme appelant :

| Appelant | Cas |
|---|---|
| P40, P41, P15 | Le drapeau MID1FLAG est positionné au départ |
| P47, P61, P62 | Le drapeau MID1FLAG est remis à zéro et l'intégration vise l'heure présente plus 12,5 s, qui est répétée |

- R41 lit l'heure présente, la compare à l'heure de départ de l'intégration (TDEC) et intègre le vecteur d'état d'un pas, ou jusqu'à TDEC si c'est moins d'un pas, puis recommence jusqu'à la fin.
- Elle positionne ou remet à zéro l'indicateur « lune » selon que le vecteur d'état intégré est centré sur la Lune.
- Quand l'intégration est terminée, R41 éteint le voyant COMP ACTY et rend la main au programme appelant.

**Si le TIG est dépassé :** si l'intégration ne peut pas être terminée avant l'heure voulue, R41 repousse le TIG à TDEC plus 30 secondes et déclenche l'alarme 01703.

## Alarme

| Code | Signification | Que faire |
|---|---|---|
| 01703 | L'intégration du vecteur d'état n'a pas pu se terminer à temps : le TIG est repoussé. V05 N09 E pour afficher le code | Aucune action. R1 (temps avant l'allumage) présente une discontinuité, et le chronomètre d'événements (DET) n'est plus valable |

## Redémarrage

Le guide ne donne pas de règle de redémarrage propre à R41. Voir les fiches des programmes appelants.

## Programmes et routines liés

**P15, P40, P41, P47, P61, P62** (appellent R41), **R02** (contrôle de l'IMU), **R30** (paramètres orbitaux calculés à partir du vecteur d'état).

*Remarques :*
- Le manuel AC Electronics intitule la routine « State Vector Integration (MID to AVE) ».
- Le guide décrit aussi une R41 pour le LM, distincte de celle-ci.
- L'organigramme (page du PDF) donne les seuils de 5,6 s et de 12,5 s ; l'organigramme ne précise pas comment ces valeurs se combinent avec le TIG, donc je ne les ai pas interprétées davantage.
