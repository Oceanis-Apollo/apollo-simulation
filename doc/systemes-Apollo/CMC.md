# CMC, Command Module Computer (et DSKY, AGC)

## Rôle

Le CMC est l'ordinateur de bord du module de commande. C'est une instance de l'AGC (Apollo Guidance Computer), le système informatique complet développé par le MIT. Il calcule la navigation, guide le vaisseau et pilote les manœuvres. Le CMC exécute le logiciel COLOSSUS, gravé dans sa mémoire morte (Core Rope). Il ne faut pas le confondre avec le LGC, l'ordinateur du module lunaire, qui est matériellement identique mais exécute le logiciel LUMINARY.

Du point de vue de l'astronaute, le CMC, le DSKY et l'AGC forment un seul ensemble : l'ordinateur et l'interface par laquelle on lui parle. Le DSKY est l'interface ; le CMC est l'ordinateur qu'elle commande.

Le CMC fait partie du sous-système informatique (CSS, Computer SubSystem), qui comprend le calculateur et le DSKY. Le sous-système inertiel (ISS) et les optiques lui fournissent les données de navigation.

## Le DSKY

Le DSKY (Display and Keyboard) est l'interface entre l'équipage et l'ordinateur. Il se compose de trois parties : un panneau de voyants, un écran d'affichage et un clavier de saisie. Il y en a deux, l'un sur le panneau principal (panneau 2) et l'autre dans la baie d'équipement inférieure (LEB). Ce sont deux interfaces pour le même ordinateur : elles sont reliées au même CMC et affichent les mêmes informations.

Le nom vient de l'anglais *Display and Keyboard*. Le DSKY est une conception d'Eldon Hall, du MIT, qui a dû créer un ordinateur assez petit pour un vaisseau spatial.

### Panneau de voyants

Le panneau du CMC comporte dix voyants : UPLINK ACTY, TEMP, NO ATT, GIMBAL LOCK, STBY, PROG, KEY REL, RESTART, OPR ERR et TRACKER. Le LGC en ajoute deux, ALT et VEL, pour le module lunaire.

- **UPLINK ACTY** : des informations arrivent à l'ordinateur depuis la Terre.
- **NO ATT** : le sous-système inertiel ne peut pas fournir de référence de position. On l'éteint avec RSET.
- **STBY** : l'ordinateur est en mode d'attente. On l'éteint avec PRO.
- **KEY REL** : conflit entre l'ordinateur, qui veut afficher une information, et l'astronaute, qui saisit des données. On l'éteint avec KEY REL.
- **OPR ERR** : erreur de saisie. On l'éteint avec RSET.
- **TEMP** : la température du sous-système inertiel dépasse les normes.
- **GIMBAL LOCK** : l'angle de cardan moyen fourni par le sous-système inertiel dépasse 70 degrés.
- **PROG** : l'ordinateur signale une erreur, qui est transmise au centre de contrôle.
- **RESTART** : l'ordinateur redémarre.
- **TRACKER** : le couplage du sous-système optique est défaillant.

### Écran d'affichage

L'écran montre le programme en cours (PROG, par exemple 68), le verbe (VERB) et le nom (NOUN), puis trois registres de mémoire, R1, R2 et R3. Le témoin COMP ACTY clignote quand l'ordinateur travaille.

Les valeurs des registres sont signées : un signe + ou - précède une donnée décimale. Un nombre sans signe est en format octal. Par exemple, 139,45 s'affiche +13945.

### Clavier de saisie

- **VERB** et **NOUN** : indiquent respectivement l'action et la cible.
- **Chiffres 0 à 9, + et -** : saisissent un programme, une action, une cible ou une donnée numérique.
- **CLR** : efface le registre en cours de saisie.
- **PRO** (représentée par P dans la documentation) : procède à l'action ou indique à l'ordinateur de cesser le mode d'attente.
- **ENTR** (représentée par E) : exécute la fonction en cours, ou valide la saisie de données.
- **KEY REL** : éteint le voyant KEY REL.
- **RSET** : éteint les voyants OPR ERR et NO ATT après une erreur de saisie.

### Syntaxe des commandes

Une commande est formée d'une action (VERB) et d'une cible (NOUN). Par exemple, pour afficher l'heure d'allumage (TIG), on tape V06 N33 E : V06 signifie « afficher en format décimal d'une manière statique » et N33 désigne « heure d'allumage ». Le temps restant avant l'allumage s'affiche avec N40.

Les listes de verbes et de noms sont des références, et elles ne sont pas propres à un programme. Un même verbe peut être associé à plusieurs cibles, et une même cible à plusieurs actions.

