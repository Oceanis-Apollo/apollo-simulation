# R50, Coarse Align Routine

R50 repositionne la plate-forme inertielle (IMU) en **alignement grossier** jusqu'à l'orientation voulue, à environ un degré près. Elle n'a pas de commande DSKY propre : elle est appelée automatiquement par **P52** et **P54**, et seulement quand l'équipage choisit l'alignement grossier.

## Quand elle est appelée

Dans P52 (et P54), après le choix de l'option et l'affichage des angles de cardan (V06 N22), un PRO donne un V50 N25 clignotant avec **R1 = 00013** (« effectuer l'alignement grossier »).

| Réponse | Effet |
|---|---|
| PRO | P52 appelle **R50** : alignement grossier normal, puis les deux visées d'étoiles pour déterminer précisément l'orientation |
| ENTR | Pas de R50 : le CMC calcule les angles de torquage et pulse les gyros jusqu'à la nouvelle orientation, sans visées (voir R55) |

L'option REFSMMAT de P52 n'appelle pas R50 : l'orientation actuelle et l'orientation voulue sont identiques, il n'y a donc rien à repositionner grossièrement.

## Ce que fait R50

| Étape | Effet |
|---|---|
| 1 | Lecture des angles de cardan actuels et calcul de l'orientation inertielle du CSM |
| 2 | Calcul des angles de cardan finaux qui donneraient l'orientation inertielle voulue (recalculés à ce moment, car l'attitude du vaisseau a pu changer) |
| 3 | Si aucun des angles de cardan n'a à bouger de plus de 1° : l'alignement grossier est ignoré et on retourne à P52 |
| 4 | Sinon : l'ISS est mise en mode alignement grossier, le maintien d'attitude est terminé, le voyant **NO ATT** s'allume |
| 5 | La plate-forme est repositionnée, puis le maintien d'attitude revient et **NO ATT** s'éteint |
| 6 | Retour à P52 |

Après un alignement grossier normal, P52 enregistre la matrice de l'orientation voulue comme REFSMMAT et positionne l'indicateur REFSMMAT. Cette REFSMMAT ne représente pas exactement l'orientation réelle de la plate-forme : l'alignement grossier est peu précis, d'où les deux visées d'étoiles qui suivent (V50 N25 R1 = 00015).

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00211 | Les angles de cardan ne sont pas à moins de 2° de la position commandée à la fin de l'alignement grossier | V06 N20 E pour voir les angles ; poursuivre l'alignement, noter les angles de torquage, puis faire le contrôle d'alignement fin. Si l'alarme vient de V41 N20 : terminer V41 et aligner avec un programme d'alignement |
| 00217 | Échec de commutation de mode de l'ISS, peut-être une coupure d'alimentation pendant l'alignement. Accompagne en général 00211 dans R50 | RSET puis relancer le programme. Si l'alarme revient, cesser d'utiliser l'ISS |
| 00401 | Les angles voulus donnent un blocage de cardan | Choisir d'autres angles ou manœuvrer le vaisseau |
| 00210, 00220 | IMU arrêtée / orientation inconnue | Voir R02 |

## Redémarrage

Le guide renvoie à la fiche de redémarrage de P52 (paragraphe 7.2.2.6), que je n'ai pas lue pour R50 seule. Voir la fiche P52.

## Programmes et routines liés

**P52, P54** (appelants), **R02** (contrôle de l'IMU, au début de P52), **R55** (torquage des gyros), **R52, R53, R54**, **V41 N20** (alignement grossier manuel des angles CDU) et **V40**.

*Remarques :*
- P51 et P53 ne passent pas par R50 : leur choix « alignement grossier à 0, 0, 0 » affiche V41 N22 avec des zéros (voir leurs fiches).
- Le guide dit que le CMC commande automatiquement un alignement grossier quand l'angle de cardan moyen dépasse ±85° (pour éviter l'oscillation de cardan).
- L'organigramme du guide donne l'ordre des étapes ci-dessus mais pas d'affichage propre à R50.
