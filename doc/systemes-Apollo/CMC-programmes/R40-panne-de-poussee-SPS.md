# R40, SPS Thrust Fail Routine

R40 réagit à une poussée trop faible du moteur SPS pendant un allumage guidé par le CMC. P40 la sélectionne automatiquement dès que le calculateur détecte une poussée faible. Elle affiche **V97 N40 clignotant** (le verbe 97 est « effectuer la procédure de panne moteur ») et demande une décision à l'équipage.

Le noun N40 affiche : R1 temps depuis l'allumage ou la coupure (minutes:secondes), R2 vitesse à gagner (ft/s), R3 ΔV accumulé (ft/s).

## Ce que l'équipage peut faire

| Réponse | Effet |
|---|---|
| **PRO** | Le moteur est revenu à pleine puissance : la poussée continue. Pour une poussée manuelle, placer d'abord l'interrupteur DIRECT THRUST sur ON, puis PRO |
| **ENTR** | Arrêter la poussée pour tenter un rallumage ou finir aux RCS. P40 reprend la main : R1 du temps avant allumage (TFI) est mis à 59 min 59 s, et le V99 clignotant revient environ 2,5 s plus tard, comme pour un allumage tardif. PRO déclenche alors l'allumage immédiat |
| **V34 E** | Terminer la poussée définitivement. Quand un nouveau programme est choisi, mettre les interrupteurs ΔV THRUST A et B sur OFF |

L'équipage peut aussi décider de basculer tout de suite la poussée sous le contrôle du SCS.

## Ce que le guide ne dit pas

Le seuil de poussée considéré comme « faible » n'est pas précisé dans le texte lu. Le guide indique seulement que R40 est lancée « quand une poussée faible est détectée ».

## Alarmes

Aucune alarme propre à R40 n'est citée dans le guide. Le code 00205 (mauvaise lecture d'une PIPA) peut survenir pendant la poussée : voir la fiche P40.

## Redémarrage

Le guide ne donne pas de règle de redémarrage propre à R40. Pour P40, voir la fiche correspondante.

## Programmes et routines liés

**P40** (appelle R40), **R41** (intégration du vecteur d'état), **R60** (manœuvre d'attitude).

*Remarques :*
- Le guide décrit aussi une routine R40 pour le LM (DPS/APS), distincte de celle-ci.
- Le tableau des réponses vient du texte du guide ; les autres sources lues (Exploite DSKY, carte COLOSSUS, tutoriels NASSP) ne détaillent pas R40.
