# P35, Transfer-phase Midcourse (TPM)

P35 cible une correction à mi-parcours pendant la phase de transfert du rendez-vous, après le TPI de P34. Aucune donnée n'est à saisir : tout est déjà dans le calculateur quand P35 est choisi.

## Entrées (aucune n'est affichée)

| Entrée | Origine |
|---|---|
| Vecteurs d'état du véhicule actif et du véhicule passif | Mis à jour par P20 (option 0 ou 4) |
| Heure d'interception | Calculée par P34 à partir de CENTANG |
| Heure d'allumage de la correction (TPM) | Heure où la solution est demandée (recyclage ou final) plus un délai A, chargé au pad, par l'équipage ou par P27. Valeur nominale de A : 3 minutes |
| NN (nombre de décalages de précision) | Repris de P34 (R1 de N55). Si NN = 0 en P34, P35 fait une intégration conique ; sinon, le même nombre de décalages |

Chaque réponse à V16 N45 (recyclage ou calcul final) définit un nouvel instant d'allumage. Les demandes de solutions préliminaires sont donc inutiles en P35, et l'équipage choisit l'heure de l'allumage en choisissant l'instant de sa demande. Exemple : pour des corrections espacées de 15 minutes, attendre 12 minutes après l'allumage précédent, demander la solution finale (PRO sur V16 N45) et obtenir un allumage 3 minutes plus tard.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 35 E, puis procédures d'initialisation de P20 si P20 ne tourne pas | |
| 2 | V16 N45 clignotant : R1 marques (VHF, optiques) ; R2 temps depuis l'allumage précédent (positif) ; R3 −00001 | Prendre des marques à volonté, pendant tout affichage clignotant. PRO demande le calcul final. Après PRO, R2 devient négatif (temps jusqu'à l'allumage visé) |
| 3 | Calcul : le calculateur extrapole le vecteur cible à l'heure d'interception (conique ou avec décalages), puis calcule le ΔV de Lambert | |
| 4 | V06 N81 clignotant : ΔV de la correction (X, Y, Z) en repère de verticale locale (ft/s) | PRO |
| 5 | V16 N45 clignotant | V06 N59 E pour voir le ΔV en repère de ligne de visée. PRO termine P35 par R00 |

Le vecteur cible (donnée de N52) est consultable par V06 N52 E. P35 se suit d'un allumage par P40 ou P41.

## Restrictions

Si CENTANG était supérieur à 180° en P34, l'angle de transfert entre la position à l'heure de la TPM et le vecteur cible peut tomber entre 165° et 195°. P35 fait alors tourner le vecteur cible dans le plan du véhicule actif, ce qui supprime toute correction hors plan. Dans ce cas, recalculer la manœuvre environ 12 minutes plus tard dans la sphère lunaire : le délai ramène l'angle sous 165°.

Pour MINKEY : les valeurs de réinitialisation de la matrice W deviennent 2000 ft et 2 ft/s.

## Alarmes

Aucune alarme propre à P35 n'est décrite dans le texte.

## Redémarrage

Si un redémarrage survient après la réponse à V16 N45 et avant l'affichage suivant, P35 repart juste après V16 N45. Le délai A étant ajouté à l'heure courante après le point de protection, l'allumage est ciblé un peu plus tard que A après l'heure du redémarrage.

## Programmes et routines liés

- **P34** (avant), **P75** (version LM), **P20** (marques), **P40, P41** (exécution), **R30, R31**.

*Remarques :*
- La table d'entrées du guide est partiellement lisible : le sens du délai A est confirmé par le texte de la note.
- Le texte extrait ne donne aucune alarme pour P35.
- Les anciens documents ne décrivent P35 qu'en titre (« correction de trajectoire »).
