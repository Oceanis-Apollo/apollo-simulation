# P74, LM Transfer Phase Initiation

P74 est la version de P34 pour une manœuvre TPI exécutée par le **LM** (véhicule actif : LM ; véhicule passif : CM). Même fonctionnement que P34 ; voir la fiche P34.

## Quand l'utiliser

Seulement si le radar de rendez-vous du LM est défaillant. Les paramètres de poussée sont transmis par voix au LM. En MINKEY, le LM est mis à jour avec le ΔV calculé par P74 modifié.

## Entrées

Celles de P34 : N37 (heure du TPI), N55 R1 (NN, 00000 en orbite lunaire), R2 (E ; 000,00° = option temps), R3 (CENTANG, 130,00°).

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 74 E, puis initialisation de P20 | |
| 2 | V06 N37 : heure d'allumage TPI | Valider ; PRO |
| 3 | V06 N55 : NN, E, CENTANG | Valider ; PRO |
| 4 | V16 N45 | Marques ; V32 E : préliminaire ; PRO : final |
| 5 | V06 N55 (option temps) ou V06 N37 (option E) avec la valeur calculée | PRO |
| 6 | V06 N58 : altitude du périgée, ΔV(TPI), ΔV(TPF) | PRO |
| 7 | V06 N81 : ΔV (LV) | Noter pour le LM ; PRO |
| 8 | V16 N45 | PRO termine P74. V06 N59 E sur V16 N45 donne le ΔV en repère de ligne de visée |

## Alarme 00611

Si elle survient en P74, le guide recommande de recycler (V32 E), choisir l'option temps (E = 00000) et laisser les autres entrées. L'option temps donne toujours une solution.

## Après la poussée

P76 pour mettre à jour le vecteur d'état du LM.

## Redémarrage

Comme P34 (protégé), à confirmer pour P74.

## Programmes liés

- **P34**, **P72**, **P73**, **P75**, **P76**, **P20**.

*Remarques :*
- Même source limitée que P72.
