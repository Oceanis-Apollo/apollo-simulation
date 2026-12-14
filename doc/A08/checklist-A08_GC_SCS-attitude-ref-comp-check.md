# SCS Attitude Ref Comp Check

## Ce que contient cette checklist

Le *SCS Attitude Ref Comp Check* compare les références d'attitude du SCS : on relève les angles de la plate-forme inertielle (IMU) au DSKY, puis on règle les molettes ATT SET pour annuler les aiguilles d'erreur du FDAI, d'abord avec l'IMU, ensuite avec le GDC. La différence entre les deux jeux de valeurs montre l'écart entre le GDC et l'IMU.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Lecture des angles de l'IMU

P00 et affichage des angles de cardan au DSKY.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | V37E 00E | DSKY |  | V37 E 00 E : on met le CMC en P00, le programme d'attente, avant de lire les angles. |
|  | V06 N20E (ICDU angles) | – |  | V06 N20 E : le DSKY affiche les angles de cardan de l'IMU (roulis, tangage, lacet), c'est-à-dire l'attitude mesurée par la plate-forme inertielle. Le classeur les appelle « ICDU angles ». |
|  | R, P, Y XXX.XX DEG | – |  | On lit les trois angles sur le DSKY, en degrés (R1 roulis, R2 tangage, R3 lacet). |

### Comparaison ATT SET / IMU

Molettes calées sur les angles de l'IMU.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FDAI SEL - 1 | 1 |  | On choisit le FDAI 1 (FDAI SEL sur 1) pour la comparaison. |
|  | FDAI SOURCE - ATT SET | – |  | FDAI SOURCE sur ATT SET : les aiguilles d'erreur montrent l'écart entre les molettes et la référence choisie. |
|  | ATT SET - IMU | – |  | ATT SET sur IMU : la référence est l'attitude de la plate-forme inertielle. |
|  | ATT SET tw (3) - set to DSKY values | – | X | Ligne manuelle : on règle les trois molettes ATT SET sur les valeurs lues au DSKY. |
|  | null FDAI 1 att err | – | X | Ligne manuelle : on affine les molettes jusqu'à ce que les trois aiguilles d'erreur du FDAI 1 soient à zéro. |
|  | ENTR (when nulled) | DSKY |  | ENTR sur le DSKY quand les aiguilles sont à zéro. Le classeur ne dit pas ce que cette touche commande ; elle libère probablement l'affichage (interprétation). |
|  | Report DSKY values - R, P, Y | – | X | Ligne manuelle : on annonce au sol les valeurs du DSKY (roulis, tangage, lacet). |
|  | Report ATT SET values - R, P, Y | 1 | X | Ligne manuelle : on annonce au sol les valeurs des molettes ATT SET. Elles doivent être voisines de celles du DSKY. |

### Comparaison ATT SET / GDC

Molettes calées sur le GDC.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | ATT SET - GDC | 1 |  | ATT SET passe sur GDC : la référence est maintenant l'attitude du GDC, qui intègre les vitesses de rotation des BMAG (Block II). |
|  | ATT SET tw (3) - null FDAI 1 att err | – | X | Ligne manuelle : on règle les molettes jusqu'à ramener les trois aiguilles d'erreur du FDAI 1 à zéro. |
|  | ENTR (when nulled) | DSKY |  | ENTR sur le DSKY quand les aiguilles sont à zéro (même remarque que plus haut). |
|  | Report DSKY values - R, P, Y | – | X | Ligne manuelle : on annonce au sol les valeurs du DSKY. |
|  | Report ATT SET values - R, P, Y | 1 | X | Ligne manuelle : on annonce les valeurs des molettes, qui sont maintenant celles du GDC. Leur écart avec les angles de l'IMU mesure la dérive du GDC. |

### Retour à la configuration de vol

Source des aiguilles, sélection des FDAI et P00.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FDAI SOURCE - CMC | – |  | FDAI SOURCE repasse sur CMC, configuration de vol. |
|  | FDAI SEL - 1/2 | – |  | Les deux horizons sont de nouveau sélectionnés (FDAI SEL sur 1/2). |
|  | V37E 00E | DSKY |  | V37 E 00 E : retour au programme d'attente P00. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les lignes « Report … » sont manuelles : l'équipage annonce les valeurs, le classeur ne donne pas de tolérance.
- Le rôle de la touche ENTR « when nulled » est une interprétation.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
