# Startup Checklist

## Ce que contient cette checklist

La *Startup Checklist* est la procédure qui met sous tension l'ordinateur de bord (CMC) et la centrale inertielle (IMU), puis qui aligne cette dernière sur la référence de pré-lancement. Elle comprend 20 étapes réparties en cinq temps : activation du système d'alarmes (*C/W system activation*), mise sous tension de l'ordinateur (*CMC power up*), test des voyants du clavier-afficheur (*DSKY lamp test*), mise sous tension de la centrale inertielle (*IMU power up*) et démarrage du programme de pré-lancement P01 (*Start program P01*). Aucun temps GET n'est associé à ces étapes dans le classeur : elles se font bien avant le compte à rebours.

## Les étapes

### C/W system activation

On commence par le système d'alarmes (*Caution and Warning*) : tant qu'il n'est pas alimenté, une panne survenant pendant la mise en route de l'ordinateur passerait inaperçue. On l'alimente donc en premier, puis on vérifie qu'il réagit.

| Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|
| C/W PWR - 1 (up) | 2 |  | Le système d'alarmes possède deux alimentations internes indépendantes, et ce commutateur choisit celle qui est en service (le centre coupe tout). On prend la source 1 (le manuel ne désigne aucune des deux alimentations comme principale) : voyants et alarme sonore sont désormais opérationnels. Le système ne fonctionne qu'en courant continu 28 V. |
| MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | La mise sous tension du système provoque une alarme : les trois boutons d'alarme principale (panneaux 1, 3 et 122) s'allument. On vérifie qu'ils sont bien allumés, ce qui prouve que le système est vivant, puis on appuie dessus pour acquitter l'alarme et repartir avec un tableau calme. |

### CMC power up

L'ordinateur de bord est alimenté par deux disjoncteurs indépendants, un par bus principal. On les arme, puis on observe comment l'ordinateur se comporte à froid : il doit signaler lui-même qu'il vient de démarrer, et c'est ce signal qui prouve que ses voyants fonctionnent.

| Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|
| cb G/N COMPUTER MNA - close | 5 |  | On arme le disjoncteur qui alimente l'ordinateur de guidage et de navigation (CMC) depuis le bus principal A : il reçoit son premier circuit d'alimentation. |
| cb G/N COMPUTER MNB - close | – |  | On arme le second, depuis le bus principal B. Le manuel d'exploitation (SC012) présente ces deux disjoncteurs comme utilisés ensemble ; la règle « une seule voie à la fois » d'un autre manuel n'est pas confirmée. Le CMC fonctionne en 28 V continu. |
| CMC lt - out | 2 |  | On vérifie que le voyant CMC du tableau d'alarmes est éteint. S'il était allumé, le système d'alarmes signalerait un défaut de l'ordinateur dès son démarrage. Son extinction confirme que l'ordinateur est sain. |
| CMC RESTART - on, PROG ALARM - on | – |  | Sur le clavier-afficheur (DSKY), les voyants RESTART et PROG ALARM doivent être allumés. Un ordinateur qui démarre à froid se signale comme redémarré et déclare une alarme de programme : c'est le comportement normal à la mise sous tension. Le code de l'alarme se lit avec V05 N09 E. S'ils restaient éteints, il faudrait chercher du côté de l'ordinateur ou de son affichage avant d'aller plus loin. |
| RSET | – |  | On appuie sur la touche RSET du DSKY, qui éteint ces voyants (le dernier code d'alarme reste lisible en R3 de N09 : RSET n'efface pas R3). L'ordinateur est ainsi remis sur un fond propre, et toute nouvelle alarme sera une vraie alarme. |

### DSKY lamp test

| Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|
| V35E | DSKY |  | On tape le verbe 35 (V35), suivi de la touche ENTR (E) : c'est la commande de test des voyants. Tous les voyants et tous les segments de l'afficheur s'allument un instant. Un segment éteint pourrait faire lire un chiffre pour un autre, par exemple un 8 pour un 6, et on ne veut pas de ce risque plus tard sur les affichages d'alignement et de poussée. Le test dure environ 5 secondes. V35 n'est accepté que depuis P00 : ailleurs il n'allume que OPR ERR (fiche V-reguliers). La feuille le place avant V37 E 00 E ; si seul OPR ERR s'allumait, il faudrait taper d'abord V37 E 00 E (à confirmer dans NASSP). |
| MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | Après le test, la checklist indique que les boutons d'alarme principale sont de nouveau allumés (c'est ce que décrit la feuille ; la cause exacte n'est pas détaillée dans les manuels). On les acquitte pour retrouver un tableau muet, prêt à signaler une alarme réelle. |
| V37E 00E | – |  | On tape V37 pour lancer le programme 00 (P00), le programme d'attente : l'ordinateur reste en attente d'ordres : il n'a aucune tâche à présenter à l'équipage, mais il maintient les vecteurs d'état extrapolés à l'heure présente (ce n'est pas la veille, qui est P06). C'est le point de départ des programmes que l'on lance ensuite à la demande. |

