# V82, V83, V85, V89, V90, V91, V96, Verbes étendus : affichages, routines et arrêt de l'intégration

Verbes étendus qui appellent une routine d'affichage ou de manœuvre (V82, V83, V85, V89, V90), qui contrôlent la mémoire fixe (V91) ou qui arrêtent l'intégration du vecteur d'état (V96). Les règles communes à tous les verbes étendus (verrou, OPR ERR, redémarrage) sont dans la fiche **V-IMU-et-optiques**.

## Résumé

| Verbe | Routine | Rôle | Affichage principal | Fiche |
|---|---|---|---|---|
| **V82** | R30 | Paramètres orbitaux : apogée, périgée, temps de chute libre | V16 N44 | R30 |
| **V83** | R31 | Paramètres de rendez-vous n°1 : distance, vitesse de rapprochement, thêta | V16 N54 | R31 |
| **V85** | R34 | Paramètres de rendez-vous n°2 : distance, vitesse de rapprochement, phi | V16 N53 | R34 |
| **V89** | R63 | Attitude finale de rendez-vous (axe de suivi sur le LM) | V06 N78, puis V06 N18 | R63 |
| **V90** | R36 | Écart hors plan de rendez-vous | V06 N16, puis V06 N96 (guide) | R36 |
| **V91** | aucune | Somme de contrôle de chaque banque de la mémoire fixe | V05 N01 | ci-dessous |
| **V96** | aucune | Arrêter l'intégration et passer en P00 | aucun | ci-dessous |

## Règle de refus commune

Le guide donne la même règle pour V82, V83, V85 et V90 : si le verrou des verbes étendus est déjà posé par un verbe étendu en cours, le verbe n'est pas pris en compte et le voyant **OPR ERR** s'allume. Chacun de ces verbes pose ce verrou à son tour. Pour V89 et V91, la condition est plus stricte :

| Verbe | Conditions d'acceptation |
|---|---|
| V82, V83, V85, V90 | Aucun autre verbe étendu en cours |
| V89, V91 | Aucun autre verbe étendu en cours, **et** P00 actif ou démarrage à froid (programme majeur vide). Sinon OPR ERR |


## V82, paramètres orbitaux (R30)

- **V82 E** lance R30. Pendant une poussée (AVERAGEG en marche), aucune saisie. En vol libre, deux réponses : le code du véhicule (V04 N12, 00001 = CM) puis l'heure de validité (V06 N16, zéros = heure présente).
- Résultats : V16 N44 (apogée, périgée, temps de chute libre), N32 E (temps jusqu'au périgée) et N50 E (erreur de point d'impact).
- V32 E recycle ; PRO termine.
- Pendant P40, taper PRO pour terminer R30 avant l'heure de coupure, pour laisser apparaître les affichages de P40.

Détail complet : fiche **R30**.

## V83 et V85, paramètres de rendez-vous (R31 et R34)

| | V83 (R31) | V85 (R34) |
|---|---|---|
| Affichage | V16 N54 | V16 N53 |
| R1 | Distance (n. mi.) | Distance (n. mi.) |
| R2 | Vitesse de rapprochement (ft/s) | Vitesse de rapprochement (ft/s) |
| R3 | Thêta : axe X du CSM / horizon local | Phi : ligne de visée du sextant / horizon local |

Aucune saisie. PRO ou V34 E termine. R31 sert aussi à la phase finale du rendez-vous (P79) ; V83 et V85 sont utilisables pendant le moniteur de poussée P47. Détail : fiches **R31**, **R34**.

## V89, attitude finale de rendez-vous (R63)

