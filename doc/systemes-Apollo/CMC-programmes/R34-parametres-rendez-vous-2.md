# R34, Rendezvous Parameter Display No. 2

R34 calcule et affiche la distance et la vitesse de rapprochement entre le CSM et le LM, ainsi que l'angle phi (φ) : l'angle entre la ligne de visée du sextant (SXT) et le plan horizontal local, référencé à la direction du vol. On l'appelle avec **V85 E**.

## Utilisation

Aucune saisie.

| Étape | Affichage | Action |
|---|---|---|
| 1 | V85 E | |
| 2 | V16 N53 : R1 distance (n. mi.), R2 vitesse de rapprochement (ft/s, ± signe), R3 phi (°) | Surveiller. L'affichage se rafraîchit en boucle |
| 3 | | PRO ou V34 E pour terminer R34 |

Si un autre verbe étendu ou un affichage prioritaire est actif, le voyant OPR ERR s'allume et R34 ne démarre pas.

## Différence avec R31

| | R31 (V83, N54) | R34 (V85, N53) |
|---|---|---|
| Angle | Thêta : axe X du CSM / horizontale locale | Phi : ligne de visée du sextant / horizontale locale |

Dans les deux cas, l'équipage ne saisit rien.

## Redémarrage et alarmes

Le guide n'indique ni alarme ni règle de redémarrage propres à R34.

## Routines liées

**R31, R30, P47** (V85 est utilisable pendant le moniteur de poussée), **P20**.

*Remarques :*
- Même présentation d'unités que pour R31 (n. mi. et ft/s dans le guide, valeurs mises à l'échelle dans l'Exploite DSKY).
