# P01, Initialization

P01 initialise la plateforme de l'IMU avant le lancement. Il l'amène, par un alignement grossier, dans l'orientation de lancement définie par l'azimut de lancement, et fournit à P02 l'orientation de départ pour le gyrocompassage. Quand l'alignement grossier est terminé, le CMC passe automatiquement en P02.

## Avant de l'appeler

**Mise sous tension de l'IMU.** Les procédures de prélancement demandent les disjoncteurs G/N IMU HTR et IMU, MNA et MNB, armés sur le panneau 5, l'interrupteur IMU CAGE sur OFF et sécurisé, et l'interrupteur G/N POWER sur IMU (panneau 100). Le voyant NO ATT s'allume alors : la centrale n'a pas de référence d'orientation. Elle utilise ses pendules d'alignement de prélancement pour trouver la verticale locale. Il faut attendre environ une minute et demie que NO ATT s'éteigne avant d'appeler P01. Si le voyant ne s'éteint pas après deux minutes, c'est un problème. On peut remettre à zéro le chronomètre de mission pour mesurer ce délai.

**Données chargées.** Les emplacements mémoire suivants doivent être initialisés. Ils sont normalement chargés avant le lancement, par l'équipe au sol.

| Emplacement | Contenu |
|---|---|
| AZIMUTH | Azimut de lancement du véhicule |
| LATITUDE | Latitude de lancement du véhicule |
| LAUNCHAZ | Azimut de lancement pour l'IMU |
| PBIAS | Compensation des accéléromètres (PIPA) : biais, 3 termes |
| PIPASCF | Compensation des accéléromètres : facteur d'échelle, 3 termes |
| NBD | Compensation des gyroscopes : dérive de biais, 3 termes |
| ADIA | Compensation des gyroscopes : dérive due à l'accélération sur l'axe d'entrée, 3 termes |
| ADSRA | Compensation des gyroscopes : dérive due à l'accélération sur l'axe de référence de rotation, 3 termes |

*Remarques :*
- Dans le texte extrait, les noms de deux emplacements sont déformés (« NED » et « AD I »). Je les ai lus NBD et ADIA, d'après les noms habituels des termes de compensation des gyroscopes ; à confirmer sur les pages en image.

## Séquence de touches

| Étape | Action de l'équipage | Ce qui se passe |
|---|---|---|
| Appel | V37 E 01 E | Au bout d'une dizaine de secondes, le voyant NO ATT s'allume : la plateforme prend sa nouvelle orientation. Le FDAI n°1, asservi à la plateforme, tourne pendant l'opération. |
| Pendant l'alignement | Patienter | L'IMU est alignée grossièrement sur l'orientation voulue, calculée à partir de l'azimut de lancement. Quand elle est convenablement orientée sur la REFSMMAT de prélancement, elle se stabilise : le FDAI ne tourne plus et NO ATT s'éteint. |
| Fin | Aucune | Le CMC entre automatiquement en P02 et affiche P02. Le témoin COMP ACTY clignote : le CMC travaille. |

*Remarques :*
- Le FDAI n°1 ne fait que reproduire l'orientation de la plateforme : il n'est pas indispensable à l'alignement, mais il permet de la contrôler en comparant aux angles de consigne (voir la fiche P02).
- Le guide donne la matrice d'orientation visée de la plateforme en fonction de l'azimut de lancement (un des axes est vertical, les deux autres dans le plan horizontal, tournés de l'azimut). Les coefficients sont illisibles dans le texte extrait ; je ne les ai pas repris.
- Le guide E-2448 ne décrit pour P01 ni alarme ni règle de redémarrage dans le texte extrait. Les affichages et la mise sous tension viennent des tutoriels et procédures de prélancement.

## Reprise après l'erreur 210

Au rechargement d'une situation en cours de prélancement, il arrive que P01 déclenche l'alarme 00210 (IMU non en fonctionnement), qu'on lit par V05 N09 E avec R1 = 00210. Les procédures de prélancement donnent la reprise suivante :

1. couper les deux disjoncteurs G/N IMU MNA et MNB du panneau 5, puis les réarmer ;
2. RSET sur le DSKY pour éteindre le voyant PROG ;
3. IMU CAGE, sécurisé, pour éteindre NO ATT ;
4. relancer V37 E 01 E, qui se comporte alors normalement.

Cette règle vient des procédures de prélancement du carnet, non du guide E-2448.

## Programmes liés

- **P02 :** suit automatiquement P01.
- **P00 :** point de départ habituel. On y revient avec V37 E 00 E.