- **V89 E**, depuis P00 ou un démarrage à froid uniquement.
- V06 N78 clignotant : gamma et rho (0, 0 = axe +X sur le LM, par défaut). PRO, ou V24 E pour changer, puis PRO.
- V06 N18 clignotant : angles de cardan calculés. PRO appelle R60, qui affiche V50 N18 pour la manœuvre.
- Avant : V48 E (R03) et CMC MODE sur AUTO.
- Alarmes de R63 : 00210 (IMU éteinte), 00220 (IMU non alignée), 20430 (vecteur d'état sous la surface).

Détail : fiche **R63**. Version AC Electronics différente (code d'option au lieu de N78) : voir cette fiche.

## V90, écart hors plan (R36)

- **V90 E** : V06 N16 clignotant (heure de calcul, PRO ou V25 E pour la changer), puis le résultat hors plan (N96 dans le guide, N90 dans d'autres documents).
- R36 n'est pas protégée contre les redémarrages. Ne pas l'appeler pendant qu'AVERAGEG tourne.

Détail : fiche **R36**.

## V91, somme de contrôle de la mémoire fixe

**À quoi ça sert.** V91 est un moyen de contrôle de la mémoire fixe : il affiche, banque par banque (numérotées en octal de 00 à 43), la somme des bits de la banque.

**Conditions.** P00 actif (V37 E 00 E) ou démarrage à froid, et aucun autre verbe étendu en cours. Sinon OPR ERR.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V91 E** | Après quelques secondes de calcul (COMP ACTY allumé) |
| 2 | **V05 N01** clignotant : R1 = somme calculée des bits de la banque, R2 = numéro de la banque, R3 = « bugger word » (mot de correction placé en fin de banque) | Vérifier que R1 = R2 en valeur absolue |
| 3 | | PRO pour passer à la banque suivante (guide). La carte COLOSSUS donne aussi E ou V33 E |
| 4 | Dernière banque : 43 | Après la banque 43, l'affichage repart de 00 (carte COLOSSUS) |
| 5 | | **V34 E** pour terminer |

**Interpréter.** Selon la carte COLOSSUS, la somme de contrôle est en général le numéro de la banque, ou son complément à sept quand ce n'est pas possible (exemple de la carte : banque 00006, somme 77771). La carte donne comme critère R1 = R2 ou R1 + R2 = 77777 ; le guide donne |R1| = |R2|.

Si les valeurs de R1 et R2 diffèrent, il y a une erreur dans la banque : le guide demande de cesser d'utiliser le CMC en attendant les instructions du sol.

## V96, arrêter l'intégration

**V96 E** met fin à l'activité en cours et lance le programme d'attente **P00**, avec l'intégration du vecteur d'état inhibée.

Dans le guide :
- V96 positionne QUITFLAG : l'extrapolation s'arrête à la fin du pas de temps en cours.
- P00 reste en attente jusqu'à ce que l'équipage resélectionne un programme avec V37 E nn E.
- Le guide dit que l'extrapolation reprend quand l'équipage resélectionne P00 avec V37 E 00 E.
- V96 termine aussi P20 définitivement (comme V56, V37 E 00 E, V37 E 06 E, V37 E 22 E).

**Quand l'utiliser (exemple du guide) :** si P37 ne converge pas, terminer l'intégration par V96 E, puis rentrer dans le programme avec une heure d'allumage plus tôt ou d'autres paramètres.

**Risque.** Le guide signale qu'en P20, après un V96, la synchronisation des vecteurs d'état CSM et LM peut être perdue, et la matrice W devenir invalide : la réinitialiser (V93 E) avant de reprendre la navigation.

| Version | Reprise de l'intégration après V96 |
|---|---|
| Guide E-2448 (COLOSSUS 3) | Resélection de P00 |
| AC Electronics (COLOSSUS 2A) | Sélection de n'importe quel programme ou verbe étendu ; P00 reprend l'intégration quand il est resélectionné. AC prévient que V96 peut fausser la synchronisation de la matrice W et du vecteur d'état |

## Alarmes

| Cas | Effet |
|---|---|
| Verbe étendu déjà actif | OPR ERR, le verbe n'est pas pris en compte |
| V89 ou V91 hors de P00 et hors démarrage à froid | OPR ERR |
| 00210, 00220, 20430 | Alarmes de R63 (V89) : voir la fiche R63 |

Les alarmes propres à R30, R31, R34, R36 sont dans leurs fiches.

## Programmes et routines liés

**P00** (point de départ de V89 et V91, cible de V96), **P20, P37, P40, P47, P79**, **R30, R31, R34, R36, R63, R60, R03**, **V93, V34, V37**.

*Remarques :*
- **N96 ou N90 pour V90 :** voir la fiche R36. Je n'ai pas tranché.
- **V91 et le passage à la banque suivante :** le guide donne PRO, la carte COLOSSUS donne E ou V33 E. Je n'ai pas vérifié lequel NASSP accepte.
- **V91, nombre de banques :** guide et carte donnent 43 (octal) comme dernière banque, soit 36 banques (carte : 36 blocs).
- **V96 :** le guide et AC Electronics ne disent pas la même chose pour la reprise ; voir le tableau. À tester dans NASSP.
