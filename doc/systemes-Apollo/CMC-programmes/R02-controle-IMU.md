# R02, IMU Status Check Routine

R02 vérifie que l'IMU est utilisable avant qu'un programme ne s'en serve : elle doit être en marche et son orientation (REFSMMAT) doit être connue du CMC. Si ce n'est pas le cas, R02 allume le voyant PROG avec une alarme, et la routine ne laisse pas le programme continuer.

R02 ne demande rien à l'équipage quand tout va bien : le programme appelant enchaîne sans affichage. Le verbe V37 clignotant ne revient que lorsqu'une alarme a été déclenchée.

## Qui l'appelle

- **P40** et **P41** : R02 est la première routine exécutée, avant le calcul de la direction de poussée initiale.
- **P47** : R02 s'exécute à la sélection, avant R41.
- **P52** (et donc P54, qui reprend P52) : R02 est la première routine appelée.
- **R63** (V89, attitude finale de rendez-vous) : R02 s'exécute au début.
- **P51** : d'après la table d'alarmes d'AC Electronics, les alarmes 00210 et 00220 peuvent aussi venir de P51.

Le guide dit que R02 est appelée « par les programmes qui ont besoin d'une IMU alignée ». La liste ci-dessus est celle des programmes pour lesquels j'ai trouvé l'appel explicitement.

## Fonctionnement

R02 teste d'abord l'indicateur de REFSMMAT.
1. Si l'indicateur est positionné, il y a une REFSMMAT valide : R02 se termine sans rien afficher.
2. Sinon, elle teste le bit « IMU en marche » :
   - ISS éteinte : alarme **00210** ;
   - ISS en marche mais orientation inconnue : alarme **00220**.

## Que faire en cas d'alarme

| Étape | Action |
|---|---|
| 1 | Le voyant PROG est allumé : V05 N09 E pour afficher le code (R2 = 00210 ou 00220) |
| 2 | KEY REL puis RSET : le voyant s'éteint, et le CMC passe par la routine R00, qui affiche V37 clignotant |
| 3 | Alarme 00210 : mettre l'ISS sous tension (et attendre qu'elle soit prête). Alarme 00220 : l'ISS est déjà en marche |
| 4 | Aligner l'IMU : **P51** (visée au sextant) ou **P53** (viseur de secours COAS) |
| 5 | Répondre au V37 clignotant : relancer le programme voulu |

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00210 | IMU non en fonctionnement | Mettre l'ISS sous tension, puis aligner (P51 ou P53) |
| 00220 | IMU non alignée : aucune REFSMMAT n'est mémorisée | Réaliser P51 ou P53 |

## Redémarrage

Le guide ne donne pas de règle de redémarrage pour R02.

## Programmes et routines liés

**P40, P41, P47, P52, P54, R63** (appellent R02), **P51, P53** (alignement qui rétablit la REFSMMAT), **R00** (terminaison automatique, voir la fiche R00).

*Remarques :*
- R02 existe aussi dans le LGC, avec le même rôle ; cette fiche ne décrit que la version du CMC.
- La mention « 00220 si l'ISS fonctionne mais que l'orientation est inconnue » est celle du guide ; AC Electronics donne simplement « 00220 : IMU non alignée (pas de REFSMMAT) ».
