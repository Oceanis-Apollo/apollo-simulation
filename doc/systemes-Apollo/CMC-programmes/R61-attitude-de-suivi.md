# R61, Tracking Attitude Routine

R61 maintient le CSM dans l'attitude voulue pour suivre le LM pendant le rendez-vous. Elle est appelée par **P20** ou par **R52** (positionnement automatique des optiques) : R52 appelle R61 à chaque passage pendant le suivi de rendez-vous (options 0 et 4 de P20).

## Ce qu'elle fait

À une passe sur quatre seulement, R61 extrapole les vecteurs d'état du CSM et du LM à l'instant présent, calcule la ligne de visée du CSM vers le LM et les angles de cardan de l'IMU nécessaires pour garder le CSM bien orienté.

- **Option 0 de P20 :** une attitude préférentielle est tenue pour le suivi au sextant et par VHF (valeurs de N78 pour l'attitude préférentielle : R1 000,00°, R2 −035,00°).
- **Option 4 :** l'attitude est en plus contrainte par R3 de N78 : 000,00° (tête en haut) ou 180,00° (tête en bas).
- **Suivi COAS ou axe X :** N78 vaut R1 000,00°, R2 000,00°, R3 au choix.

R61 compare l'axe de pointage (centre de la zone morte du DAP) à la ligne de visée (option 0), ou les angles de cardan voulus aux angles actuels (option 4), et regarde si un écart dépasse 10°.

- **Aucun écart supérieur à 10° :** R61 calcule la vitesse angulaire de la ligne de visée, la projette sur les axes du RCS et fournit l'entrée correspondante au DAP RCS.
- **Écart supérieur à 10° à la première passe (indicateur V50N18FL positionné) :** R61 appelle **R60** (manœuvre d'attitude).
- **Écart supérieur à 10° aux passes suivantes (indicateur V50N18FL remis à zéro) :** R61 allume le voyant **UPLINK ACTY** mais n'appelle pas R60.

## Ce que fait l'équipage

Selon AC Electronics, UPLINK ACTY s'allume pendant le suivi quand R61 détecte qu'un changement d'angle de cardan de plus de 10° est requis alors que le suivi automatique est désactivé (par exemple l'équipage a sorti la RHC de son cran avec SC CONT sur CMC et la manette de translation THC pas entièrement dans le sens horaire). Si l'équipage veut une manœuvre R60, il tape **V58 E** : cela positionne V50N18FL (en remettant STIKFLAG à zéro) et demande à R61 d'appeler R60.

## Alarmes et redémarrage

Le guide ne donne pas d'alarme propre à R61 ni de règle de redémarrage.

## Routines et programmes liés

**P20** (suivi de rendez-vous), **R52** (optiques), **R60** (manœuvre d'attitude), **R03** (DAP), **V58**.

*Remarques :*
- Dans le manuel AC Electronics, R61 est décrite comme « Tracking Attitude ». Le voyant UPLINK ACTY a le même double rôle : liaison montante et alerte de R61.
- Le guide décrit aussi une routine R61 pour le LM (attitude de suivi préférentielle), distincte de celle-ci.
