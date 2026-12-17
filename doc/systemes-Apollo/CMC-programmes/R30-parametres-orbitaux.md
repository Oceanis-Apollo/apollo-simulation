# R30, Orbital-Parameters Display

R30 calcule et affiche les paramètres de l'orbite actuelle : altitude d'apogée, altitude de périgée et temps de chute libre jusqu'à l'altitude d'interface atmosphérique. On l'appelle avec **V82 E**. Elle sert à suivre l'avancement d'une poussée ou à vérifier l'orbite en vol libre.

L'altitude d'interface vaut 35 000 ft au-dessus du rayon du site d'alunissage en orbite lunaire, et 300 000 ft au-dessus du rayon de la rampe de lancement en orbite terrestre.

## Deux modes de fonctionnement

**Pendant une poussée (AVERAGEG en marche) :** aucune saisie. R30 utilise le vecteur d'état courant, toujours celui du CM, et met ses résultats à jour environ toutes les 2 s.

**En vol libre (AVERAGEG arrêtée) :** l'équipage doit fournir deux données.

| Étape | Affichage | Action |
|---|---|---|
| 1 | V82 E | |
| 2 | V04 N12 clignotant : R1 = 00002, R2 = code du véhicule (00001 = CM, par défaut) | PRO pour le CM. Pour le LM : V22 E, 2 E, puis PRO |
| 3 | V06 N16 clignotant : heure à laquelle les calculs doivent être valables, en GET. Tous les registres à zéro signifient l'instant présent | PRO pour l'heure actuelle. Autre heure : V25 E, charger heures, minutes, secondes, puis PRO |
| 4 | V16 N44 clignotant (résultats) | Lire |

Les calculs sont coniques et ne tiennent pas compte des perturbations : une autre heure en N16 donne d'autres résultats. L'heure du périgée attendu est un choix courant quand l'heure actuelle ne convient pas, par exemple en pleine coast transterrestre ou translunaire.

## Résultats

| Affichage | Contenu |
|---|---|
| V16 N44 (affiché automatiquement) | R1 altitude d'apogée (n. mi.), R2 altitude de périgée (n. mi.), R3 temps de chute libre jusqu'à l'interface (TFF, minutes:secondes) |
| N32 E (si l'orbite ne coupe pas l'interface) | Temps jusqu'au périgée : R1 heures, R2 minutes, R3 secondes |
| N50 E (si P00 ou P11 tourne) | R1 erreur de point d'impact (splash error), R2 altitude de périgée, R3 TFF |

- Les altitudes sont mesurées au-dessus du rayon de la rampe de lancement dans la sphère d'influence de la Terre, et au-dessus du dernier site d'alunissage dans celle de la Lune. La valeur maximale affichée est 9999,9 si l'échelle est dépassée.
- Si l'altitude de périgée dépasse l'altitude d'interface (par exemple R2 supérieur à 49,4 n. mi. autour de la Terre, ou 5,8 n. mi. autour de la Lune), l'orbite ne coupe pas l'interface : R3 affiche −59:59 et R30 calcule le temps depuis le périgée, qu'on lit avec N32 E.
- **N50 en P00 ou P11 :** si l'apogée dépasse 300 000 ft et le périgée est sous 300 000 ft, l'erreur de point d'impact est la distance entre le point d'impact prévu et la cible d'abandon voulue. Sinon (début de lancement, ou CM déjà en orbite), c'est la distance entre la position actuelle et cette cible.
- En P11 ou P00, R30 calcule aussi la distance de manquement.

**Convention de signe :** TFF et TPER s'affichent négatifs et décroissants à l'approche de l'interface, puis positifs et croissants entre l'interface et le périgée. L'affichage de TFF est limité à ±59:59, donc il reste à 59:59 tant que la valeur réelle dépasse une heure.

## Contrôles et sortie

- **V32 E**, en réponse à un affichage clignotant V16 N44, N50 ou N32 : recycle R30 et redemande une nouvelle heure en N16.
- **PRO**, en réponse à V16 N44, N50 ou N32 : termine R30.
- R30 se termine aussi quand AVERAGEG se termine (sélection d'un nouveau programme).
- **Pendant P40 :** taper PRO pour terminer R30 avant l'heure de coupure attendue, afin de laisser apparaître les affichages importants de P40, car les affichages des verbes étendus ont priorité sur ceux des programmes.
- Si l'équipage s'approche de la rentrée en P00, N50 E donne l'estimation de l'erreur d'impact.

## Alarmes et refus

| Code | Signification | Que faire |
|---|---|---|
| OPR ERR | R30 appelée alors qu'un autre verbe étendu ou un affichage prioritaire est actif | RSET, terminer l'autre fonction, puis recommencer |
| 31201, 31202 | Redémarrage « bailout » (dépassement de jeu de registres, puis de zone VAC) pendant une période d'activité élevée du calculateur (P11, P20, P40 ou P41, manœuvres de Lambert) | Resélectionner R30 |
| 21302 | Racine carrée d'un nombre négatif (calcul conique à une heure en pleine coast transterrestre ou translunaire) | Resélectionner R30 avec une autre heure en N16 |

Le guide place l'erreur 21302 entre TEX + 1,3 heure et le franchissement de la sphère (après TEI, position supérieure à 4 333 n. mi.), puis entre ce franchissement et LOI − 3 heures (position supérieure à 7 743 n. mi.). Comme l'heure N16 n'existe pas quand AVERAGEG tourne, il ne faut pas appeler R30 pendant les poussées de correction transterrestre ou translunaire.

## Redémarrage

R30 n'est **pas protégée** contre les redémarrages. Après un redémarrage, l'équipage doit la resélectionner.

## Programmes et routines liés

**P00, P11, P20, P40, P41, P47** (R30 peut tourner pendant ou après eux), **R31, R34** (affichages de rendez-vous).

*Remarques :*
- Un affichage clignotant de verbe étendu a priorité sur un affichage clignotant de programme : n'appeler R30 que lorsqu'aucune action urgente n'est attendue.
- Unités : le guide donne des n. mi. et des pieds. L'Exploite DSKY donne les registres sous forme d'entiers à l'échelle (« NM × 10 ») ; le document AS-205 de NASSP donne les altitudes en km × 10 et le temps avant retombée à 92 km. À vérifier à l'affichage.
