# R33, CMC/LGC Clock Synchronization

R33 est la routine de **synchronisation des horloges** du CMC et du calculateur du LM (LGC), dans la liste d'AC Electronics (« CMC/LGC Clock Synchronization » côté CMC, « LGC/CMC Clock Synchronization » côté LM).

## Ce que disent les sources

- **AC Electronics** (COLOSSUS 2A) : R33 apparaît seulement dans la liste des routines, avec ce titre. Pas de description, pas d'affichage.
- **Guide E-2448** (COLOSSUS 3) : R33 n'est jamais nommée. Le guide décrit en revanche le verbe étendu **V55**, « incrémenter ou décrémenter l'heure du CMC (GET) », identique pour le CMC et le LGC.

Je suppose (sans source explicite) que la routine en question est celle que déclenche V55, mais je ne peux pas le confirmer.

## V55 : corriger l'heure du CMC

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V55 E** (un autre verbe étendu en cours : OPR ERR) | |
| 2 | **V21 N24** clignotant : registres vides, pour le décalage à charger. R1 = heures, R2 = minutes, R3 = secondes | Charger l'incrément (positif) ou le décrément (négatif) |
| 3 | Pour renoncer | **V34 E** ou **V33 E** |
| 4 | Pour vérifier l'heure | **V16 N65 E** : GET en heures, minutes, secondes |

Le tutoriel NASSP (anciens documents) donne la procédure pour recaler l'horloge du CMC sur le MISSION TIMER : lire V16 N65, noter les différences avec le MISSION TIMER, puis V55 E et charger les différences (V25 E pour les trois registres), et revérifier avec V16 N65.

## Limites

- Format de N24 : le guide donne ±ooxxx (heures), ±oooxx (minutes), ±oxx.xx (secondes) ; l'ancien document note les secondes +SS.sss. À vérifier en jeu.
- Pas d'alarme, de redémarrage ni d'organigramme connus pour R33 elle-même.

## Programmes et routines liés

**V55** (correction de l'heure), **V16 N65** (affichage du GET), **N24**.

*Remarques :*
- Cette fiche est volontairement courte : les sources ne décrivent pas R33 en tant que routine. Le lien avec V55 est mon hypothèse, signalée comme telle.
