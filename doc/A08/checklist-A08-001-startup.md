# Startup Checklist

## Ce que contient cette checklist

La *Startup Checklist* est la procédure qui met sous tension l'ordinateur de bord (CMC) et la centrale inertielle (IMU), puis qui aligne cette dernière sur la référence de pré-lancement. Elle comprend 20 étapes réparties en cinq temps : activation du système d'alarmes (*C/W system activation*), mise sous tension de l'ordinateur (*CMC power up*), test des voyants du clavier-afficheur (*DSKY lamp test*), mise sous tension de la centrale inertielle (*IMU power up*) et démarrage du programme de pré-lancement P01 (*Start program P01*). Aucun temps GET n'est associé à ces étapes dans le classeur : elles se font bien avant le compte à rebours.

## Les étapes

### C/W system activation

On commence par le système d'alarmes (*Caution and Warning*) : tant qu'il n'est pas alimenté, une panne survenant pendant la mise en route de l'ordinateur passerait inaperçue. On l'alimente donc en premier, puis on vérifie qu'il réagit.

| Text | Panel | Ce qu'on fait et pourquoi |
|---|---|---|
| C/W PWR - 1 (up) | 2 | Le système d'alarmes possède deux alimentations internes indépendantes, et ce commutateur choisit celle qui est en service (le centre coupe tout). On prend la source 1, la source normale : voyants et alarme sonore sont désormais opérationnels. |
| MASTER ALARM pb/lt (3) - on, push | 1,3,122 | La mise sous tension du système provoque une alarme : les trois boutons d'alarme principale (panneaux 1, 3 et 122) s'allument. On vérifie qu'ils sont bien allumés, ce qui prouve que le système est vivant, puis on appuie dessus pour acquitter l'alarme et repartir avec un tableau calme. |

### CMC power up

L'ordinateur de bord est alimenté par deux disjoncteurs indépendants, un par bus principal. On les arme, puis on observe comment l'ordinateur se comporte à froid : il doit signaler lui-même qu'il vient de démarrer, et c'est ce signal qui prouve que ses voyants fonctionnent.

| Text | Panel | Ce qu'on fait et pourquoi |
|---|---|---|
| cb G/N COMPUTER MNA - close | 5 | On arme le disjoncteur qui alimente l'ordinateur de guidage et de navigation (CMC) depuis le bus principal A : il reçoit son premier circuit d'alimentation. |
| cb G/N COMPUTER MNB - close | 5 | On arme le second, depuis le bus principal B. L'ordinateur est ainsi alimenté par deux voies : si un bus tombe en panne en vol, l'autre prend le relais sans interruption de calcul. |
| CMC lt - out | 2 | On vérifie que le voyant CMC du tableau d'alarmes est éteint. S'il était allumé, le système d'alarmes signalerait un défaut de l'ordinateur dès son démarrage. Son extinction confirme que l'ordinateur est sain. |
| CMC RESTART - on, PROG ALARM - on | – | Sur le clavier-afficheur (DSKY), les voyants RESTART et PROG ALARM doivent être allumés. Un ordinateur qui démarre à froid se signale comme redémarré et déclare une alarme de programme : c'est le comportement normal à la mise sous tension. S'ils restaient éteints, il faudrait chercher du côté de l'ordinateur ou de son affichage avant d'aller plus loin. |
| RSET | – | On appuie sur la touche RSET du DSKY, qui éteint ces voyants et efface l'état d'alarme. L'ordinateur est ainsi remis sur un fond propre, et toute nouvelle alarme sera une vraie alarme. |

### DSKY lamp test

| Text | Panel | Ce qu'on fait et pourquoi |
|---|---|---|
| V35E | DSKY | On tape le verbe 35 (V35), suivi de la touche ENTR (E) : c'est la commande de test des voyants. Tous les voyants et tous les segments de l'afficheur s'allument un instant. Un segment éteint pourrait faire lire un chiffre pour un autre, par exemple un 8 pour un 6, et on ne veut pas de ce risque plus tard sur les affichages d'alignement et de poussée. |
| MASTER ALARM pb/lt (3) - on, push | 1,3,122 | Après le test, la checklist indique que les boutons d'alarme principale sont de nouveau allumés (c'est ce que décrit la feuille ; la cause exacte n'est pas détaillée dans les manuels). On les acquitte pour retrouver un tableau muet, prêt à signaler une alarme réelle. |
| V37E 00E | DSKY | On tape V37 pour lancer le programme 00 (P00), le programme d'attente : l'ordinateur fonctionne, mais il n'exécute aucun calcul particulier. C'est le point de départ des programmes de pré-lancement, que l'on lance ensuite à la demande. |

