# P73, LM Constant Delta Altitude

P73 est la version de P33 pour une manœuvre CDH exécutée par le **LM** (véhicule actif : LM ; véhicule passif : CM). Même fonctionnement que P33 ; voir la fiche P33.

## Quand l'utiliser

Seulement si le radar de rendez-vous du LM est défaillant. Les paramètres de poussée sont transmis par voix au LM.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 73 E, puis initialisation de P20 | |
| 2 | V06 N13 : heure d'allumage de la CDH | Valider (c'est l'heure calculée par P72 si le LM a fait la CSI) ; PRO |
| 3 | V16 N45 : marques, TFI | Marques ; V32 E : préliminaire ; PRO : final |
| 4 | V06 N75, N90 (position et vitesses hors plan), N81 (ΔV de la CDH, LV) | Valider ; noter N90 et N81 pour le LM |
| 5 | V16 N45 | PRO termine P73 |

Dans la séquence MINKEY, le guide précise que P73 inclut la composante hors plan : le LM est mis à jour avec la vitesse hors plan Y-point.

Si P72 n'a pas été terminé (par exemple à cause d'une alarme), charger l'heure du TPI (V25 N37 E) et E (V22 N55 E) au premier V16 N45, comme en P33.

## Alarme 00611

Seule alarme probable, mêmes causes et mêmes remèdes qu'en P33 : routine pré-TPI qui ne trouve pas l'heure du TPI pour l'angle E voulu. Voir la fiche P33 pour la procédure.

## Après la poussée

P76 pour mettre à jour le vecteur d'état du LM.

## Redémarrage

Comme P33 (un redémarrage ne coûte que du temps), à confirmer pour P73.

## Programmes liés

- **P33**, **P72**, **P74**, **P75**, **P76**, **P20**.

*Remarques :*
- Même source limitée que P72 : un paragraphe de renvoi à P33.