Une fois une donnée inscrite, on peut la réutiliser sans la retaper. Si l'équipage a déjà tapé V06 N18, il suffit ensuite de taper V06 E pour afficher la deuxième fonction qui utilise le même verbe, ou N40 E pour une fonction qui utilise la même cible.

### Exemple d'appel de programme

Le programme P42, qui gère la propulsion de l'APS du module lunaire, illustre les appels. Après V37 E 42 E, l'écran affiche V50 N18 (procéder à l'auto-manœuvre FDAI). On appuie sur PRO, puis V06 E affiche les informations de la manœuvre en cours, et N40 E le temps restant avant l'allumage. Une fois l'allumage autorisé (V99 N40, puis PRO), l'ordinateur affiche la vitesse relative des axes tridimensionnels. Le programme se termine par V37, qui permet d'en démarrer un nouveau.

Cet exemple provient d'une présentation du DSKY faite par un amateur (COUSSINI, 2006), non d'un manuel officiel. Il décrit le fonctionnement général du DSKY ; les numéros de programme et de cible sont ceux du module lunaire. La source note l'appel « V37 N42 E » ; cette note suit la notation « V37 E 42 E » utilisée dans les fiches de programmes.

## Alimentation électrique et redondances

Le CMC fonctionne en 28 volts continus, fournis par le bus principal. Le manuel d'exploitation du module de commande (SM2A-03-SC012) donne les détails suivants.

- **Commande de fonctionnement :** les disjoncteurs 56 et 57 alimentent l'AGC en fonctionnement normal. Ils sont donnés comme deux disjoncteurs utilisés ensemble.
- **Veille :** la veille passe par le commutateur de mode de l'AGC, qui réduit la consommation. Un commutateur de la face avant de l'AGC applique une alimentation partielle (veille) ou complète, selon sa position.
- **Deux sections internes :** une section à +13 V alimente les DSKY et une partie de la logique, une section à +3 V alimente la synchronisation et la logique. En veille, seule la section à +3 V fonctionne.
- **Disjoncteurs de bord :** les procédures de pré-lancement nomment ces disjoncteurs G/N COMPUTER MNA et MNB, sur le panneau 5, et l'équipage les arme ensemble. MNA prend le courant sur MAIN BUS A, MNB sur MAIN BUS B.
- **Interrupteur G/N PWR (AC1) :** le commutateur G/N PWR du panneau 5 se place sur AC1 ou AC2 et alimente le variateur d'éclairage de la PSA. Il ne désigne pas une source alternative du CMC (voir remarques).

*Remarques :*
- Le manuel montre les disjoncteurs 56 et 57 comme deux disjoncteurs utilisés ensemble. Il ne confirme donc pas la règle « une seule voie à la fois » tirée du manuel technique. Les deux informations sont à concilier, je n'ai pas tranché.
- Le numéro de panneau des disjoncteurs 56 et 57 n'est pas donné dans les extraits du manuel. Le lien avec les disjoncteurs MNA et MNB du panneau 5 reste à confirmer.
- Le commutateur G/N POWER du panneau 100 a les positions IMU et OPTICS, comme vu dans la fiche IMU. Il n'alimente pas le CMC.

## Modes de fonctionnement

- **P00 (attente) :** le CMC est alimenté, mais n'exécute aucun calcul particulier. On y passe avec V37 E 00 E. C'est le point de départ de la plupart des procédures.
- **P06 (mise en veille) :** alternative à P00, prévue quand le CMC ne sera pas utilisé pendant longtemps. On tape V37 E 06 E ; le DSKY demande de cliquer sur PRO, ce qui efface les champs et allume le témoin de veille. Un second PRO réactive l'ordinateur.
- **Redémarrage (V36 E) :** V36 E remet le CMC à zéro et initialise le FDAI 1. Les procédures enchaînent ensuite sur la mise à jour du vecteur d'état (P27), la mise à zéro des angles IMU et la saisie des angles de référence (REFSMMAT).

## Luminosité du DSKY

Il y a deux DSKY, un sur le panneau principal (panneau 2) et un dans la LEB, reliés au même CMC. Leurs réglages de luminosité sont séparés, parce qu'ils sont sur des panneaux différents.

- **NUMERICS :** intensité des afficheurs verts. Le DSKY du panneau principal se règle sur le panneau 8 (INTERIOR LIGHTS, cont NUMERICS) ; celui de la LEB sur le panneau 100 (LEB LIGHTS, cont NUMERICS).
- **INTEGRAL :** rétroéclairage des touches et des voyants, réglé sur le panneau 5 (INTERIOR LIGHTS, cont INTEGRAL), sur « 1/4 » avant le lancement.
- **FLOOD :** éclairage d'ambiance de la cabine, réglé sur les panneaux 5, 8 et 100 selon la phase de vol. Ce n'est pas un réglage propre au DSKY.

*Remarques :*
- Le manuel Block II confirme que les disjoncteurs LMDC AC1 et LEB AC2, sur le RHEB-226, alimentent les variateurs des panneaux 8 et 100 pour l'éclairage des DSKY.
- Le même manuel donne le commutateur INTEGRAL sur MDC-8 et sur LEB-100 pour les DSKY, alors que nos procédures le placent sur le panneau 5 : à concilier.
- Le commutateur BRIGHT / DIM des voyants d'alarme, cité dans tes notes, n'apparaît pas dans les manuels fournis.

## Verbes, noms et routines de référence

Le CMC dispose d'une liste fixe de verbes (l'action), de noms (la cible) et de routines (le code interne). Ces listes ne changent pas d'une mission à l'autre : un même verbe a la même signification dans un programme comme dans un autre. Les tableaux ci-dessous viennent des fiches de données du CMC fournies.

