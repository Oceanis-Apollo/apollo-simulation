# P77, Impulsive ΔV

P77 informe le CMC que le CM a changé d'orbite par une poussée **non surveillée par AVERAGEG**. Le CMC met à jour son vecteur d'état du CM d'après les paramètres de cette poussée. Il sert après chaque manœuvre de ce type, pour que le calculateur connaisse la nouvelle orbite.

## Entrées

| Entrée | Affichage | Contenu |
|---|---|---|
| 1 | V06 N33 | Heure d'allumage de la manœuvre du CM (GET). L'heure affichée est celle de la dernière manœuvre ciblée |
| 2 | V06 N81 | ΔV impulsionnel (X, Y, Z, ft/s) en repère de verticale locale (LV) |

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 77 E | |
| 2 | V06 N33 clignotant : heure d'allumage | PRO si c'est l'heure où le CM a fait la manœuvre. Sinon V25 E, charger l'heure correcte, puis PRO |
| 3 | V06 N81 clignotant : composantes du ΔV | PRO si correctes. Sinon V2x E, charger les valeurs correctes, puis PRO |
| 4 | Fin | Le vecteur d'état du CM est mis à jour. Le programme se termine par R00 ; V37 clignote : taper par exemple 20 E pour appeler P20 |

## Consignes

- Appeler P77 le plus près possible de la manœuvre. **Aucune marque ne doit être prise** entre la manœuvre du CM et P77, pour que le vecteur d'état du CM reste valide pour la navigation de P20.
- Après P77 et un nouveau programme, R30 (V82) affiche les nouveaux paramètres orbitaux du CM.

## Redémarrage

P77 est protégé contre les redémarrages.

## Programmes et routines liés

- **P20** (navigation), **P76** (équivalent pour le LM), **P30, P40, P41** (poussées), **R30** (V82).

*Remarques :*
- Le texte du guide ne précise pas quelles manœuvres exactes ne sont pas intégrées par AVERAGEG ; je n'ai donc pas cité d'exemple. Dans la version LGC, P77 joue le même rôle pour les manœuvres du LM.
