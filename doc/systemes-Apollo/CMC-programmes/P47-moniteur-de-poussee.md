# P47, Thrust Monitor

P47 maintient le vecteur d'état du CSM pendant une poussée **non commandée par le GNCS** et fournit à l'équipage un suivi de la poussée. Exemples : la TLI par le SIVB (dans les versions anciennes, voir remarque), le rapprochement final manuel de l'amarrage par le THC, ou, en cas de panne du SPS pendant l'insertion en orbite lunaire, le moteur de descente ou d'ascension du LM utilisé pour un retour vers la Terre.

Le programme utilise la routine AVERAGEG pour mettre à jour le vecteur d'état.

## Conditions d'emploi

Avant P47, le CMC et l'IMU doivent être en marche et alignés. À la sélection de P47, un peu avant l'heure d'allumage, le programme exécute R02 (contrôle de l'IMU) : le voyant PROG s'allume si l'ISS est éteinte (alarme 00210) ou si l'orientation de l'IMU est inconnue (alarme 00220). Il appelle ensuite R41 (intégration du vecteur d'état) jusqu'à l'instant où AVERAGEG démarre.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 47 E | |
| 2 | V16 N83 clignotant : ΔV acquis sur les trois axes (X, Y, Z, repère de commande, ft/s, unité 0,1). Zéros au début ; rafraîchi toutes les 2 s | Effectuer la poussée. Surveiller la boule FDAI pour éviter le blocage de cardan |
| 3 | Pendant la poussée | Facultatif : V16 N62 E (vitesse, vitesse d'altitude, altitude), V82 E (R30 : apogée, périgée, temps de chute libre), V83 E (R31 : distance, vitesse de rapprochement, theta), V85 E (R34 : distance, vitesse de rapprochement, phi) |
| 4 | Fin de la poussée | PRO. V37 clignote : répondre **immédiatement**, pour arrêter AVERAGEG et éviter l'accumulation d'erreurs de biais des PIPA |

KEY REL rappelle V16 N83 après un autre affichage ; V32 E recycle l'affichage en remettant les registres à zéro.

## Extended verbs utiles

| Verbe | Routine | Affichage |
|---|---|---|
| V82 E | R30 | Apogée, périgée, temps de chute libre |
| V83 E | R31 | Distance, vitesse de rapprochement, theta (angle entre l'horizontale locale et l'axe X du vaisseau) |
| V85 E | R34 | Distance, vitesse de rapprochement, phi (angle entre l'horizontale locale et la ligne de visée du sextant) |

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00205 | Mauvaise lecture d'un PIPA, pendant la poussée | Arrêter la poussée : l'affichage et le vecteur d'état d'AVERAGEG ne sont plus valides. V32 E recycle l'affichage et remet les registres à zéro |
| 00210 | ISS non en marche | Voir R02 |
| 00220 | Orientation de l'IMU inconnue | Voir R02 |

## Redémarrage

Un redémarrage matériel allume le voyant RESTART du DSKY, sans autre effet visible pour l'équipage.

## Programmes et routines liés

- **R02**, **R41**, **R30, R31, R34**, **P15** (TLI), **P20** (rendez-vous, rapprochement final : P79 sort sur P47), **P40, P41** (poussées guidées).

*Remarques :*
- Le guide indique que, depuis les modifications de P15 pour Colossus 3, l'équipage n'a plus besoin de P47 pendant la TLI.
- L'Exploite DSKY présente P47 comme un programme à activer juste avant une poussée SPS en mode manuel, et recommande de vérifier que R1 de N83 concorde avec l'indicateur ΔV/RANGE. Il donne les ΔV en ft/s ×10 et N62 en m/s et km×10.
- Le tutoriel rappelle que le calcul de V37 E 47 E peut être long (COMP ACTY).

## Compléments d'AC Electronics (COLOSSUS 2A)

- Selon AC Electronics, les composantes de N83 sont exprimées dans les axes du véhicule (« body »), alors que le guide indique le repère de commande. À vérifier dans NASSP.
- Dans N62, l'altitude est invalide en orbite lunaire.
- Dans COLOSSUS 2A, P47 s'utilise normalement pendant la phase finale du rendez-vous. Pour une poussée finale automatique sous contrôle du GNCS, le manuel indique de passer par le programme TPI, puis par P40 ou P41.
- L'IMU doit normalement être en marche depuis 15 minutes avant la poussée, et c'est à l'équipage d'éviter le blocage de cardan.
- P47 doit être lancé juste avant la poussée prévue et terminé dès que possible, pour limiter les erreurs de biais et d'AVERAGEG.