### Verbes principaux

| Verbe | Signification |
|---|---|
| V01 à V05 | Afficher une ou plusieurs composantes en octal dans R1, R2 ou R3 |
| V06 | Afficher en décimal dans R1, R2 ou R3 (format statique) |
| V11 à V15 | Surveiller une ou plusieurs composantes en octal (mise à jour continue) |
| V16 | Surveiller en décimal (mise à jour continue), par exemple V16 N20 pour les angles IMU |
| V21 à V25 | Charger une ou plusieurs composantes dans R1, R2 ou R3 |
| V27 | Afficher une zone de mémoire fixe |
| V32 à V36 | Recycler le programme (V32), poursuivre sans saisie au DSKY (V33), arrêter la fonction (V34), tester les voyants (V35), redémarrage à froid (V36) |
| V37 | Changer de programme (mode majeur) |
| V40 | Remettre à zéro les angles des résolveurs (CDU) |
| V41 | Alignement grossier des CDU |
| V42 | Alignement fin de l'IMU |
| V43 | Charger les aiguilles d'erreur d'attitude de l'IMU (FDAI) |
| V50 | Demande une action à l'équipage (PRO pour procéder) |
| V51 | Demande une marque à l'équipage |
| V59 | Demande un calibrage |
| V82 | Afficher les paramètres orbitaux |
| V83, V85 | Afficher les paramètres de rendez-vous |
| V99 | Demande d'activer un moteur |

Détail des verbes V01 à V37 : [V-reguliers](CMC-programmes/V-reguliers.md) (affichage, surveillance, chargement, V32 à V37, lecture de la mémoire).  
Verbes étendus IMU et optiques (V40, V41, V42, V43, V65, V92) et règles communes des verbes étendus : [V-IMU-et-optiques](CMC-programmes/V-IMU-et-optiques.md).  
Verbes étendus DAP et manœuvres (V46, V48, V49, V58, V60 à V64, V94) : [V-DAP-et-manoeuvres](CMC-programmes/V-DAP-et-manoeuvres.md).  
Verbes étendus marques et suivi (V50 à V54, V56, V57, V59, V67, V80, V81, V86 à V88, V93) : [V-marques-et-suivi](CMC-programmes/V-marques-et-suivi.md).  
Verbes étendus affichages, routines et arrêt de l'intégration (V82, V83, V85, V89, V90, V91, V96) : [V-affichages-et-routines](CMC-programmes/V-affichages-et-routines.md).  
Verbes étendus chargement et système (V44, V45, V47, V55, V66, V68, V69, V70 à V75, V78, V97, V99) : [V-chargement-et-systeme](CMC-programmes/V-chargement-et-systeme.md).  

### Noms principaux

Les noms désignent la cible. Quelques exemples issus des fiches :

- **N33 :** heure d'allumage (TIG).
- **N40 :** temps depuis l'allumage ou l'extinction, et ΔV accumulé.
- **N41 :** azimut et élévation de la cible.
- **N42 :** apogée, périgée et ΔV requis.
- **N43 :** latitude, longitude et altitude.
- **N46 :** configuration du pilote automatique.
- **N47 :** masse du vaisseau.
- **N49 :** écart de position et de vitesse.
- **N50 :** erreur d'amerrissage, périgée et temps de vol.