### IMU power up

La centrale inertielle (IMU) est la plate-forme gyroscopique qui mémorise l'orientation du vaisseau dans l'espace. Au départ, elle n'a aucune référence d'orientation valide : elle doit d'abord se mettre en route et se stabiliser, puis être orientée par l'ordinateur sur la référence de pré-lancement.

| Text | Panel | Ce qu'on fait et pourquoi |
|---|---|---|
| G/N IMU PWR - on (up) | 100 | On alimente la centrale inertielle avec l'inverseur G/N IMU PWR du panneau 100, en le mettant vers le haut. Elle commence sa mise en route : ses gyroscopes se stabilisent pendant le délai de mise sous tension. On suppose ici que ses disjoncteurs d'alimentation sont déjà armés. Les disjoncteurs IMU MNA et MNB, ainsi que les disjoncteurs de chauffage IMU HTR MNA et MNB, se trouvent sur le panneau 5 (groupe GUIDANCE/NAVIGATION) ; le pré-lancement les demande armés avant cette étape. |
| NO ATT lt - on | 2 | Le voyant NO ATT (« pas d'attitude ») doit s'allumer. C'est normal : la centrale vient d'être alimentée et n'a encore aucune référence d'orientation exploitable, ce que le voyant signale. |
| NO ATT lt - off (90 sec) | 2 | Au bout d'environ 90 secondes, le voyant doit s'éteindre : le délai de mise en route de la centrale est écoulé et elle peut recevoir des ordres de l'ordinateur. On attend cette extinction avant de lancer le programme suivant, qui commande l'alignement. Si le voyant restait allumé nettement plus longtemps, ce serait un défaut à examiner (seuil de deux minutes : interprétation). |
| FDAI/GPI POWER - 1 | 7 | On alimente la sphère d'attitude (FDAI) n° 1 et l'indicateur de position des cardans (GPI). L'alignement n'en dépend pas, mais le FDAI recopie l'orientation de la plate-forme : c'est lui qui nous permet de voir la centrale se positionner et de contrôler que son orientation est conforme à celle attendue. |

### Start program P01

Le programme P01 est le programme d'initialisation de pré-lancement : il oriente grossièrement la plate-forme sur la référence de départ de la mission. Une fois cette orientation obtenue, l'ordinateur enchaîne tout seul sur P02, qui affine l'alignement en s'appuyant sur la pesanteur et la rotation de la Terre (gyrocompassage, d'après les manuels) et le maintient jusqu'au décollage.

| Text | Panel | Ce qu'on fait et pourquoi |
|---|---|---|
| V37E 01E | DSKY | On tape V37 puis 01 pour lancer le programme P01 de pré-lancement. L'ordinateur va orienter la plate-forme inertielle sur la référence prévue pour le départ. |
| NO ATT lt - on | – | Une dizaine de secondes plus tard, le voyant NO ATT se rallume : la plate-forme est libérée de son ancienne orientation et part chercher la nouvelle. Ce rallumage prouve que P01 a bien démarré. |
| Coarse align IMU | – | L'alignement grossier est en cours : la plate-forme tourne sur ses cardans pour s'orienter vers la référence de pré-lancement. On le voit sur le FDAI, dont la sphère tourne en même temps. |
| NO ATT lt - off | – | Le voyant s'éteint quand la plate-forme est stabilisée dans sa nouvelle orientation : elle fournit maintenant une référence d'attitude valide. Le FDAI ne tourne plus. |
| Change to P02 | – | L'ordinateur passe seul au programme P02 et le DSKY l'affiche. Aucune touche n'est à frapper : cette ligne est un contrôle de l'enchaînement. P02 est le programme de gyrocompassage : il affine et entretient l'alignement de la centrale (verticale locale et azimut) en attendant le lancement. |
| FDAI/GPI POWER - OFF | 7 | On coupe l'alimentation du FDAI et du GPI. Ils ne servaient qu'à observer l'alignement : la plate-forme garde son orientation sans eux. On les coupe en attendant, vraisemblablement pour ménager l'alimentation (interprétation) ; les checklists suivantes les remettront en service. |

[^ Sommaire](./checklist-A08-000-sommaire.md) | [Backup Crew Prelaunch Checklist &gt;](./checklist-A08-002-backup-crew-prelaunch.md)