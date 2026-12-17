# FDAI, Flight Director Attitude Indicator

Le FDAI est la sphère d'attitude et directeur de vol du tableau de bord principal. Le vaisseau en possède deux, identiques : le n°1 sur le panneau 1 (appelé 1C dans *Displays and Controls*), le n°2 sur le panneau 2 (2B). Chacun rassemble trois informations :

- **l'attitude totale** du vaisseau, montrée par la sphère ;
- **l'erreur d'attitude**, c'est-à-dire l'écart entre l'attitude actuelle et une attitude visée, montrée par trois aiguilles orange autour de la sphère ;
- **les vitesses de rotation**, montrées par trois aiguilles sur le cadran.

Le FDAI ne mesure rien lui-même. Il affiche ce que lui envoient les systèmes de navigation et de stabilisation. Ce qu'on y lit dépend donc de ce qu'on lui a branché.

## À quoi servent les deux FDAI, l'IMU et le GDC

Le vaisseau possède deux moyens indépendants de connaître son attitude, et chaque FDAI peut être relié à l'un ou à l'autre.

- **L'IMU (Inertial Measurement Unit)** est la plate-forme inertielle du système de guidage et de navigation. C'est un cadre monté sur cardans, stabilisé par des gyroscopes : il garde une orientation fixe dans l'espace pendant que le vaisseau tourne autour de lui. L'attitude est lue sur les angles des cardans. C'est la référence la plus précise, et le calculateur (CMC) s'en sert pour guider le vaisseau. Voir la fiche IMU.
- **Le GDC (Gyro Display Coupler, « coupleur d'affichage gyroscopique »)** appartient au système de stabilisation et de contrôle (SCS), le système de secours. Il n'a pas de plate-forme. Il reçoit les vitesses de rotation mesurées par les gyroscopes des BMAG (Body Mounted Attitude Gyros, gyroscopes fixés à la structure) et les additionne dans le temps pour reconstituer des angles d'attitude. Le GDC part donc d'une attitude qu'on lui impose et ne fait que suivre les rotations depuis ce point. Il est moins précis, et l'équipage peut le recaler à volonté.

La configuration standard exploite cette dualité : le FDAI n°1 est relié à l'IMU, le FDAI n°2 est relié au GDC. Le premier sert à surveiller la plate-forme et sa zone de blocage (voir plus bas). Le second est « libre » : l'équipage y règle l'attitude de son choix, par exemple un zéro local pour une manœuvre. Si l'IMU est perdue ou mal alignée, le GDC reste utilisable. Et si l'un des deux FDAI tombe en panne, l'autre prend la relève.

Pourquoi la sphère ne reçoit pas directement le bloc 1 des BMAG : ses gyroscopes d'attitude ne donnent pas une orientation, mais l'écart entre leur position actuelle et leur position de repos. Ils ne savent donc pas où se trouve le vaisseau dans l'espace, seulement de combien il a tourné depuis qu'ils ont été libérés. C'est pourquoi ce signal alimente les aiguilles d'erreur, et que la sphère passe par le GDC, qui additionne les rotations à partir d'une référence imposée. *Interprétation : le manuel Block II décrit ce fonctionnement sans en donner la raison.*

Les deux systèmes ne mesurent pas la même chose. L'IMU garde une plate-forme stabilisée par gyroscopes et montée sur cardans : elle reste orientée par rapport au repère inertiel, ce qui en fait la référence la plus précise, mais ses cardans peuvent se bloquer (voir plus bas). Les BMAG (Body Mounted Attitude Gyros) sont au contraire fixés directement à la structure, sans plate-forme. Ils mesurent seulement les rotations du vaisseau, et le GDC les additionne dans le temps pour reconstituer une attitude. Ils sont donc plus simples et plus robustes, mais ils dérivent : l'attitude du GDC doit être recalée de temps en temps.

D'où viennent les informations selon leur type :

| Information | Sources possibles |
|---|---|
| Attitude (sphère) | IMU ou GDC, au choix selon les commutateurs |
| Vitesses (aiguilles de vitesse) | Gyroscopes BMAG du SCS, ensemble 2 en général |
| Erreur (aiguilles d'erreur) | CMC, BMAG 1, ou écart avec les molettes ATTITUDE SET (voir plus bas) |

## L'attitude, par rapport à quoi ?

Une orientation n'a de sens que par rapport à un repère. Le FDAI en utilise plusieurs, selon ce qu'on lui a branché.

### Le repère inertiel de l'IMU (REFSMMAT)

C'est le repère par défaut. Un vaisseau spatial en orbite n'a pas d'horizon naturel : « ailes à plat, tangage et lacet nuls » ne veut pas dire grand-chose entre deux astres. Apollo utilise donc un repère fixe par rapport aux étoiles. Il est défini par une matrice appelée **REFSMMAT** (Reference to Stable Member Matrix), qui fixe l'orientation de la plate-forme de l'IMU dans l'espace. L'attitude affichée sur la sphère est celle du vaisseau mesurée dans ce repère.

- Il y a **plusieurs REFSMMAT au cours d'une mission**, adaptées aux phases du vol. Le calculateur en stocke certaines, qu'on peut rappeler (programmes P52 ou P54, option REFSMMAT). D'autres sont calculées en temps réel pour une seule manœuvre : pour une poussée du moteur, le programme P40 calcule un repère dans lequel l'attitude voulue correspond au « triple zéro », et P52 ou P54 (option « preferred ») y aligne la plate-forme. La sphère affiche alors 000, 000, 000 quand le vaisseau est bien orienté pour la poussée, ce qui permet de reprendre la main facilement si le pilote automatique diverge.
- **Pourquoi la sphère s'incline vers « le sol » sans que rien ne cloche** : le repère est fixe par rapport aux étoiles, pas à la Terre. Sur une orbite, le vaisseau tourne par rapport au repère inertiel sans que le pilote ne manœuvre. Il ne faut pas lire la sphère comme un horizon d'avion.
- Les angles se lisent aussi sur le DSKY (V16 N20, angles de cardan de l'IMU). La sphère et les nombres montrent la même chose.

### Le repère local du GDC

Le GDC n'a aucun repère propre. Le pilote lui impose une attitude de départ au moyen des molettes ATTITUDE SET et du poussoir GDC ALIGN, puis il suit les rotations à partir de là. L'usage le plus courant est le « triple zéro » : on remet la sphère à 000 000 000 dans l'orientation où se trouve le vaisseau, et la référence devient locale (« dans l'attitude où j'étais »). Une autre habitude est de caler le GDC sur l'attitude de l'IMU, pour avoir les deux sphères d'accord. Comme le GDC intègre des vitesses mesurées, il dérive lentement et peut être recalé à tout moment.

### Les autres contributeurs

- **ORDEAL** (Orbital Rate Display, Earth And Lunar) : en orbite circulaire autour de la Terre ou de la Lune, l'unité fait tourner la sphère en tangage d'un tour par orbite. La sphère se comporte alors comme un horizon artificiel : tangage nul = axe du vaisseau parallèle à l'horizon local. L'ORDEAL ne change que l'affichage. Voir la fiche ORDEAL.
- **Le CMC** n'intervient pas sur la sphère, seulement sur les aiguilles d'erreur (voir ci-dessous). Il lit en revanche l'attitude de l'IMU ou du GDC (selon le commutateur CMC ATT).
- **L'EMS et son indicateur de roulis (RSI)** : à la rentrée atmosphérique, le GDC fournit le roulis par rapport à l'axe de stabilité (axe de la trajectoire, autour duquel on roule pour gérer la portance). Il n'est pas exprimé dans le repère inertiel. Voir la fiche EMS.

### Qu'est-ce que « l'erreur » ?

L'aiguille d'erreur ne dit pas où l'on est : elle dit **de combien on est loin d'une attitude visée**. L'attitude visée dépend de la source choisie (commutateur SOURCE) :

- **CMC** : l'attitude visée est celle que le calculateur commande, par exemple celle que lui impose un programme de poussée ou la V49. L'écart est mesuré entre les angles de cardan de l'IMU et les angles commandés au CMC. L'erreur est donc exprimée dans le repère de l'IMU.
- **ATT SET** : l'attitude visée est celle que le pilote affiche sur les molettes ATTITUDE SET. L'écart est mesuré par rapport à l'attitude de l'IMU ou du GDC, selon le commutateur ATT SET. Dans le premier cas la cible est dans le repère inertiel de l'IMU. Dans le second, elle est dans le repère local du GDC.
- **GDC** (source nommée « GDC » du commutateur SOURCE) : les aiguilles montrent le décalage du gyroscope BMAG 1 par rapport à sa position de repos : combien le vaisseau a tourné depuis que les gyroscopes ont été libérés. Cela n'a de sens que si le gyroscope est libre. C'est un indicateur de dérive de court terme, utile pour tenir une attitude à la main.

Dans tous les cas, l'aiguille indique le sens dans lequel il faut tourner pour la ramener à zéro : on pousse la commande de rotation du côté où elle est déviée (indication « fly-to »).

## Lire le FDAI

On regarde d'abord la sphère, puis les aiguilles de vitesse et d'erreur.

### La sphère : l'attitude

La sphère ressemble à un globe terrestre, mais elle ne se lit pas comme lui.

- **L'équateur de la sphère** est le plan où le tangage est nul. Il sépare les tangages vers le haut (zone claire) des tangages vers le bas (zone noire).
- **Le tangage** se lit sur les grands demi-cercles : celui qui passe sous le symbole d'aile inversé est le tangage à l'instant de la lecture. Les demi-cercles de tangage convergent.
- **Le lacet** se lit sur les petits cercles, de la même façon. Les petits cercles de lacet sont parallèles.
- **Les chiffres** sont tronqués : 3 se lit 30, 33 se lit 330.
- **Le roulis** se lit avec l'index de roulis (le gros triangle blanc) sur les graduations du pourtour. La sphère tourne dans son plan quand le vaisseau roule.
- **Le clair et le noir** : le haut et le bas sont une convention, valable à l'instant où on regarde. Un demi-tour en roulis les échange.

![Sphère du FDAI annotée : index de roulis, graduations, zones rouges, rotations](img/fdai-sphere-lecture.png)

*La sphère avec un roulis de +25°, un tangage de +30° et un lacet de +60°. Figure de TECHNOLOGIE 2.*

![FDAI n°1 et DSKY en V16 N20](img/fdai-et-dsky-n20.png)

*Le FDAI et le DSKY en V16 N20 (angles de cardan de l'IMU) : roulis 345,63°, tangage 064,40°, lacet 041,74°. La sphère montre la même attitude que les nombres. Figure du Tutoriel CSM 1.*

### Les zones rouges et le blocage des cardans

Quand la sphère est reliée à l'IMU, ses zones rouges indiquent le blocage des cardans de la plate-forme : lacet de la sphère entre 75° et 90°, et entre 270° et 285°. Quand une zone rouge s'approche du centre de la sphère, le blocage approche.

- Le voyant GIMBAL LOCK du DSKY s'allume dès que le cardan moyen dépasse 70°, donc avant l'entrée dans la zone rouge.
- Au blocage, la sphère du FDAI relié à l'IMU se fige et l'IMU perd sa référence. Dans NASSP, le FDAI relié au GDC ne se fige pas : le tutoriel le montre en poussant le vaisseau vers la zone rouge, et la sphère du GDC contourne l'attitude critique. Une fois la référence de l'IMU perdue, le pilote automatique n'asservit plus l'attitude.
- C'est la raison d'être de la configuration standard : le FDAI n°1 sur l'IMU permet de voir arriver la zone rouge.

### Les aiguilles de vitesse et d'erreur

- **Vitesses de rotation** : trois aiguilles (flèches noires) sur les bords du cadran. Roulis (roll) en haut, tangage (pitch) à droite, lacet (yaw) en bas. Elles montrent la vitesse à laquelle le vaisseau tourne en ce moment, quelle que soit la source de la sphère.
- **Erreurs d'attitude** : trois longues aiguilles orange sur la sphère. Elles montrent l'écart avec l'attitude visée (voir « Qu'est-ce que l'erreur ? » plus haut).
- Les deux sortes d'aiguilles sont des indications « fly-to » : leur déplacement indique le sens dans lequel il faut pousser la commande de rotation pour ramener l'écart ou la vitesse à zéro. Un écart positif se lit vers le bas pour le tangage, vers la gauche pour le lacet et le roulis.

![FDAI n°1 avec les aiguilles d'erreur déviées](img/fdai-aiguilles-erreur.png)

*Le FDAI n°1 quand le DAP corrige l'attitude : les aiguilles d'erreur (orange) sont décalées du centre. La flèche verte, ajoutée par l'auteur du tutoriel, montre de quel côté l'attitude visée est décalée. Figure du Tutoriel CSM 2.*

### Les échelles

| Position de SCALE | Erreur, pleine échelle | Vitesse, pleine échelle |
|---|---|---|
| 5/1 (haut) | 5° sur les trois axes | 1 °/s sur les trois axes |
| 5/5 (centre) | 5° sur les trois axes | 5 °/s sur les trois axes |
| 50/10 ou 50/15 (bas) | 50° en roulis, 15° en tangage et en lacet | 50 °/s en roulis, 10 °/s en tangage et en lacet |

On choisit la sensibilité maximale pour les manœuvres fines. Pour une grande manœuvre, on prend l'échelle large, puis on resserre quand on approche de l'attitude visée. Les graduations des aiguilles de tangage et de lacet sont au zéro, à 1/3, à 2/3 et à la pleine échelle. Celles du roulis sont au zéro, à 1/2 et à la pleine échelle.

## Les sélections : commutateurs et molettes

![Panneau 1 : le FDAI n°1 et ses commutateurs (SCALE, SELECT, SOURCE, ATT SET, CMC ATT), les molettes ATTITUDE SET, BMAG MODE et les interrupteurs ENTRY (dessin du guide d'entraînement G&C, vaisseau 103)](img/fdai-panneau1.png)

*Panneau 1*

| Commande | Positions | Effet |
|---|---|---|
| **SELECT** | 1/2, 1, 2 | Choisit le FDAI qui fonctionne. En 1, le n°2 est éteint (drapeau OFF, sphère inerte). En 2, c'est le n°1. En 1/2, les deux fonctionnent. |
| **SOURCE** | CMC, ATT SET, GDC | Choisit ce que montrent les aiguilles d'erreur (effet seulement si SELECT est sur 1 ou 2). |
| **ATT SET** | IMU, GDC | Choisit la référence d'attitude comparée aux molettes ATTITUDE SET. |
| **SCALE** | trois positions | Pleine échelle des aiguilles d'erreur et de vitesse. |
| **CMC ATT** | IMU, GDC | À laisser sur IMU : c'est la condition pour que l'attitude totale s'affiche sur un FDAI. Sur GDC, les sphères perdent leur alimentation. *Displays and Controls* précise que la position GDC était prévue en secours mais n'est pas utilisée. |
| **BMAG MODE** (ROLL, PITCH, YAW) | RATE 2, ATT 1/RATE 2, RATE 1 | Choisit les gyroscopes qui fournissent les vitesses de rotation. Les vitesses viennent toujours du bloc 2, sauf si on met le BMAG 1 en secours. |
| **Molettes ATTITUDE SET** (3, une par axe) | | Affichent l'attitude voulue (compteurs ROLL, PITCH, YAW). |
| **GDC ALIGN** (poussoir du panneau ATTITUDE SET) | | Envoie au GDC l'attitude affichée sur les molettes : le GDC se cale dessus. |
| **FDAI/GPI POWER** (panneau 7) | 1, 2, BOTH | Met sous tension le FDAI n°1, le n°2 ou les deux. |

Le commutateur SCALE se lit sur la plaque par un couple « erreur / vitesse » : 5/1, 5/5 et 50/15 ou 50/10.

![Commutateurs FDAI SCALE, SELECT, SOURCE et ATT SET dans NASSP](img/fdai-commutateurs.png)

*Figure du Tutoriel CSM 1 : 1 = SELECT, 2 = SOURCE, 3 = ATT SET, 4 = SCALE.*

### Qui montre quoi

Avec SELECT sur 1/2, le FDAI n°1 est relié à l'IMU et le n°2 au GDC (configuration standard). Chaque FDAI peut aussi être choisi seul avec SELECT sur 1 ou 2 ; l'autre est alors éteint. « Indif. » signifie que la position du commutateur est sans effet.

| SELECT | SOURCE | ATT SET | FDAI n°1 : attitude | FDAI n°1 : erreur | FDAI n°2 : attitude | FDAI n°2 : erreur |
|---|---|---|---|---|---|---|
| 1/2 | Indif. | Indif. | IMU | CMC | GDC | BMAG 1 |
| 1 | CMC | Indif. | IMU | CMC | OFF | OFF |
| 1 | GDC | Indif. | GDC | BMAG 1 | OFF | OFF |
| 1 | ATT SET | IMU | IMU | IMU/ASCP | OFF | OFF |
| 1 | ATT SET | GDC | GDC | GDC/ASCP | OFF | OFF |
| 2 | CMC | Indif. | OFF | OFF | IMU | CMC |
| 2 | GDC | Indif. | OFF | OFF | GDC | BMAG 1 |
| 2 | ATT SET | IMU | OFF | OFF | IMU | IMU/ASCP |
| 2 | ATT SET | GDC | OFF | OFF | GDC | GDC/ASCP |

- **IMU** : l'attitude vient de la plate-forme inertielle.
- **GDC** : l'attitude vient du coupleur de gyroscopes.
- **CMC** : les aiguilles d'erreur sont pilotées par le calculateur ; leur écart dépend du programme en cours (le DAP par exemple).
- **BMAG 1** : les aiguilles montrent le décalage du gyroscope BMAG 1 par rapport à sa position de repos. L'affichage n'a de sens que si le gyroscope est libéré.
- **IMU/ASCP** : écart entre l'attitude de l'IMU et celle des molettes ATTITUDE SET. En amenant les aiguilles à zéro avec les molettes, on lit sur les compteurs la référence inertielle de la plate-forme.
- **GDC/ASCP** : écart entre l'attitude du GDC et celle des molettes. Cette source sert à manœuvrer à la main vers une nouvelle attitude affichée sur les molettes.

### Manœuvrer avec les aiguilles d'erreur

Les aiguilles se décalent du côté où se trouve l'attitude visée. Pour revenir dessus, on pousse la commande de rotation dans le sens où l'aiguille est déviée (« fly-to »). Le tutoriel écrit au contraire qu'il faut « contrer du côté opposé aux aiguilles » (voir les remarques).

### Régler la sphère

- **Remettre la sphère à zéro (« triple zéro »)** : mettre les trois molettes ATTITUDE SET à zéro, ATT SET sur GDC, puis appuyer sur GDC ALIGN. On obtient une référence locale commode, par exemple pour la séparation d'avec le S-IVB.
- **Imposer une attitude** : même procédure avec les angles voulus sur les molettes.
- **Recaler le GDC sur l'IMU** : copier les angles de l'IMU sur les molettes, puis appuyer sur GDC ALIGN (checklist GDC Alignment to IMU).
- **Pendant l'appui sur GDC ALIGN**, toutes les autres entrées du GDC sont inhibées. Avec EMS ROLL en haut, le même poussoir fait tourner l'indicateur de roulis de l'EMS avec la molette de lacet (voir la fiche EMS).
- **Faire dévier les aiguilles sans bouger le vaisseau** : V43 charge des erreurs dans les aiguilles, surtout pour des tests au sol (fiche V43).
- **Horizon local** : sur une orbite circulaire, l'unité ORDEAL fait tourner la sphère en tangage d'un tour par orbite, pour qu'elle serve d'horizon artificiel (fiche ORDEAL). Quand l'ORDEAL n'est pas utilisé, ses deux commutateurs FDAI doivent être sur INRTL et le commutateur EARTH sur PWR OFF, sinon la sphère n'affiche pas correctement l'attitude inertielle (SYSTÈMES APOLLO).

## Mise en service

### Alimentation

- Le commutateur FDAI/GPI POWER du panneau 7 met les FDAI sous tension (1, 2 ou BOTH). Le drapeau OFF d'un FDAI disparaît quand il est alimenté et sélectionné.
- Selon SYSTÈMES APOLLO, le FDAI n°1 reçoit du courant continu par le bus MNA (disjoncteur du panneau 5) et du courant alternatif par le disjoncteur AC1 du groupe STAB CONT SYSTEM (panneau 8). Le FDAI n°2 reçoit du courant continu par le bus MNB et du courant alternatif par le disjoncteur AC2.

### Ordre général

1. Mettre les FDAI sous tension (FDAI/GPI POWER).
2. Laisser SELECT sur 1/2 et CMC ATT sur IMU : FDAI n°1 sur l'IMU, n°2 sur le GDC.
3. Attendre que l'IMU soit utilisable (le voyant du DSKY signalant l'absence de référence d'attitude est éteint) et alignée (P01 avant le lancement, P51/P52 ensuite).
4. Régler le GDC : triple zéro, ou recalage sur l'IMU avec GDC ALIGN.
5. Choisir l'échelle selon la phase (SCALE).

### Dans les checklists d'Apollo 8

- **Prime Crew Prelaunch Checklist** : les deux FDAI sont vérifiés avec les molettes ATT SET (162°, 90°, 0°, puis des écarts volontaires pour contrôler le sens des aiguilles), puis la sphère est rétablie à 162°, 90°, 0°.
- **Launch Checklist** : échelle 5/5 au départ, 50/10 après l'allumage du S-II, pour que les aiguilles ne sortent pas de l'échelle.
- **Insertion Checklist** et sous-checklists GDC Alignment to IMU et SCS Attitude Ref Comp Check : le GDC est recalé sur l'IMU.

## Remarques

- Les figures viennent du guide d'entraînement G&C de 1967 (dessin du panneau 1), de TECHNOLOGIE 2 (pages 38 et 39) et des Tutoriels CSM 1 (pages 34 et 36) et 2 (page 134). Elles montrent ce que voit l'équipage ; je n'ai gardé aucun schéma électrique ou théorique.
- **Repère de l'attitude :** le manuel Block II décrit la sphère de l'IMU comme une attitude dans le repère inertiel de la plate-forme (REFSMMAT). TECHNOLOGIE 2 écrit au contraire qu'en standard l'orientation est donnée par rapport à la trajectoire de vol. Je n'ai pas suivi ce passage : il contredit le manuel et le Tutoriel CSM 2, qui insiste sur le repère inertiel.
- **Source GDC du commutateur SOURCE :** le Block II décrit trois origines des erreurs (CMC, BMAG 1 non bloqué, GDC), alors que le tableau de SYSTÈMES APOLLO parle de « BMAG 1 ». J'ai gardé le tableau et la description du décalage du gyroscope. L'écart entre les deux libellés n'est pas réconcilié.
- **Échelle 50/10 ou 50/15 :** les deux écritures désignent la même position. Le manuel Block II donne 15° d'erreur pour le tangage et le lacet (50° en roulis) et 10 °/s de vitesse (50 °/s en roulis).
- **Sens des aiguilles :** le manuel Block II et *Displays and Controls* disent que les aiguilles sont « fly-to » : on pousse la commande dans le sens de l'aiguille. Le Tutoriel CSM 2 écrit de « contrer du côté opposé aux aiguilles », ce qui contredit sa propre explication (l'aiguille se décale du côté de l'attitude visée). J'ai suivi le manuel, à vérifier dans NASSP.
- **Seuils de blocage :** les zones rouges vont de 75° à 90° de lacet de la sphère (manuel Block II). Le voyant GIMBAL LOCK du DSKY s'allume à 70° (manuel d'exploitation et *Displays and Controls*), 75° dans le manuel du PGNCS. Le guide E-2448 donne 85° pour le blocage, et TECHNOLOGIE 2 un témoin à 20° du blocage dans un alignement par V41 N20. Ces valeurs ne se recoupent pas toutes ; je ne les ai pas réconciliées.
- Le tableau « Qui montre quoi » suit SYSTÈMES APOLLO. Le manuel Block II confirme ses lignes principales (attitude IMU sur le FDAI n°1 et GDC sur le n°2 avec SELECT sur 1/2, erreurs CMC et BMAG 1) mais n'en donne pas le détail.
- **Ordre de mise en service :** la liste est une synthèse de la fiche, pas une procédure officielle. Les procédures exactes sont dans les checklists.

*Sources : manuel Block II (contrôle d'attitude), guide d'entraînement G&C de 1967, Displays and Controls, TECHNOLOGIE 2, SYSTÈMES APOLLO, Tutoriel CSM 1 et 2, Launch Checklist et Prime Crew Prelaunch Checklist d'Apollo 8.*
