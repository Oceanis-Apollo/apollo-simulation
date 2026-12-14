# P30, External ΔV

P30 prépare une manœuvre de ΔV externe : l'équipage fournit l'heure d'allumage et le vecteur variation de vitesse, exprimé en coordonnées de verticale locale, et le programme les stocke pour P40 ou P41. Il initialise certains registres de ces programmes de poussée et affiche les paramètres liés à la manœuvre : apogée et périgée de l'orbite résultante, module du ΔV, temps avant allumage et angle de cardan moyen.

P30 est un programme de ciblage. Il ne commande aucune poussée : il prépare P40 (moteur SPS) ou P41 (RCS), qui exécutent la manœuvre.

Deux emplois sont prévus :
- avec un ΔV et une heure d'allumage envoyés par la Terre en liaison montante (P27), par exemple pour une manœuvre de changement de plan calculée par R36 ;
- avec une entrée en coordonnées de verticale locale venant de toute autre source (calcul de bord, fiche de manœuvre lue par la Terre).

Le guide signale que P30 servait autrefois à déterminer les paramètres orbitaux, en particulier pendant la croisière translunaire et le retour. V82 a remplacé cette fonction.

## Avant de l'appeler

- Pour une manœuvre envoyée par la Terre, l'heure d'allumage et le vecteur ΔV ont été transmis par P27 ou obtenus d'une autre source, et la fiche de manœuvre (PAD) a été lue à voix haute depuis le sol en même temps.
- L'ISS n'a pas besoin d'être en marche ni alignée pour que P30 aille jusqu'au bout. En revanche, elle doit l'être avant la poussée (voir plus bas).
- Pendant un rendez-vous, le mode rendez-vous de P20 peut continuer à tourner, et on peut y incorporer des marques pendant les deux premiers affichages clignotants.
- Si la manœuvre est ciblée depuis le sol, appeler P30 assez tôt pour que la Terre puisse confirmer les paramètres affichés.
- Après P30, ne pas choisir d'autre programme de ciblage P3x ou P7x ni P23 avant la poussée, car ils utilisent les mêmes zones de mémoire (voir la fiche P40).

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 30 E | P30 s'affiche. |
| Entrée 1 : heure d'allumage | V06 N33 clignotant : heure d'allumage en R1 (heures), R2 (minutes), R3 (secondes) | PRO si l'heure est correcte ; sinon V25 E et saisir la bonne heure | Pour une manœuvre envoyée par la Terre, ces registres montrent l'heure reçue. |
| Entrée 2 : vecteur ΔV | V06 N81 clignotant : composantes X, Y, Z du ΔV en coordonnées de verticale locale, en ft/s | PRO si les valeurs sont correctes ; sinon V25 E et saisir les bonnes composantes | Pour une manœuvre envoyée par la Terre, ces registres montrent le ΔV reçu. |
| Sortie : orbite résultante | V06 N42 clignotant : apogée en R1, périgée en R2, module du ΔV en R3 | PRO si les valeurs concordent avec la fiche de manœuvre | Altitudes en milles marins au-dessus du rayon de la rampe ou du dernier site d'atterrissage. Maximum affiché : 9999,9 en cas de dépassement d'échelle. |
| Sortie : paramètres de poussée | V16 N45 clignotant : marques de rendez-vous en R1, temps avant allumage en R2, angle de cardan moyen en R3 | PRO | Voir plus bas. Le programme sort ensuite par P00, avec un V37 clignotant. |

*Remarques :*
- Le tableau des entrées de P30 CMC est absent du texte extrait. Les écrans N33 et N81 ci-dessus sont repris de la version LM du programme (P30 du LGC), dont le tableau est lisible, et du texte du CMC qui parle d'entrées 1 et 2. À confirmer sur les pages en image.
- Le même tableau LM indique, pour une manœuvre hors plan calculée à bord, de charger à la main la variable d'événement T(EVENT) comme heure, et un ΔV de (0, −Y, 0) en verticale locale. Cette règle n'est pas confirmée pour le CMC.
- Le texte extrait ne précise pas les repères de la verticale locale ni la convention des axes X, Y, Z : à compléter.

## Lecture des sorties

**V06 N42, orbite résultante.** Altitudes d'apogée et de périgée. Elles sont calculées en supposant un ΔV impulsionnel, donc elles peuvent être très fausses pour une poussée longue (avertissement du guide).

**V16 N45, paramètres de poussée.**
- **R1, MARK COUNT :** nombre de marques VHF et optiques prises. Ce champ n'a de sens que pendant une séquence de rendez-vous : il fait partie de l'affichage N45, commun à tous les programmes de ciblage.
- **R2, TFI :** temps avant allumage, en minutes et secondes. Valeur maximale : 59 min 59 s. Il est négatif avant l'heure d'allumage et positif après.
- **R3, MGA :** angle de cardan moyen, en degrés, si l'alignement de l'IMU est connu. Si la valeur est excessive (supérieure à 70°, d'après le guide), envisager un réalignement (P52). La valeur −00002 indique que l'ISS n'est pas en marche ou que son alignement est inconnu : il faut alors la mettre sous tension ou l'aligner avant la poussée.

## Contrôle par rapport à la fiche de manœuvre

Pour une manœuvre envoyée par la Terre, si une entrée ou une sortie est hors tolérance par rapport à la fiche de manœuvre lue depuis le sol, soit le calculateur de la Terre, soit le CMC a un mauvais vecteur d'état, ou fonctionne mal. Dans ce cas, il faut retarder la poussée jusqu'à l'envoi de nouveaux paramètres, ou jusqu'au diagnostic et à la correction de la panne.

Si tout concorde dans les tolérances, ou si la manœuvre est calculée à bord pour corriger une condition hors plan, PRO convient pour les entrées 1 et 2 et pour les sorties 1, 2 et 3.

## Relance de P30 après P40 ou P41

Si P40 ou P41 est appelé après une manœuvre ciblée par P30, puis que P30 est relancé pour la même manœuvre, il faut recharger la valeur d'origine de l'entrée 2 (le ΔV en verticale locale). Les programmes P40 et P41 font tourner ce vecteur d'un angle central et le remettent à son emplacement d'origine, ce qui détruit la valeur non tournée.

## Alarmes et redémarrage

Le texte extrait pour P30 ne donne ni liste d'alarmes ni règle de redémarrage propres à ce programme. À compléter après lecture des pages en image.

## Programmes et routines liés

- **P27 :** reçoit par liaison montante l'heure d'allumage et le ΔV.
- **R36 :** calcule la manœuvre hors plan, quand il est utilisé.
- **P40, P41 :** exécutent la poussée, après P30.
- **P20 :** son mode rendez-vous peut tourner en parallèle.
- **P52 :** réaligner l'IMU si l'angle de cardan moyen est excessif.
- **V82 :** affiche les paramètres orbitaux, fonction qui était autrefois celle de P30.
