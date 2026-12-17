# R23, Backup Rendezvous Tracking Sighting Mark Routine

R23 permet de faire les marques de suivi de rendez-vous avec le **COAS** (viseur collimaté) au lieu du sextant, pendant la navigation de rendez-vous (P20, options 0 et 4). On l'appelle avec **V54 E**. Il s'agit de la R23 du **CSM** ; la R23 du LM est l'acquisition manuelle du radar.

## Conditions

- P20 doit être actif, avec le suivi autorisé (options 0 ou 4). Sinon l'alarme **00406** s'allume.
- Le COAS doit avoir été étalonné en vol (voir R56) avant de s'en servir en rendez-vous.
- Un autre verbe étendu en cours : OPR ERR.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | Mettre le CSM à l'attitude de suivi sur l'axe X : charger N78 R1 et R2 à +000,00° ; si nécessaire V58 E (positionne V50N18FL, remet STIKFLAG à zéro, et fait appeler R60 par R61) | |
| 2 | **V54 E** | |
| 3 | **V06 N94** clignotant : R1 = angle d'arbre équivalent (nominal +00000), R2 = angle de tourillon équivalent (nominal +57470, soit 57,470°) | Charger les valeurs étalonnées (V24 E, comme dans R56), puis **PRO** |
| 4 | **V53 N45** clignotant : « effectuer une marque sur ligne de visée alternative ». N45 : R1 = nombre de marques (VHF à gauche, optiques à droite), R2 = minutes-secondes (TPT), R3 = MCA | Centrer le LM dans le COAS avec la RHC, puis **ENTR** pour marquer |
| 5 | Marque rejetée | **V86 E** dans les 15 s environ, puis refaire la marque |
| 6 | Marque acceptée | Attendre le délai prévu, recentrer le LM, refaire une marque si désiré |
| 7 | Fin de la série | **PRO** : sortie de R23 et retour à l'affichage du programme de ciblage |

N45 R2 et R3 ne sont valables que s'ils ont été calculés par un programme de ciblage.

Les marques sont traitées par **R22** ; une mise à jour excessive donne le V06 N49 prioritaire (PRO incorpore, V32 E rejette).

## Si l'optique principale est utilisable mais pas son entraînement

Si le SXT ou le SCT est optiquement utilisable mais pas son entraînement d'arbre et de tourillon, on peut s'en servir comme instrument de secours : charger N94 avec les angles d'arbre et de tourillon figés (lus au compteur de précision du télescope ou avec N91) et charger N78 avec les valeurs équivalentes de la ligne de visée.

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00406 | R23 appelée alors que le mode rendez-vous de P20 n'est pas actif | Sélectionner P20 avant d'appeler la routine de marque |
| 00205 | Dans la R23 du **LM** : demande d'acquisition manuelle du radar | Ne concerne pas le CSM |

## Redémarrage

Pas de règle propre à R23 dans le guide.

## Programmes et routines liés

**P20**, **R22** (traite les marques), **R21** (équivalent avec le SXT), **R56** (marque COAS pour P53 et P54, et étalonnage du COAS), **R60, R61**, **V54, V58, V86**.

*Remarques :*
- AC Electronics (COLOSSUS 2A) donne aussi V54 comme « demande de la routine de marque de secours R23 » et V86 comme « rejeter la marque de secours ».
- Le guide invite à étalonner le COAS en vol (paragraphes 7.2.2 et 7.2.3, voir la fiche R56).
