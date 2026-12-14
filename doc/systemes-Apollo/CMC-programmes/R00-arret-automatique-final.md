# R00, Final Automatic Request Terminate Routine

R00 est la routine où le CMC s'arrête quand un programme se termine ou quand une alarme l'interrompt : elle affiche **V37 clignotant** et attend que l'équipage choisisse le programme suivant. Elle n'a pas de commande DSKY propre : on n'appelle pas R00, on y arrive.

## Affichage

| Affichage | Signification | Réponse |
|---|---|---|
| V37 clignotant, registres vides | « Veuillez sélectionner un programme » | **V37 E nn E** : choisir le programme nn (nn = 00 pour le programme d'attente P00) |

## Comment on y arrive

| Situation | Source |
|---|---|
| Alarme 00210 (IMU éteinte) ou 00220 (orientation inconnue) levée par R02 : après KEY REL et RSET, le CMC passe par R00 | Guide (R02, P20) |
| Programme qui se termine après son dernier affichage : P30, P34 et P35 sortent par R00 après un PRO sur V16 N45 | Guide |
| **V34 E** tapé sur un affichage d'alarme de P32 : le programme est forcé vers R00 | Guide |
| P20 terminé par **V56 E** quand il tourne seul : R00 est sélectionnée | Guide |
| Autres programmes : voir leur fiche (plusieurs s'achèvent par V37 clignotant) | Guide |

Quand l'IMU était éteinte (alarme 00210), c'est dans R00 que l'équipage la met sous tension puis lance **P51** ou **P53** pour l'aligner.

## À savoir

- Ne pas confondre avec **P00** (programme d'attente du CMC) : P00 est un programme sélectionné avec V37 E 00 E, R00 est le point d'arrêt qui affiche V37 clignotant.
- Dans les anciens documents, V37 E 00 E sert à « libérer le DSKY » et revenir en attente après un programme.

## Alarmes et redémarrage

Pas d'alarme propre à R00. Le guide ne donne pas de règle de redémarrage pour R00.

## Programmes et routines liés

**R02** (alarmes 00210 et 00220), **P00**, **P51, P53** (alignement après une IMU éteinte), **V34, V56, V37**.

*Remarques :*
- Le nom exact « Final Automatic Request Terminate » est celui de la liste d'AC Electronics et du guide (qui écrit « ROO » à la place de « R00 »).
- Je n'ai trouvé aucune description plus détaillée de R00 que sa mention dans les tables de DSKY (« demande à l'astronaute de choisir un programme ») et dans les textes des programmes.