Noms système et adresses (N01 à N10, N12, N15, N25 à N27, N46, N47) : [N-systeme-et-adresses](CMC-programmes/N-systeme-et-adresses.md)  
Noms temps (N11, N13, N16, N24, N31 à N39, N65) : [N-temps](CMC-programmes/N-temps.md)  
Noms angles, attitudes et optiques (N05, N17 à N22, N41, N48, N51, N70, N71, N87 à N89, N91 à N96) : [N-angles-et-optiques](CMC-programmes/N-angles-et-optiques.md)  
Noms vitesses, orbite, rendez-vous et rentrée (N40, N42 à N45, N49, N50, N52 à N64, N66 à N69, N72 à N86, N90, N97 à N99) : [N-vitesses-orbite-et-rendez-vous](CMC-programmes/N-vitesses-orbite-et-rendez-vous.md)  

Le nom N20 n'apparaît pas dans les extraits disponibles, mais il est utilisé avec V16 pour lire les angles IMU.

### Routines principales

Les routines sont des sous-programmes, des gestes réutilisés par plusieurs programmes : par exemple vérifier l'IMU (R02), orienter le vaisseau (R60), intégrer le vecteur d'état (R41). Un programme appelle la routine dont il a besoin, qui travaille, affiche parfois des données à l'équipage, puis rend la main. L'équipage peut aussi en lancer certaines avec un verbe étendu (V82 pour R30, V83 pour R31, V85 pour R34, V90 pour R36, V89 pour R63, V48 pour R03, V57 pour R21, V54 pour R23). Le numéro de la routine apparaît surtout dans les tables d'alarmes, qui indiquent quelle routine a déclenché chaque code, et dans certains drapeaux internes (R53FLAG, R57FLAG).

