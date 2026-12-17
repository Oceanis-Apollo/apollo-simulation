# P75, LM Transfer Phase Midcourse

P75 est la version de P35 pour une correction à mi-parcours exécutée par le **LM** (véhicule actif : LM ; véhicule passif : CM). Même fonctionnement que P35 ; voir la fiche P35.

## Quand l'utiliser

Seulement si le radar de rendez-vous du LM est défaillant. Les paramètres de poussée sont transmis par voix au LM. En MINKEY, le LM est mis à jour avec le ΔV de P75 modifié après chacune des corrections MCC1 et MCC2.

## Entrées (aucune n'est affichée)

Les vecteurs d'état mis à jour par P20, l'heure d'interception calculée par P74, l'heure d'allumage (heure de la demande plus un délai A, 3 minutes en nominal) et NN repris de P74.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 75 E (P20 lancé si besoin) | |
| 2 | V16 N45 : marques, R2 temps depuis l'allumage précédent | Marques à volonté. PRO : calcul final, qui fixe l'heure d'allumage à l'heure actuelle plus A |
| 3 | V06 N81 : ΔV de la correction (LV) | Noter pour le LM ; PRO |
| 4 | V16 N45 | V06 N59 E : ΔV en ligne de visée. PRO termine P75 |

Comme en P35, tout recyclage ou calcul final définit un nouvel instant d'allumage : les solutions préliminaires sont inutiles.

## Restriction

Comme P35 : si l'angle de transfert est entre 165° et 195°, le vecteur cible est tourné dans le plan du véhicule actif et la correction hors plan est perdue. Recalculer environ 12 minutes plus tard.

## Après la poussée

P76 pour mettre à jour le vecteur d'état du LM.

## Redémarrage

Comme P35 (un redémarrage décale l'allumage de A), à confirmer pour P75.

## Programmes liés

- **P35**, **P72**, **P73**, **P74**, **P76**, **P20**.

*Remarques :*
- Même source limitée que P72.
