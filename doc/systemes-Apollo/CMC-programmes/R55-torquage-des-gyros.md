# R55, Gyro Torquing Routine

R55 réalise l'**alignement fin** de l'IMU : elle calcule les angles de torquage des trois gyros (X, Y, Z) nécessaires pour amener la plate-forme à l'orientation REFSMMAT voulue, les affiche, et sur accord de l'équipage envoie les impulsions aux IRIG. Elle n'a pas de commande DSKY propre.

Dans le CMC, c'est R55 (et non R51, qui n'existe que pour le LM) qui fait cet alignement fin.

## Qui l'appelle

**P52** et **P54**, après la routine d'affichage des données de visée (R54), si l'équipage accepte l'écart d'angle.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | R55 compare l'orientation voulue de la plate-forme (REFSMMAT) à l'orientation réelle (déduite des visées d'étoiles) | |
| 2 | **V06 N93** clignotant : angles de torquage, R1, R2, R3 = angles de torquage des gyros X, Y, Z (le texte du guide les appelle extérieur, intérieur, moyen), en degrés | **PRO** : les IRIG sont pulsés de ces angles. **V32 E** : pas de torquage, retour à P52 qui affiche V50 N25 00014 |
| 3 | Torquage terminé | P52 affiche V50 N25, R1 = **00014** : contrôle d'alignement fin (« vérifier l'alignement fin ») |

À V50 N25 00014 :
- **ENTR** termine P52 : l'IMU est réalignée ;
- **PRO** ramène à V50 N25 00015 (acquisition d'étoiles), ce qui permet de viser une troisième étoile pour vérifier la précision.

Quand les angles de N93 sont trop grands (visée défectueuse probable) ou qu'ils représentent un risque de blocage de cardan, l'équipage peut sauter le torquage avec V32 E.

## Points importants

- Pendant le torquage, les boucles de stabilisation des gyros restent fermées : la plate-forme reste référencée en inertiel.
- Le vaisseau n'a pas besoin de garder une attitude constante pendant l'alignement fin ; il suit les gyros torqués si le DAP est actif.
- Après le torquage, l'indicateur **PREFERRED** est remis à zéro (les P52 suivants sauront qu'aucune attitude préférentielle n'est stockée).
- Le torquage est l'alignement fin : l'alignement grossier est fait par R50 avant les visées.

## Alarmes et redémarrage

Le guide ne donne pas d'alarme propre à R55. Alarme 00401 si les angles voulus donnent un blocage de cardan (liste de P52). P52 et P54 sont protégés contre les redémarrages ; voir leurs fiches.

## Programmes et routines liés

**P52, P54** (appelants), **R54** (écart d'angle avant torquage), **R50** (alignement grossier), **R53** et **R56** (marques).

*Remarques :*
- N93 : AC Electronics note les trois angles X, Y, Z, le guide les appelle extérieur, intérieur, moyen dans son texte et X, Y, Z dans son organigramme. Je ne sais pas si les deux désignations sont strictement équivalentes.
