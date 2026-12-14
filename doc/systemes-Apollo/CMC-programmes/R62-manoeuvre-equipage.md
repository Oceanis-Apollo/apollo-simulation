# R62, Crew-Defined Maneuver Routine

R62 permet à l'équipage de définir une manœuvre d'attitude contrôlée par le GNC : il donne les angles de cardan voulus, et R62 appelle R60 pour l'exécuter. On l'appelle avec **V49 E**, uniquement depuis **P00**. Les vitesses de manœuvre et les zones mortes sont celles choisies lors de la dernière exécution de **R03**.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V49 E (depuis P00, sans autre verbe étendu, affichage de marque ou affichage prioritaire actif) | |
| 2 | V06 N22 clignotant : angles de cardan finaux d'une manœuvre voulue, au centième de degré (R1 extérieur OGA, R2 intérieur IGA, R3 moyen MGA) | PRO si les angles conviennent. Pour les changer : V2x E (V21, V22 ou V23 pour un registre, V25 pour les trois), charger OGA, IGA, MGA dans R1, R2, R3, puis PRO |
| 3 | R62 positionne un indicateur pour une manœuvre à trois axes d'orientation inertielle, puis appelle **R60** : V50 N18 clignotant | Voir la fiche R60 (SC CONT sur CMC, CMC MODE sur AUTO, PRO) |
| 4 | Fin de la manœuvre | ENTR (ou V34 E) : R62 se termine et P00 revient |

Si P00 n'est pas actif, ou si un autre verbe étendu est en cours, le voyant OPR ERR s'allume et R62 ne démarre pas.

## À savoir

- Les angles de N22 sont des angles de cardan : il faut vérifier qu'ils n'amènent pas près du blocage de cardan.
- L'exemple du tutoriel NASSP montre V49 E suivi de V06 N22, où les angles proposés sont les angles actuels de l'orientation inertielle dans la REFSMMAT, à modifier selon la manœuvre voulue.

## Alarmes et redémarrage

Le guide ne donne pas d'alarme propre à R62. Pour le redémarrage, P00 est protégé contre les redémarrages ; une manœuvre R60 en cours est terminée (voir la fiche R60).

## Routines et programmes liés

**P00** (point de départ), **R60** (exécute la manœuvre), **R03** (vitesse, zone morte), **R63** (autre routine qui calcule des angles de cardan pour une attitude voulue).

*Remarques :*
- Le tutoriel NASSP présente V49 pour orienter le vaisseau vers un corps céleste ou une orientation inertielle, en passant d'abord par V48 puis V46.
