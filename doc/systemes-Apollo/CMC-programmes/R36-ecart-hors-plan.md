# R36, Rendezvous Out-of-Plane Display

R36 calcule et affiche les paramètres hors plan de la configuration orbitale actuelle (CSM et LM). Elle permet à l'équipage de préparer des manœuvres qui rendent les deux orbites coplanaires. On l'appelle avec **V90 E**. Elle peut tourner à tout moment ; l'ISS n'a pas besoin d'être en marche ni alignée.

## Ce qu'elle calcule

À partir des vecteurs d'état mémorisés du LM et du CSM, et de l'heure à laquelle les calculs doivent être valables (T(EVENT)), R36 donne :
1. la position hors plan du CSM par rapport au plan orbital du LM, Y(CM) ;
2. la vitesse hors plan du CSM par rapport au plan orbital du LM, Ẏ(CM) ;
3. la vitesse hors plan du LM par rapport au plan orbital du CSM, Ẏ(LM).

La plus utile est Ẏ(CM) : elle permet de viser une orbite coplanaire.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V90 E | |
| 2 | V06 N16 clignotant : T(EVENT). Les registres montrent d'abord l'heure de la dernière manœuvre ou cible ΔV, ou de la prochaine manœuvre | PRO si l'heure convient. Sinon : V25 E, charger l'heure en GET, puis PRO. Heure présente : tous les registres à zéro |
| 3 | Calcul (selon l'Exploite DSKY, il peut prendre 2 à 3 minutes) | Attendre |
| 4 | V06 N96 clignotant selon le guide : R1 Y(CM) (n. mi.), R2 Ẏ(CM) (ft/s), R3 Ẏ(LM) (ft/s) | Noter. V32 E pour recycler avec une autre heure ; PRO pour terminer |

R36 refuse de démarrer (voyant OPR ERR) si un autre verbe étendu ou un affichage prioritaire est actif.

## Comment utiliser le résultat

Les programmes de ciblage **P30**, **P34** et **P35** affichent un ΔV (LV) que l'équipage approuve ou modifie. Pour annuler la vitesse hors plan, l'équipage charge dans la composante Y de ce ΔV (registre R2) **l'opposé** de Ẏ(CM) : changer le signe. Cette valeur est conçue pour produire un nœud 90° plus tard. Si on annule Ẏ en un point par une poussée égale et opposée, ce point devient un antinœud, et un nœud se forme 90° après ; annuler Ẏ au nœud rend les deux orbites coplanaires.

Il est généralement préférable de faire un rendez-vous avec des orbites coplanaires.

## Restrictions

- Ne pas appeler R36 pendant qu'AVERAGEG tourne : les valeurs affichées seraient probablement inexactes.
- Impossible tant qu'un autre verbe étendu est actif.

## Redémarrage

R36 n'est **pas protégée** contre les redémarrages. Après un redémarrage, elle doit être resélectionnée.

## Programmes et routines liés

**P30, P34, P35** (ciblage de manœuvres hors plan, avec saisie du Ẏ), **R30, R31, R34** (autres affichages par verbes étendus).

*Remarques :*
- **N96 ou N90 ?** La table du guide pour R36 donne V06 N96 avec Y(CM), Ẏ(CM), Ẏ(LM). Mais l'Exploite DSKY, AC Electronics (COLOSSUS 2A) et les sections P34 et P35 du guide décrivent V06 N90 avec Y, Ẏ et ψ (angle entre le plan orbital du CSM et le rayon vecteur vers le LM). Dans la liste de noms d'AC Electronics, N96 est « angles de cardan de l'axe +X, attitude préférée ». Les deux descriptions ne sont pas compatibles : je ne sais pas laquelle s'affiche dans NASSP. À tester avec V90 E.
- AC Electronics (COLOSSUS 2A) ajoute un affichage V04 N12 avant N16, pour choisir le véhicule (1 = ce véhicule, 2 = l'autre). Le guide ne le mentionne pas.