### IMU power up

La centrale inertielle (IMU) est la plate-forme gyroscopique qui mémorise l'orientation du vaisseau dans l'espace. Au départ, elle n'a aucune référence d'orientation valide : elle doit d'abord se mettre en route et se stabiliser, puis être orientée par l'ordinateur sur la référence de pré-lancement.

| Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|
| G/N IMU PWR - on (up) | 100 |  | On alimente la centrale inertielle avec l'inverseur G/N IMU PWR du panneau 100, en le mettant vers le haut. Elle commence sa mise en route : ses gyroscopes se stabilisent pendant le délai de mise sous tension. On suppose ici que ses disjoncteurs d'alimentation sont déjà armés. Les disjoncteurs IMU MNA et MNB, ainsi que les disjoncteurs de chauffage IMU HTR MNA et MNB, se trouvent sur le panneau 5 (groupe GUIDANCE/NAVIGATION) ; le pré-lancement les demande armés avant cette étape. L'ordinateur doit être sous tension avant l'enclenchement de ces disjoncteurs, ce que la séquence respecte. Le manuel SC012 donne 15 secondes pour la stabilisation des boucles de la plate-forme, et au moins une heure de fonctionnement avant que les données inertielles soient considérées valables. |
| NO ATT lt - on | 2 |  | Le voyant NO ATT (« pas d'attitude ») doit s'allumer. C'est normal : la centrale vient d'être alimentée et n'a encore aucune référence d'orientation exploitable, ce que le voyant signale. |
| NO ATT lt - off (90 sec) | – |  | Au bout d'environ 90 secondes, le voyant doit s'éteindre. Cette durée vient de la feuille : les manuels fournis ne la confirment pas, le manuel SC012 ne donnant que 15 secondes pour la stabilisation des boucles de la plate-forme. On attend cette extinction avant de lancer le programme suivant, qui commande l'alignement. Si le voyant restait allumé nettement plus longtemps, ce serait un défaut à examiner (seuil de deux minutes : interprétation). |
| FDAI/GPI POWER - 1 | 7 |  | On alimente la sphère d'attitude (FDAI) n° 1 et l'indicateur de position des cardans (GPI). L'alignement n'en dépend pas, mais le FDAI recopie l'orientation de la plate-forme : c'est lui qui nous permet de voir la centrale se positionner et de contrôler que son orientation est conforme à celle attendue. |

### Start program P01

Le programme P01 est le programme d'initialisation de pré-lancement : il oriente grossièrement la plate-forme sur la référence de départ de la mission. Une fois cette orientation obtenue, l'ordinateur enchaîne tout seul sur P02, qui affine l'alignement en s'appuyant sur la pesanteur et la rotation de la Terre (gyrocompassage, d'après les manuels) et le maintient jusqu'au décollage.

| Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|
| V37E 01E | DSKY |  | On tape V37 puis 01 pour lancer le programme P01 de pré-lancement. P01 oriente la plate-forme par un alignement grossier, dans l'orientation de lancement définie par l'azimut de lancement (données chargées avant le vol par le sol). |
| NO ATT lt - on | – |  | Une dizaine de secondes plus tard, le voyant NO ATT se rallume : la plate-forme est libérée de son ancienne orientation et part chercher la nouvelle. Ce rallumage prouve que P01 a bien démarré. |
| Coarse align IMU | – |  | L'alignement grossier est en cours : la plate-forme tourne sur ses cardans pour s'orienter vers la référence de pré-lancement. On le voit sur le FDAI, dont la sphère tourne en même temps. |
| NO ATT lt - off | – |  | Le voyant s'éteint quand la plate-forme est stabilisée dans sa nouvelle orientation : elle fournit maintenant une référence d'attitude valide. Le FDAI ne tourne plus. |
| Change to P02 | – |  | L'ordinateur passe seul au programme P02 et le DSKY l'affiche. Aucune touche n'est à frapper : cette ligne est un contrôle de l'enchaînement. P02 est le programme de gyrocompassage : il affine et entretient l'alignement de la centrale (verticale locale et azimut) en attendant le lancement. Dès que P02 s'affiche, V16 N20 E permet de contrôler les angles de cardan de l'IMU : tangage voisin de 90° (vaisseau vertical), lacet voisin de 0°, roulis fonction de l'azimut. P02 commence par un nivellement de 640 secondes, puis le gyrocompassage dure jusqu'au décollage ; on ne l'appelle pas par V37. |
| FDAI/GPI POWER - OFF | 7 |  | On coupe l'alimentation du FDAI et du GPI. Ils ne servaient qu'à observer l'alignement : la plate-forme garde son orientation sans eux. On les coupe en attendant, vraisemblablement pour ménager l'alimentation (interprétation) ; les checklists suivantes les remettront en service. |

[^ Sommaire](./checklist-A08_000_sommaire.md) | [Backup Crew Prelaunch Checklist &gt;](./checklist-A08_002_backup-crew-prelaunch.md)
