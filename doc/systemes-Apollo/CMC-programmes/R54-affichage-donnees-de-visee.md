# R54, Sighting Data Display Routine

R54 vérifie la qualité de deux marques : elle compare l'**angle réel** entre les deux corps visés (calculé avec les éphémérides stockées) à l'**angle mesuré** entre les deux lignes de visée marquées, et affiche la différence. Elle n'a pas de commande DSKY propre.

## Qui l'appelle

P51, P52, P53 et P54 l'appellent automatiquement après la deuxième marque.

## Ce qu'elle fait

1. Elle calcule l'angle entre les deux corps célestes d'après les données stockées : tables d'étoiles en mémoire du CMC, vecteur de planète saisi sous N88, ou positions du soleil, de la Terre et de la Lune venant des calculs précédents de P52.
2. Elle calcule l'angle entre ces mêmes corps d'après les lignes de visée mesurées par R53.
3. Elle affiche **V06 N05** clignotant : R1 = écart « angle réel − angle mesuré », en degrés.

## Ce que fait l'équipage

| Cas | Action |
|---|---|
| Écart acceptable | **PRO** : le programme appelant continue (P52 : appelle R55) ; P51 : fin des marques |
| Écart trop grand | **V32 E** : retour au programme appelant. Dans P52, le guide donne V50 N25 00014 sans torquer ; l'Exploite DSKY dit de recycler P51 avec V32 E si l'écart dépasse +00070 |

Seuil de référence : le tutoriel Exploite DSKY donne une erreur admise de **+00003** avec le SXT et **+00011** avec le SCT, au-delà de quoi recommencer avec V32 E (soit 0,03° et 0,11° si l'affichage est en centièmes de degré). Pour P51, la même source cite +00070. Ces valeurs sont dans les anciens documents, pas dans le guide.

Format : le guide affiche R1 en XXX.XX (degrés). Les anciens documents indiquent « degrés × 100 » (valeur entière de type 000NN).

## Alarmes et redémarrage

Pas d'alarme propre à R54. P52 et P54 sont protégés contre les redémarrages (voir leurs fiches).

## Programmes et routines liés

**P51, P52, P53, P54** (appelants), **R53** et **R56** (fournissent les marques), **R55** (suite dans P52 si l'écart convient).

*Remarques :*
- Le guide indique que, dans P52, un V32 E à ce stade renvoie à V50 N25 00014 sans torquer les gyros (si l'écart est trop grand). Voir la fiche P52 pour la suite.
- La liste d'AC Electronics nomme R54 « Sighting Mark Display » (affichage de l'écart d'angle), le guide « Sighting Data Display ».
