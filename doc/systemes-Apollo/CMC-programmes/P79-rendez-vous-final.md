# P79, Final Rendezvous

P79 s'utilise après la dernière manœuvre de poussée du rendez-vous (après P35) pour orienter l'axe +X du CSM vers le LM, puis lancer la routine R31, qui affiche la distance, la vitesse de rapprochement et l'angle theta toutes les 2 secondes.

## Deux manières d'obtenir la même phase finale

- **P79** (V37 E 79 E, ou appelé automatiquement en fin de séquence MINKEY) : charge automatiquement R2 de N78 avec la valeur de suivi de l'axe +X, puis demande la manœuvre.
- **Manuellement** : charger 000,00° dans R2 de N78, puis resélectionner P20 (V37 E 20 E).

P79 sélectionne l'option 4 de P20 : ne pas l'utiliser si l'on veut une rotation non contrainte autour du vecteur de pointage.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 79 E (ou fin de la séquence MINKEY) | P20 démarre s'il ne tourne pas |
| 2 | V50 N18 clignotant : « effectuer la manœuvre automatique vers l'attitude de suivi » (axe +X sur le LM) | PRO pour la manœuvre automatique (R60, voir la fiche P20) |
| 3 | Manœuvre terminée : P79 passe automatiquement à R31 | Pour une reprise manuelle (P20 réselectionné), taper V83 E |
| 4 | V16 N54 : R1 distance (n. mi.), R2 vitesse de rapprochement (ft/s), R3 theta (°), rafraîchis toutes les 2 s | Surveiller l'approche |
| 5 | PRO pour terminer R31 | V37 E 47 E pour appeler P47 (moniteur de poussée) et suivre le rapprochement manuel final, ou V37 E 00 E |

En fin de séquence MINKEY, après PRO, V37 clignote pour demander un nouveau programme (P00 ou P47).

## Notes d'emploi

- **N78 :** P79 ne remet pas R1 de N78 à zéro. Si une valeur non nulle y a été chargée à la main, la corriger pour P79.
- **REFSMMAT :** si P79 est sélectionné alors que le drapeau REFSMMAT est à zéro (orientation de l'IMU inconnue), le numéro de programme apparaît mais le programme ne fonctionne pas.
- **P47 pendant P20 :** appeler P47 pendant P20 modifie R1 et R2 de N78 : à recharger à la main avant de reprendre un suivi par P20.
- **Entrée dans P20 déjà actif :** si P20 est temporairement terminé ou tourne en arrière-plan, V37 E 20 E le relance après les affichages d'initialisation (N06, N78, N79).
- Une entrée ultérieure à un point de reprise de MINKEY donnerait un suivi de l'axe +X, car R2 de N78 reste réglé à zéro.
- Les marques ne sont pas incorporées pendant P79.

## Alarmes

Aucune alarme propre à P79 ; celles de P20 s'appliquent (00116, 00120, 00121, 00210, 00220, 00401 : voir la fiche P20).

## Redémarrage

Le texte extrait ne donne pas de règle de redémarrage propre à P79.

## Programmes et routines liés

- **P20** (suivi, options 0 et 4), **P35** (avant), **P47** (après), **R31** (affichage des paramètres de rendez-vous), **R60** (manœuvre d'attitude), **R61** (attitude de suivi).

*Remarques :*
- Le guide consacre à P79 un seul paragraphe de renvoi ; la description vient de la section « phase finale » de P20 et de la partie sur MINKEY.
- Les anciens documents (Exploite DSKY) ne décrivent pas P79 ; le V83 de la carte COLOSSUS renvoie à R31.
