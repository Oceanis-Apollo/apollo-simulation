# P03, Optical Verification of Gyro Compassing

P03 vérifie par une mesure optique l'alignement de la plateforme pendant le gyrocompassage, avant le lancement. L'équipage vise deux cibles dont l'azimut et l'élévation sont connus avec les optiques d'Apollo. Le CMC calcule deux vecteurs de visée et les compare aux vecteurs voulus, ce qui révèle l'erreur d'azimut. Il peut ensuite calculer la rotation qui ramènerait la plateforme dans l'orientation voulue.

Le guide précise que cette procédure a été conçue pour des essais et que l'équipage ne l'exécute pas normalement.

## Avant de l'appeler

- L'IMU gyrocompasse en continu depuis au moins 45 minutes, pour que les résultats soient précis.
- L'interrupteur OPT ZERO est mis sur ZERO pendant 15 secondes, puis remis sur OFF.

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| 1. Appel | | V65 E | Le mode majeur passe à 03. P03 ne s'appelle pas avec V37. |
| Première cible | V06 N41 clignotant : azimut en R1 (degrés), élévation en R2 (degrés), numéro de cible 00001 en R3 | Pour corriger les données, V24 E puis charger les nouvelles valeurs. Quand elles sont correctes, PRO | |
| Seconde cible | V06 N41 clignotant : azimut en R1, élévation en R2, numéro de cible 00002 en R3 | Même démarche. Quand les données sont correctes, mettre OPT MODE sur CMC, puis PRO | Les données d'azimut et d'élévation de chaque cible sont converties en un vecteur de visée voulu, T1 et T2, dans les axes de plateforme voulus. Le CMC calcule les angles d'arbre et de trunnion pour pointer automatiquement les optiques sur la cible 1. |
| Visée 1 | V51 clignotant | Mettre OPT MODE sur MAN, puis appuyer sur MARK quand la cible est centrée | |
| Fin de marque | V50 N25 clignotant, R1 = 00016 | MARK REJECT pour rejeter : le programme revient au V51 avec le même V50 N25 ; PRO pour accepter, puis OPT MODE sur CMC | Quand OPT MODE repasse sur CMC, le CMC calcule les angles pour pointer sur la cible 2. |
| Visée 2 | | Répéter la visée pour la cible 2 | |
| Résultat | V06 N93 : angles de couple d'impulsions pour les axes X, Y et Z, en degrés, en R1, R2 et R3 | PRO pour réduire l'erreur d'azimut à zéro, après avoir chargé R1 et R2 à zéro. V34 E pour terminer la vérification | À partir des marques, le CMC calcule les vecteurs de visée T1' et T2' dans les axes réels de la plateforme. Avec T1 et T2, il en déduit la rotation nécessaire. |

*Remarques :*
- Le guide indique de charger R1 et R2 à zéro avant PRO pour réduire l'erreur d'azimut. Il ne dit pas pourquoi seuls ces deux registres sont mis à zéro, ni quel axe correspond à l'azimut : à confirmer.
- Le guide ne décrit pas d'alarmes ni de règle de redémarrage pour P03 dans le texte extrait. À compléter après lecture des pages en image.

## Programmes et verbes liés

- **P02 :** gyrocompassage vérifié par P03.
- **V65 :** appel de P03.
- **V24 :** chargement de deux composantes à la fois, ici l'azimut et l'élévation de la cible.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics, rattachées aux routines d'alignement optique avant lancement ; le programme précis n'est pas indiqué et la source ne donne pas de consigne de correction.

- 01600 : débordement dans le test de dérive (pré-alignement optique).
- 01601 : mauvais couple de l'IMU (pré-alignement optique).
- 01602 : mauvaises optiques pendant la vérification (alignement optique).
