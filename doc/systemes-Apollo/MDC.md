# MDC, Main Display Console
Comment s'orienter dans les MDC

## Qu'est-ce qu'un MDC ?

**MDC** veut dire *Main Display Console*, la console principale du module de commande. C'est le tableau de bord en face des trois couchettes : environ deux mètres de long et un mètre de haut, avec deux ailes latérales. Elle porte la majorité des commutateurs, cadrans, voyants et disjoncteurs avec lesquels l'équipage pilote le vaisseau et surveille ses systèmes. Les équipiers peuvent les atteindre sans quitter leurs harnais.

La console est découpée en **neuf panneaux numérotés de 1 à 9**, trois au centre et trois dans chaque aile, plus quelques petits panneaux (10, 12, 15, 16). Les panneaux 1, 2 et 3 sont si chargés qu'on les a divisés en zones (1A à 1D, 2A à 2G, 3A à 3C) pour les citer plus facilement. Ces repères n'existent pas sur la console réelle.

Les autres commandes, moins urgentes, sont dans les baies d'équipement (la baie inférieure LEB, les baies latérales, la baie supérieure) : leurs panneaux portent des numéros à trois chiffres, que NASSP regroupe sous 1xx, 2xx, 3xx. Le numéro d'un panneau indique sa place dans la cabine (voir « La logique de la numérotation »).

![Console principale : zones de vol à gauche, zones des systèmes à droite, et position des trois équipiers (document Displays and Controls)](img/mdc-console-couchettes.png)

