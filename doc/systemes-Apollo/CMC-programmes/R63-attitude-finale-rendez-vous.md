# R63, Rendezvous Final-Attitude Routine

R63 calcule les angles de cardan finaux d'une manœuvre d'attitude pour orienter le CSM dans une direction voulue par rapport au LM (par exemple l'axe +X pointé sur le LM). Elle appelle ensuite **R60** pour exécuter la manœuvre sous contrôle du GNC. On l'appelle avec **V89 E**, uniquement depuis **P00**.

## Conditions

- R03 (V48 E) doit avoir été exécuté avant R63 pour une manœuvre automatique.
- CMC MODE sur AUTO ; mettre SC CONT sur CMC avant d'appeler R63 fait gagner du temps.
- L'IMU doit être en marche et alignée : R02 s'exécute au début.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V89 E | |
| 2 | V06 N78 clignotant : R1 gamma = 0, R2 rho = 0 (axe de suivi voulu, par défaut), R3 vide | PRO si l'axe par défaut convient. Pour un autre axe : V24 E, charger R1 et R2, puis PRO |
| 3 | R63 extrapole les vecteurs d'état du CSM et du LM à l'heure présente plus 1 minute, calcule l'attitude voulue du CSM, puis les angles de cardan | |
| 4 | V06 N18 clignotant : angles de cardan calculés | PRO si les angles conviennent : R60 est appelée (V50 N18 clignotant, voir la fiche R60). V32 E pour recycler R63 plus tard. V34 E pour terminer et revenir à P00 |
| 5 | Fin de la manœuvre dans R60 | R63 revient puis sort vers P00 |

## Refus et alarmes

| Cas | Effet |
|---|---|
| Programme actif autre que P00, ou autre verbe étendu, affichage de marque ou affichage prioritaire actif | Voyant OPR ERR |
| 00210 | IMU non en fonctionnement au début de R63 : la mettre sous tension avant de sélectionner R63 |
| 00220 | IMU non alignée sur une orientation connue du CMC : réaliser P51 avant R63 |
| 20430 | Vecteur d'état sous la surface (ou dépassement de calcul pendant l'extrapolation) : mauvais vecteur d'état ou mauvais paramètres d'éphéméride, entre autres |

## Redémarrage

P00 est protégé contre les redémarrages. Le guide ne donne pas de règle propre à R63.

## Routines et programmes liés

**P00** (point de départ), **R60** (manœuvre), **R02** (contrôle de l'IMU), **R03**, **R62** (angles voulus saisis par l'équipage).

*Remarques :*
- **Différence entre versions :** dans le manuel AC Electronics (COLOSSUS 2A), R63 utilise un code d'option 00003 pour choisir l'attitude de suivi : 1 = préférentielle, 2 = axe +X. Dans le guide (COLOSSUS 3), c'est N78 avec gamma et rho. Je ne sais pas laquelle des deux s'affiche dans NASSP.
- Le guide précise que le chargement des angles de N78 pour l'axe voulu se fait avec V24 E.