Les numéros suivent des familles :
- **R0x :** routines de base (R00 arrêt, R02 contrôle de l'IMU, R03 chargement des données du pilote automatique, R05 antenne en bande S).
- **R2x :** suivi de rendez-vous (marques de visée R21 à R23).
- **R3x :** affichages (R30 paramètres orbitaux, R31 et R34 paramètres de rendez-vous, R36 écart hors plan) et synchronisation d'horloge (R33).
- **R4x :** poussée (R40 panne de poussée du SPS, R41 intégration du vecteur d'état).
- **R5x :** alignement de l'IMU et optiques (R50 alignement grossier, R52 positionnement automatique des optiques, R53 marque de visée, R54 affichage des données de visée, R55 torquage des gyros, R56 visée de secours, R57 calibrage des optiques).
- **R6x :** manœuvres d'attitude (R60 manœuvre, R61 attitude de suivi, R62 manœuvre définie par l'équipage, R63 attitude finale de rendez-vous).

Routines citées dans les fiches de programmes :

- **[R00](CMC-programmes/R00-arret-automatique-final.md) :** point d'arrêt qui affiche V37 clignotant et attend le choix d'un programme.
- **[R02](CMC-programmes/R02-controle-IMU.md) :** contrôle de l'état de l'IMU (en marche et alignée), appelé par P40, P41, P47, P52 et R63.
- **[R03](CMC-programmes/R03-donnees-DAP.md) :** chargement des données du pilote automatique (V48), à refaire après chaque changement de configuration.
- **[R05](CMC-programmes/R05-antenne-bande-S.md) :** antenne en bande S (V64, angles en N51) ; fiche très courte, source insuffisante.
- **[R21](CMC-programmes/R21-marque-de-suivi-de-rendez-vous.md) :** marques au sextant sur le LM en rendez-vous (P20).
- **[R22](CMC-programmes/R22-traitement-des-donnees-de-suivi.md) :** traitement des marques et des distances VHF, mise à jour du vecteur d'état (V87, V88, V06 N49).
- **[R23](CMC-programmes/R23-marque-de-secours-COAS.md) :** marques de rendez-vous avec le COAS (V54, V06 N94, V53 N45).
- **[R30](CMC-programmes/R30-parametres-orbitaux.md) :** affichage des paramètres orbitaux (V82) : apogée, périgée, temps de chute libre.
- **[R31](CMC-programmes/R31-parametres-rendez-vous-1.md) :** paramètres de rendez-vous n°1 (V83, N54) : distance, vitesse de rapprochement, thêta.
- **[R33](CMC-programmes/R33-synchronisation-horloges.md) :** synchronisation des horloges CMC et LGC (liée à V55, hypothèse).
- **[R34](CMC-programmes/R34-parametres-rendez-vous-2.md) :** paramètres de rendez-vous n°2 (V85, N53) : distance, vitesse de rapprochement, phi.
- **[R36](CMC-programmes/R36-ecart-hors-plan.md) :** écart hors plan de rendez-vous (V90), pour viser des orbites coplanaires.
- **[R40](CMC-programmes/R40-panne-de-poussee-SPS.md) :** poussée trop faible du SPS (V97 N40 clignotant) ; choix entre continuer (PRO), arrêter et retenter (ENTR) ou abandonner (V34 E).
- **[R41](CMC-programmes/R41-integration-vecteur-etat.md) :** intégration du vecteur d'état jusqu'au démarrage d'AVERAGEG, appelée par P15, P40, P41, P47, P61 et P62.
- **[R50](CMC-programmes/R50-alignement-grossier.md) :** alignement grossier de l'IMU, appelé par P52 et P54 (V50 N25 00013 puis PRO).
- **[R52](CMC-programmes/R52-positionnement-automatique-optiques.md) :** positionnement automatique des optiques (V06 N92), alarme 00404 si le tourillon dépasse 90°.
- **[R53](CMC-programmes/R53-marque-de-visee.md) :** marque de visée au sextant ou au télescope (V51, V50 N25 00016, V01 N71).
- **[R54](CMC-programmes/R54-affichage-donnees-de-visee.md) :** écart entre l'angle réel et l'angle mesuré après deux marques (V06 N05).
- **[R55](CMC-programmes/R55-torquage-des-gyros.md) :** alignement fin de l'IMU par torquage des gyros (V06 N93), appelée par P52 et P54.
- **[R56](CMC-programmes/R56-marque-ligne-de-visee-alternative.md) :** marque de visée avec le COAS (V06 N94, V53), appelée par P53 et P54.
- **[R57](CMC-programmes/R57-etalonnage-des-optiques.md) :** étalonnage des optiques dans P23 (V59, V06 N87).
- **[R60](CMC-programmes/R60-manoeuvre-attitude.md) :** manœuvre d'attitude automatique ou manuelle (V50 N18 clignotant), appelée par R61, R62, R63, P40 et P41.
- **[R61](CMC-programmes/R61-attitude-de-suivi.md) :** attitude de suivi du LM pendant P20 ; appelle R60 si l'écart dépasse 10°.
- **[R62](CMC-programmes/R62-manoeuvre-equipage.md) :** manœuvre définie par l'équipage (V49, N22), depuis P00.
- **[R63](CMC-programmes/R63-attitude-finale-rendez-vous.md) :** attitude finale de rendez-vous (V89, N78 puis N18), depuis P00.

*Remarques :*
- Le texte extrait des fiches est bruité par la reconnaissance optique. Les verbes du tableau ci-dessus sont ceux qui se lisent sans ambiguïté ; le détail des autres est dans les fiches V-.
- Les drapeaux, comme REFSMFLG ou V37 FLAG, sont décrits dans les fiches. Je n'ai pas détaillé leur sens dans cette version.
- Les canaux d'entrée et de sortie, avec leurs bits, sont aussi décrits dans les fiches, mais ils ne sont pas repris ici.

## Programmes

Un programme est un mode de fonctionnement du CMC, que l'équipage appelle en tapant V37 E, puis le numéro du programme, puis E (par exemple V37 E 42 E pour P42). Le numéro s'affiche alors dans la case PROG. Un programme n'est pas une action ni une cible : il désigne ce que le CMC exécute à un moment donné. Le logiciel est gravé dans la mémoire morte COLOSSUS, et les données que les programmes manipulent sont dans la mémoire vive.

| Programme | Rôle | Source | Statut |
|---|---|---|---|
| [P00](CMC-programmes/P00-attente.md) | Attente : le CMC est prêt à recevoir une commande, V37 E 00 E y ramène | Exploite DSKY, COLOSSUS | Confirmé |
| [P01](CMC-programmes/P01-initialisation.md) | Alignement de l'IMU en phase de pré-lancement ; sert aussi à reprendre après l'erreur 210 (V37 E 01 E) | COLOSSUS, pré-lancement | Confirmé |
| [P02](CMC-programmes/P02-gyrocompassage.md) | Gyrocompassage en pré-lancement : nivellement de la plateforme puis alignement en azimut | E-2448 | Confirmé |
| [P03](CMC-programmes/P03-verification-optique.md) | Vérification optique du gyrocompassage, par visée de deux cibles | E-2448 | Confirmé |
| [P06](CMC-programmes/P06-mise-en-veille.md) | Mise en veille : le CMC reste alimenté, les calculs s'arrêtent ; PRO maintenue en sort | Exploite DSKY, E-2448 | Confirmé |
| P07 | Test des systèmes au sol (V92 lance le test de performance de l'IMU) ; pas de fiche : sources trop courtes | COLOSSUS, AC Electronics | À confirmer |
| [P11](CMC-programmes/P11-surveillance-insertion.md) | Surveillance du lancement et de l'insertion en orbite ; invoqué au décollage, il engage V16 N62 | AS-205, COLOSSUS, E-2448 | Confirmé |
| [P15](CMC-programmes/P15-injection-translunaire.md) | Surveillance et pilotage de secours de l'injection translunaire (TLI) du SIVB | E-2448, Tutoriel CSM 2 | À confirmer |
| [P17](CMC-programmes/P17-recherche-TPI.md) | Recherche de la TPI (transfert à énergie minimale, périapside sûr) | AC Electronics, carte COLOSSUS | À confirmer |
| [P20](CMC-programmes/P20-navigation-rendez-vous.md) | Suivi universel et navigation de rendez-vous : contrôle de l'attitude ou de l'orientation des optiques pour acquérir une cible | Exploite DSKY, E-2448 | Confirmé |
| [P21](CMC-programmes/P21-reperage-au-sol.md) | Détermination de la trace au sol : latitude, longitude et altitude prédites à une heure donnée, plus paramètres de trajectoire (N73) | E-2448, Exploite DSKY | Confirmé |
| [P22](CMC-programmes/P22-navigation-orbitale.md) | Navigation orbitale : marques optiques sur un amer lunaire ou le site d'atterrissage (traitées au sol dans la rev. 4) | E-2448, Exploite DSKY | Confirmé |
| [P23](CMC-programmes/P23-navigation-cislunaire.md) | Navigation cislunaire : visées étoile-horizon ou étoile-amer au sextant pour mettre à jour le vecteur d'état | E-2448 | Confirmé |
| [P24](CMC-programmes/P24-optique-asservie-en-vitesse.md) | Suivi d'amer à basse altitude avec asservissement de vitesse ; marques envoyées au sol | E-2448 | Confirmé |
| [P27](CMC-programmes/P27-mise-a-jour-CMC.md) | Mise à jour du CMC par liaison montante ou au DSKY : vecteur d'état, REFSMMAT, ΔV externe, horloge (verbes V70 à V73) | Exploite DSKY, E-2448 | Confirmé |
| [P29](CMC-programmes/P29-heure-de-longitude.md) | Heure de passage du CSM ou du LM sur une longitude donnée | E-2448 | Confirmé |
| [P30](CMC-programmes/P30-delta-V-externe.md) | Programmation d'une poussée ΔV externe | Exploite DSKY | Confirmé |
| [P31](CMC-programmes/P31-ajustement-hauteur.md) | Ciblage de la manœuvre d'ajustement de hauteur (HAM) avant la séquence coelliptique (COLOSSUS 3) ; guidage de Lambert dans COLOSSUS 2A et selon les anciens documents | E-2448, AC Electronics, Exploite DSKY, carte COLOSSUS | À confirmer |
| [P32](CMC-programmes/P32-sequence-coelliptique.md) | Ciblage de la manœuvre CSI (début de la séquence coelliptique) du CSM actif | E-2448 | Confirmé |
| [P33](CMC-programmes/P33-hauteur-differentielle-constante.md) | Ciblage de la manœuvre CDH (hauteur différentielle constante) et recherche de l'heure du TPI | E-2448 | Confirmé |
| [P34](CMC-programmes/P34-initiation-transfert.md) | Ciblage de la manœuvre TPI (initiation du transfert, interception de Lambert) | E-2448 | Confirmé |
| [P35](CMC-programmes/P35-correction-transfert.md) | Correction à mi-parcours pendant le transfert (TPM) | E-2448 | Confirmé |
| [P36](CMC-programmes/P36-changement-de-plan.md) | Ciblage du changement de plan 90° après la CSI | E-2448 | Confirmé |
| [P37](CMC-programmes/P37-retour-sur-terre.md) | Ciblage d'un retour sur Terre (carburant minimal, temps minimal, site ajusté) | E-2448 | Confirmé |
| [P38](CMC-programmes/P38-ciblage-SOR.md) | Ciblage du rendez-vous sur orbite stable (SOR), phases 1 et 2 | AC Electronics (COLOSSUS 2A) | À confirmer |
| [P39](CMC-programmes/P39-correction-SOR.md) | Correction de mi-parcours du rendez-vous sur orbite stable (SOM) | AC Electronics (COLOSSUS 2A) | À confirmer |
| [P40](CMC-programmes/P40-manoeuvre-SPS.md) | Poussée du moteur SPS pour un ΔV donné | Exploite DSKY | Confirmé |
| [P41](CMC-programmes/P41-manoeuvre-RCS.md) | Poussée aux RCS | Exploite DSKY | Confirmé |
| [P47](CMC-programmes/P47-moniteur-de-poussee.md) | Moniteur de poussée : ΔV acquis pendant une poussée non guidée par le GNCS | E-2448, Exploite DSKY | Confirmé |
| [P51](CMC-programmes/P51-orientation-IMU.md) | Détermination de l'orientation de la plateforme de l'IMU par visée de deux étoiles ou corps célestes | E-2448 | Confirmé |
| [P52](CMC-programmes/P52-realignement-IMU.md) | Réalignement de l'IMU, avec les options 1 à 4 | Exploite DSKY | Confirmé |
| [P53](CMC-programmes/P53-orientation-IMU-secours.md) | Détermination de l'orientation de l'IMU avec un viseur de secours (COAS), si le bouton MARK ou les optiques sont en panne | E-2448, Exploite DSKY | Confirmé |
| [P54](CMC-programmes/P54-realignement-IMU-secours.md) | Réalignement de l'IMU avec un viseur de secours (COAS), version de secours de P52 | E-2448, Exploite DSKY | Confirmé |
| [P61](CMC-programmes/P61-P67-rentree.md) | Préparation de rentrée (impact prévu, EMS) | AC Electronics, RETOUR DE MISSION | À confirmer |
| [P62](CMC-programmes/P61-P67-rentree.md) | Séparation CM/SM et manœuvre de pré-entrée | AC Electronics, RETOUR DE MISSION | À confirmer |
| [P63](CMC-programmes/P61-P67-rentree.md) | Initialisation de la rentrée, détection de 0,05 g | AC Electronics, RETOUR DE MISSION | À confirmer |
| [P64](CMC-programmes/P61-P67-rentree.md) | Guidage de rentrée après 0,05 g | AC Electronics, RETOUR DE MISSION | À confirmer |
| [P65](CMC-programmes/P61-P67-rentree.md) | Guidage d'upcontrol (rebond) | AC Electronics | À confirmer |
| [P66](CMC-programmes/P61-P67-rentree.md) | Phase balistique de la rentrée | AC Electronics | À confirmer |
| [P67](CMC-programmes/P61-P67-rentree.md) | Phase finale de la rentrée (guidage jusqu'à 1 000 ft/s) | AC Electronics, RETOUR DE MISSION | À confirmer |
| [P72](CMC-programmes/P72-ciblage-LM-CSI.md) | Ciblage de la CSI exécutée par le LM (version LM de P32) | E-2448 | Confirmé |
| [P73](CMC-programmes/P73-ciblage-LM-CDH.md) | Ciblage de la CDH exécutée par le LM (version LM de P33) | E-2448 | Confirmé |
| [P74](CMC-programmes/P74-ciblage-LM-TPI.md) | Ciblage du TPI exécuté par le LM (version LM de P34) | E-2448 | Confirmé |
| [P75](CMC-programmes/P75-ciblage-LM-TPM.md) | Ciblage de la correction à mi-parcours exécutée par le LM (version LM de P35) | E-2448 | Confirmé |
| [P76](CMC-programmes/P76-delta-V-cible.md) | Mise à jour du vecteur d'état du LM après sa poussée | E-2448 | Confirmé |
| [P77](CMC-programmes/P77-delta-V-impulsionnel.md) | Mise à jour du vecteur d'état du CM après une poussée non surveillée par AVERAGEG | E-2448 | Confirmé |
| [P79](CMC-programmes/P79-rendez-vous-final.md) | Phase finale du rendez-vous : axe +X sur le LM, puis R31 (distance, vitesse, theta) | E-2448 | Confirmé |
| [P77, P78, P79 (COLOSSUS 2A)](CMC-programmes/P77-P79-LM-COLOSSUS-2A.md) | Ciblage LM : recherche de TPI, SOR, SOM (numérotation différente de COLOSSUS 3) | AC Electronics | À confirmer |

*Remarques :*
- La table des programmes de COLOSSUS est difficile à lire dans le texte extrait ; l'ordre des libellés pour P03 à P07 est confirmé par le tableau du manuel AC Electronics (P00, P01, P02, P03, P06, P07).
- Les manuels ne donnent pas le même libellé pour P21 : « détermination des paramètres orbitaux » dans le guide d'exploitation, « repérage au sol » dans la table de COLOSSUS.
- Les programmes ci-dessus sont ceux documentés dans les manuels fournis. Ils ne disent pas lesquels ont été réellement appelés pendant Apollo 8 ; cette information doit venir du classeur Excel.
- P42 (propulsion APS) est un programme du module lunaire et n'est pas détaillé ici. Les programmes P72 à P79 tournent dans le CMC, pour des manœuvres exécutées par le LM ; ils ont leurs fiches.

### Logique de numérotation des programmes

Le numéro d'un programme indique la phase de vol à laquelle il appartient, d'après le tableau d'AC Electronics (COLOSSUS 2A) :

| Dizaine | Phase | Exemples |
|---|---|---|
| P0x | Pré-lancement et service | P00 attente, P01 à P03 alignement au sol, P06 veille, P07 test des systèmes |
| P1x | Lancement | P11 surveillance de l'insertion, P15 TLI |
| P2x | Navigation en vol libre | P20 à P24, P27 mise à jour, P29 |
| P3x | Ciblage avant poussée | P30 à P39 |
| P4x | Poussée | P40 SPS, P41 RCS, P47 moniteur de poussée |
| P5x | Alignement de l'IMU | P51 à P54 |
| P6x | Rentrée | P61 à P67 |
| P7x | Ciblage d'un autre véhicule (le LM) | P72 à P79 |

Il y a des exceptions : P17 (recherche de TPI) est rangé avec le lancement dans ce tableau, et P27 (mise à jour) avec la navigation. Le logiciel du LM (LUMINARY) a une numérotation voisine mais pas identique (par exemple P42 est la poussée de l'APS).

### Versions du logiciel

Les fiches s'appuient sur deux versions de COLOSSUS : COLOSSUS 3 (guide E-2448 rév. 4, avec LUMINARY 1E) et COLOSSUS 2A (manuel AC Electronics d'Apollo 11). Elles diffèrent par endroits : P31 est la HAM dans COLOSSUS 3 et le guidage de Lambert dans COLOSSUS 2A ; P77 et P79 changent de fonction ; P15, P24, P29 et P36 n'existent pas dans COLOSSUS 2A ; P17, P38 et P39 existent dans COLOSSUS 2A mais pas dans COLOSSUS 3. La version chargée dans NASSP reste à confirmer.

## Points à confirmer

- **Panneau 229 :** écarté. Les procédures placent les disjoncteurs de l'ordinateur sur le panneau 5, et le panneau 229 ne concerne que les systèmes électriques (EPS) et pyrotechniques. La note d'origine, qui le place dans la LEB, n'est pas retenue sur ce point.
- **Alimentation simultanée :** le manuel SC012 présente les disjoncteurs 56 et 57 comme utilisés ensemble, ce qui va dans le sens des notes. Le manuel technique indique une seule voie à la fois. Les deux informations restent à concilier.
- **Source du DSKY :** la description générale du clavier et des voyants vient d'une présentation d'amateur (COUSSINI, 2006), qui cite le guide officiel d'Apollo 15 et le logiciel Luminary 1E. Elle n'est pas un document officiel ; elle est à citer comme telle.
- **Consommation :** le manuel SC012 donne 115 W pour l'AGC en fonctionnement et 15 W en veille, soit une réduction d'environ 100 W. Ces chiffres remplacent la fourchette précédemment retirée faute de source.
- **Touche STBY :** les manuels utilisent la touche PRO pour la mise en veille, pas une touche STBY du DSKY. Corrigé.
- **P00 n'est pas la veille :** P00 est le programme d'attente. La veille est P06.
- **Extinction et perte de mémoire :** le manuel montre qu'un redémarrage exige de recharger le vecteur d'état et les angles de référence. Les notes disent que la mémoire vive est perdue si on coupe les disjoncteurs ; cette conséquence est une connaissance générale, non vérifiée dans les extraits. Le cas d'Apollo 13 est lui aussi à vérifier dans un document de référence.
- **Bouton CAUTION/WARNING BRIGHT/DIM :** cet interrupteur n'apparaît pas dans les extraits consultés. Les procédures ne mentionnent qu'un interrupteur DIM de l'éclairage intérieur. À vérifier.
- **Panneau 5 pour le réglage du DSKY :** les notes disent que le potentiomètre se trouve sur le panneau 5 et sur le panneau 100. Les procédures donnent le panneau 8 pour NUMERICS. Corrigé.
- **Voyant NO ATT :** le manuel dit seulement qu'il s'allume quand il n'y a pas de référence inertielle. La phrase « on l'éteint avec RSET » vient de la présentation d'amateur et reste à vérifier.
- **Notation V37 :** les fiches écrivent « V37 E nn E ». La présentation d'amateur écrit « V37 Nnn E ». À confirmer dans NASSP.