Chaque équipier a sa zone :
- **Commandant (couchette gauche)** : commandes de vol à gauche et au centre-gauche (stabilisation et contrôle, propulsion, sécurité équipage, atterrissage, détection d'urgence), l'un des deux panneaux de l'ordinateur de guidage, les indicateurs de vitesse, d'attitude et d'altitude.
- **Pilote du CM (couchette centrale)** : il fait face au centre de la console. Il atteint beaucoup de commandes de vol et la partie droite. En face de lui : gestion du carburant RCS, alarmes, contrôle de l'environnement et stockage cryogénique. Il fait aussi office de navigateur principal.
- **Pilote du LM (couchette droite)** : communications, alimentation électrique, stockage de données, piles à combustible, gestion des propergols du moteur SPS.

Toutes les commandes sont utilisables avec des gants. Les commutateurs critiques ont un capot, et certains une serrure à déverrouiller.

![Les grandes fonctions sur la console, de gauche à droite : audio, circuits de gauche, commandes de vol, RCS, ECS, alarmes, propulsion, alimentation, audio de droite](img/mdc-plan-console.png)

![Vue de la console et des couchettes à travers l'écoutille](img/mdc-vue-par-ecoutille.png)

## Dans NASSP

NASSP affiche chaque panneau comme un **sous-tableau** 2D, séparé des autres. Certains sont plus grands que l'écran : il faut alors se déplacer à l'intérieur du tableau. Les petits carrés et rectangles visibles sur les tableaux de NASSP ne sont pas des défauts d'affichage : ce sont les Velcro sur lesquels les astronautes fixaient des masques, des notes ou des accessoires (tutoriel CSM 1).

Le tutoriel explique les déplacements : la touche CTRL avec les flèches pour passer d'un panneau à un autre, les flèches seules pour se déplacer à l'intérieur d'un grand tableau (les flèches ne figurent pas dans le texte du tutoriel que j'ai lu), et F8 pour revenir au cockpit 3D, utile pour se situer. La carte ci-dessous reprend les déplacements entre panneaux.

Les listes de vérification du dossier indiquent le numéro du panneau en début de ligne : c'est ce numéro qu'on cherche dans la carte.

## Documents de référence

Extrait du tuto Nulentout :
- [Planches H.pdf](https://drive.proton.me/urls/RGTGJ6DXB4#BC29UiWzDfE6) : navigation globale entre les MDC dans NASSP (repris dessous en mode texte). Description de tous les MDC bouton par bouton (sauf MDC3 et MDC 4).
- [Planches V.pdf](https://drive.proton.me/urls/X42BEYWS54#6w1QCbbHzZZz) : description MDC3 et MDC 4 bouton par bouton (sauf MDC3 et MDC 4).

### La logique de la numérotation

Le numéro d'un panneau indique **où il se trouve dans la cabine** : le manuel Block II explique que les numéros désignent la baie d'équipement et la zone. Sachant le numéro, l'équipage retrouve le panneau très vite.

- **1 à 99 : la console principale (MDC).** Les panneaux 1 à 9 sont ceux de la console : 7, 8 et 9 dans l'aile gauche, 1, 2 et 3 au centre, 6, 5 et 4 dans l'aile droite. 10, 12, 15 et 16 sont des petits panneaux de la même série.
- **100 à 199 : la baie d'équipement inférieure (LEB).** Elle est découpée en zones de 20 numéros : 100 à 119 en haut à gauche, 120 à 139 en haut au centre, 140 à 159 en haut à droite, puis 160 à 179 et 180 à 199 en dessous (manuel Block II et dessin ci-dessous).
- **200 à 299 : la droite de la cabine.** 200 à 224 en haut, 225 à 249 au milieu, 250 à 274 et 275 à 299 plus bas. Les panneaux 225, 226, 229, 230 sont dans la baie intermédiaire droite (RHIEB) ; 250 à 252 et 275 à 278 dans la baie droite (RHEB).
- **300 à 399 : la gauche de la cabine.** 300 à 324 en haut, 325 à 349 au milieu, 350 à 374 et 375 à 399 plus bas. Les panneaux 300 à 304 et 326 sont dans la baie gauche (LHEB), 303 et 306 dans la baie avant gauche (LHFEB), 325 dans la baie intermédiaire gauche.
- **400 à 499 : le bas de la cabine** d'après le dessin, en quatre zones de 25 numéros (400 à 424, 425 à 449, 450 à 474, 475 à 499).
- **600 à 674 : la baie supérieure (UEB)**, trois zones de 25 numéros.

C'est cette logique que reprend NASSP : les panneaux à trois chiffres de la baie inférieure sont réunis sous 1xx, ceux de droite sous 2xx, ceux de gauche sous 3xx.

![Numérotation des panneaux : en haut les panneaux 1 à 16 de la console, en dessous les plages de numéros à trois chiffres dans la cabine](img/mdc-numerotation-panneaux.png)

## Où sont les panneaux dans la cabine

Les dessins du manuel *Displays and Controls* repèrent chaque panneau par son numéro, entouré d'un cercle, dans une vue de la cabine. Il y a une vue d'ensemble de la console, une vers le côté droit et une vers le côté gauche. Elles ne servent pas à piloter, mais à se représenter où l'on envoie la main (ou la caméra, dans NASSP).

**Vue d'ensemble : les panneaux de la console (1 à 10, 15, 16).** Le dessin montre la cabine avec chaque panneau repéré par son numéro : 7, 8, 9 et 1 sur l'aile gauche, 2 au centre, 3, 6, 5 et 4 sur l'aile droite, avec 10 sous le panneau 2, 15 près du panneau 1 et 16 près du panneau 3. Quelques panneaux à trois chiffres (100, 101, 162, 163, 225, 226, 229, 250) sont repérés autour pour situer les baies.

![Cabine, vue d'ensemble : emplacement des panneaux 1 à 10, 15 et 16 de la console](img/mdc-cabine-console.png)

**Côté droit de la cabine :** la baie inférieure (LEB), au pied des couchettes, porte les panneaux 100, 101, 120, 121, 122, 140 ; 162, 163, 164 (marqués d'un astérisque sur le dessin) et 181. Plus à droite, les panneaux 201, 225, 226, 229, 230 (baie intermédiaire droite), 250, 251, 252, 275 à 278 et 227 (baie droite).

![Cabine, côté droit : numéros des panneaux 100 à 181 (baie inférieure) et 200 à 299 (droite)](img/mdc-cabine-cote-droit.png)

**Côté gauche de la cabine :** les panneaux 300 à 306 (baies gauches), 325 et 326, 350 à 352, 375 à 382 (350 et 382 portent un astérisque), ainsi que 12 et 13. En bas à gauche, les panneaux 600 à 604 de la baie supérieure.

![Cabine, côté gauche : numéros des panneaux 300 à 399 et 600 à 604](img/mdc-cabine-cote-gauche.png)

Le panneau 100 est celui où se trouvent G/N POWER IMU et OPTICS (voir IMU.md) ; l'essentiel de l'équipement de navigation (sextant, télescope) est dans la baie inférieure. Les commandes non urgentes de l'environnement sont à gauche, les commandes de la gestion des déchets sur un panneau de la baie droite.

## Ce qu'il y a sur chaque panneau

Résumé d'après *Displays and Controls* (manuel de présentation du module de commande) et le manuel d'exploitation Block II. Les photos viennent du même document.

| Panneau | Où | Ce qu'on y trouve |
|---|---|---|
| **1** | Gauche-centre, commandant | Panneau de vol. 1A : EMS, altimètre, compteur ΔV. 1B : boutons ABORT et MASTER ALARM, voyants du lanceur, indicateurs de pression des réservoirs et de position des cardans SPS. 1C : FDAI n°1. 1D : commutateurs de contrôle d'attitude (SCALE, SELECT, SOURCE, BMAG MODE, ATTITUDE SET), SPS THRUST DIRECT ON, ΔV THRUST, SCS TVC, SPS GIMBAL MOTORS, IMU CAGE, ENTRY, chronomètre EVENT TIMER |
| **2** | Centre, pilote du CM | Le cœur de la console. 2A : alarmes, docking, séquence de la mission. 2B : FDAI n°2. 2C : DSKY. 2D : commutateurs d'abandon, de séparation CSM/LM et CM/SM, S-IVB/LM, lanceur, MAIN RELEASE. 2E : gestion RCS et télécommunications. 2F : contrôle de l'environnement et réservoirs cryogéniques. 2G : antenne grand gain bande S |
| **3** | Droite-centre | 3A : propulsion SPS et antenne VHF. 3B : alimentation électrique (piles, tensions, chargeur) et second MASTER ALARM. 3C : télécommunications et deux commutateurs d'alimentation |
| **4** | Aile droite, bas | Courant alternatif et disjoncteurs de l'environnement, télécommunications et propulsion : SPS GAUGING, TELCOM, ECS GLY-COL PUMPS, SUIT COMPRESSOR, enregistreur, entrées TLM |
| **5** | Aile droite | Disjoncteurs de l'alimentation électrique, de l'éclairage et de l'ECS : FUEL CELL PUMP, G/N PWR, MAIN BUS TIE, BAT CHGR, INTERIOR LIGHTS INTEGRAL, et la rangée de disjoncteurs (dont ceux du G&N) |
| **6** | Aile droite, haut | Audio du pilote du LM (communications) |
| **7** | Aile gauche, bas | Alimentation du système de stabilisation et contrôle : EDS POWER, TVC SERVO POWER, FDAI POWER, SCS HAND CONTROL, SCS ELECTRONICS, BMAG POWER, DIRECT O2, SUIT POWER |
| **8** | Aile gauche | Éclairage de la cabine (NUMERICS, FLOOD, INTEGRAL), flotteurs, commandes de séquence (SEQ EVENTS CONTROL SYSTEM) et disjoncteurs des systèmes SCS, RCS et SPS |
| **9** | Aile gauche, haut | Audio du commandant, identique au panneau 6 |
| **10** | Bas du panneau 2 | Audio du pilote du CM, identique au panneau 6, de forme carrée |
| **15, 16** | Petits panneaux sur les côtés | D'après l'édition de 1972 : 15 (au-dessus du panneau 1) porte COAS POWER, UTILITY POWER, BCN LT HI/LO, DYE MARKER et VENT HIGH/LOW ; 16 (au-dessus du panneau 3) porte COAS POWER, UTILITY POWER et la prise de la cible de docking |

### Les panneaux de la console, un par un

Dessins de l'édition de 1972 de *Displays and Controls* (série J, Apollo 17), sauf mention contraire. Ils donnent la **disposition** de chaque panneau ; pour les panneaux 2 et 3, elle diffère de celle d'Apollo 8 (voir les remarques). Les photos viennent de l'édition d'origine.

#### Panneau 1 : EMS, FDAI 1, contrôle d'attitude

![Panneau 1](img/mdc1-dessin.png)

#### Panneau 2 : le centre (en deux moitiés, car le dessin tient sur deux pages)

![Panneau 2, moitié gauche : FDAI 2, DSKY, alarmes, ECS](img/mdc2-gauche-dessin.png)

![Panneau 2, moitié droite : alarmes, minuterie, réservoirs cryogéniques, ECS, antenne grand gain](img/mdc2-droite-dessin.png)

#### Panneau 3 : alimentation électrique, télécommunications, SPS

![Panneau 3](img/mdc3-dessin.png)

#### Panneaux 4, 5 et 6

![Panneaux 6 (en haut), 5 et 4](img/mdc4-5-6-dessin.png)

![Panneau 4 (photo)](img/mdc4-photo.png)

![Panneau 5 (photo)](img/mdc5-photo.png)

![Panneau 6 (photo)](img/mdc6-photo.png)

#### Panneaux 7 et 8

![Panneaux 8 (en haut) et 7](img/mdc7-8-dessin.png)

![Panneau 7 (photo)](img/mdc7-photo.png)

![Panneau 8 (photo)](img/mdc8-photo.png)

#### Panneaux 9 et 10 (audio)

![Panneau 9](img/mdc9-dessin.png)

![Panneau 10](img/mdc10-dessin.png)

#### Panneaux 15 et 16

![Panneau 15](img/mdc15-dessin.png)

![Panneau 16](img/mdc16-dessin.png)

### Les panneaux des baies d'équipement (100 à 604)

Dessins de l'édition de 1972, un par page du document. Chaque numéro de panneau est écrit sur le dessin.

**Baie inférieure (LEB), en deux pages :** 100 (éclairage de la LEB, G/N POWER IMU et OPTICS), 101, 120, 121, 122 (panneau des optiques), 140 (DSKY de la baie), 164, 181 et, à droite, 250 à 252 (gestion des déchets). Une note précise que le panneau 164 est caché derrière un volume de rangement.

![Baie inférieure, page 1 : panneaux 100, 101, 120, 121, 122](img/mdc-baie-LEB-1.png)

![Baie inférieure, page 2 : panneaux 120, 121, 122, 140, 164, 181, 250 à 252](img/mdc-baie-LEB-2.png)

**Droite de la cabine :** 201, 225, 226, 229, 230 (baie intermédiaire droite, RHIEB), 227 et 275 à 278 (baie droite, RHEB).

![Baie droite : panneaux 201, 225 à 230, 275 à 278](img/mdc-baie-droite.png)

**Gauche de la cabine :** panneaux 12, 300 à 302 et 304, 326 (baie gauche, LHEB) ; 303, 305, 306 (baie avant gauche, LHFEB), 350 à 352, 380 à 382 ; 13, 325 (baie intermédiaire gauche, LHIEB), 375 à 377 ; 600 à 604 (baie supérieure, UEB).

![Baie gauche : panneaux 12, 300 à 302, 304, 326](img/mdc-baie-gauche.png)

![Baie avant gauche : panneaux 303, 305, 306, 350 à 352, 380 à 382](img/mdc-baie-avant-gauche.png)

![Baie supérieure et baie intermédiaire gauche : panneaux 13, 325, 375 à 377, 600 à 604](img/mdc-baie-haute-gauche.png)

## Remarques

- Les dessins de tous les panneaux, y compris 2 et 3, viennent de l'édition de 1972 : ce sont ceux de la série J (Apollo 17), dont la disposition des panneaux 2 et 3 n'est pas celle d'Apollo 8 (c'est ce que je suppose d'après la mention « Apollo J series » sur le dessin ; je n'ai pas comparé commande par commande). Ils donnent l'idée de la disposition, pas la position exacte de chaque interrupteur d'Apollo 8. Le DSKY du panneau 2 est illustré dans CMC.md et le MASTER ALARM du panneau 3 dans C&WS.md.
- Le dessin des panneaux 4, 5 et 6 est assemblé à partir de deux pages qui se recouvrent ; une légère déformation est possible.
- Le panneau 1 est aussi celui de 1972 ; il peut y avoir de petites différences avec Apollo 8.
- Le contenu des panneaux 15 et 16 vient aussi du dessin de 1972, et je n'ai pas trouvé leur contenu dans les documents de l'époque Block II.
- Je n'ai pas lu de légende de l'astérisque des panneaux 162 à 164, 350 et 382 : seule une note de la baie inférieure précise que le panneau 164 est caché derrière un volume de rangement. Je n'ai pas trouvé d'explication de l'astérisque de « 13* » dans la carte de navigation, ni de la liste exacte des panneaux sous 60x, 32x, 35x et 38x ; ils viennent du tutoriel Nulentout. Les sous-tableaux 1xx, 2xx et 3xx ne se recoupent pas un à un avec les plages du dessin de numérotation.
- Le manuel Block II ne donne en toutes lettres que « 100 à 199 = baie inférieure, 100 à 119 en haut à gauche, 120 à 139 en haut au centre ». Le reste de la logique (200 à droite, 300 à gauche, 400 bas de la cabine, 600 baie supérieure) vient du dessin de numérotation et des titres des planches ; je n'ai pas de texte qui l'énonce.
- La liste des panneaux par baie est tirée des planches de l'édition de 1972 : l'attribution de chaque numéro à sa baie est à vérifier.
- Je n'ai pas vérifié dans NASSP les touches de déplacement.
