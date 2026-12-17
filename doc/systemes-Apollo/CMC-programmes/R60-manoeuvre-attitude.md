# R60, Attitude Maneuver Routine

R60 oriente le vaisseau dans l'attitude demandée par le programme qui l'appelle. L'équipage choisit de faire la manœuvre **automatiquement** (jets du RCS commandés par le CMC) ou **manuellement** (manette de rotation RHC, en surveillant la FDAI).

R60 n'a pas de commande DSKY propre : elle est appelée par d'autres programmes ou routines.

## Qui l'appelle

- **R62** (V49 E : manœuvre définie par l'équipage) et **R63** (V89 E : attitude finale de rendez-vous), depuis P00 ;
- **R61** (attitude de suivi de P20) ;
- **P40** et **P41** pour l'attitude de poussée (affichage V50 N18) ;
- **P20** (par l'intermédiaire de R61).

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V50 N18 clignotant : « effectuer la manœuvre automatique ». N18 donne les angles de cardan voulus (R1 OGA, R2 IGA, R3 MGA, en °, sur la boule de la FDAI) | Placer **SC CONT sur CMC** et **CMC MODE sur AUTO**, puis PRO |
| 2 | V06 N18 fixe pendant la manœuvre | Surveiller la boule FDAI et les aiguilles d'erreur d'attitude |
| 3 | Fin de la manœuvre, ou RHC sortie de son cran : V50 N18 clignotant revient | Si l'attitude atteinte et les angles affichés concordent dans la zone morte : ENTR. Sinon : PRO pour relancer la manœuvre automatique, ou corriger à la manette RHC |

La vitesse de manœuvre est celle choisie lors de la dernière exécution de **R03**. Pour une manœuvre automatique, R03 doit avoir été exécuté et le DAP activé selon les procédures (V46 E, voir la fiche R03).

## Blocage de cardan

- Le voyant GIMBAL LOCK s'allume quand l'angle de cardan moyen dépasse 70°. Si la manœuvre s'en approche, l'équipage reprend la main avec la RHC et la termine à la main.
- À ±75° d'angle de cardan moyen pendant une manœuvre automatique, le DAP RCS termine la manœuvre et maintient l'attitude (les indicateurs STIKFLAG et HOLDFLAG sont modifiés). Il faut alors terminer à la main.
- STIKFLAG est aussi positionné quand l'équipage sort la RHC de son cran. Pour permettre le suivi ensuite (par exemple en P20), taper **V58 E** pour remettre STIKFLAG à zéro.

## Sortir de R60

| Commande | Effet |
|---|---|
| ENTR | R60 se termine ; l'appelant reprend la main (avec R62, retour à P00) |
| V34 E | Termine R60 et retourne à P00 |
| PRO sur V50 N18 | Relance la manœuvre automatique |

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 01301 | Argument d'arc sinus ou arc cosinus trop grand pendant R60 (cas décrit pour P40) | Après vérification de l'alarme, réaliser P52 pour réaligner l'IMU, puis resélectionner P40 |
| 00401 | Les angles de cardan voulus conduisent à un blocage de cardan | Voir les fiches P20 et P23 |

## Redémarrage

Un redémarrage matériel ou logiciel pendant une manœuvre automatique termine R60. L'équipage récupère en tapant PRO sur le V50 N18 clignotant qui revient après le redémarrage (indication du guide pour P40).

## Routines et programmes liés

**R03** (vitesse de manœuvre, zone morte), **R61, R62, R63** (appellent R60), **P40, P41**, **P20**, **V46** (activation du DAP), **V58**.

*Remarques :*
- Les affichages N18 et N22 du guide ne sont pas dans la table principale lisible ; je me suis appuyé sur le texte du guide pour P00 et pour P20.
- Le manuel AC Electronics (COLOSSUS 2A) donne N18 comme « angles de la boule FDAI de la manœuvre automatique voulue ».
