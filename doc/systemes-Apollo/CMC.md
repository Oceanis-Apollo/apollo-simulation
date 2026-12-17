# CMC, Command Module Computer (et DSKY, AGC)

## Rôle

Le CMC est l'ordinateur de bord du module de commande, une instance de l'AGC (Apollo Guidance Computer). Il calcule la navigation, guide le vaisseau et pilote les manœuvres, avec le logiciel COLOSSUS gravé dans sa mémoire morte. Il ne faut pas le confondre avec le LGC, l'ordinateur du module lunaire, matériellement identique mais qui exécute LUMINARY.

Pour l'équipage, le CMC et le DSKY forment un seul ensemble : le DSKY est le clavier et l'écran par lesquels on parle à l'ordinateur. Le CMC fait partie du sous-système informatique (CSS), qui reçoit les données du sous-système inertiel (ISS, l'IMU) et des optiques.

## Le DSKY : ce qu'on voit et ce qu'on touche

Il y a deux DSKY, reliés au même CMC et qui affichent la même chose : l'un sur le panneau principal (panneau 2, appelé 2C dans le manuel *Displays and Controls*), l'autre au poste de navigation, dans la baie d'équipement inférieure (LEB).

![Le DSKY du panneau principal (photo du manuel Displays and Controls, panneau 2C) : voyants à gauche, afficheur à droite, clavier en bas](img/cmc-dsky-panneau2.png)

### Le clavier

Les procédures écrivent **V** pour VERB, **N** pour NOUN, **E** pour ENTR et **P** pour PRO.

| Touche | À quoi elle sert |
|---|---|
| VERB, puis 2 chiffres | Choisit l'action. Efface l'affichage du verbe, les deux chiffres suivants sont le code du verbe. |
| NOUN, puis 2 chiffres | Choisit la cible (la donnée concernée). Même fonctionnement. |
| ENTR (E) | Exécute le couple verbe-nom affiché. Rien ne se passe tant qu'on n'a pas appuyé dessus. Après une saisie de donnée, valide le mot saisi. |
| PRO (P) | « Poursuivre » : répond à une demande du programme (V50 clignotant, par exemple). Sert aussi à mettre le CMC en veille puis à le réveiller (voir plus bas). |
| CLR | Efface le registre en cours de saisie, avant ENTR. Appuyer plusieurs fois remonte aux registres précédents pour un chargement à plusieurs composantes. Sans effet après ENTR. |
| KEY REL | Rend l'afficheur au programme (voir « Quand un voyant s'allume »). |
| RSET | Éteint les voyants d'alarme OPR ERR, PROG, RESTART, STBY et UPLINK ACTY. |
| + et − | Signe d'une donnée décimale. |
| 0 à 9 | Chiffres des verbes, des noms et des données. |

Dans le manuel Block II du PGNCS et dans *Displays and Controls*, la touche PRO s'appelle STBY. C'est la même touche, et la photo ci-dessus montre bien PRO.

### L'afficheur

- **PROG** : numéro du programme en cours (2 chiffres). **VERB** et **NOUN** : code de l'action et de la cible, 2 chiffres chacun.
- **R1, R2, R3** : trois registres de 5 chiffres, précédés d'un signe. Un signe + ou − veut dire décimal ; sans signe, c'est de l'octal. Exemple : 139,45 s'affiche +13945.
- **COMP ACTY** : s'allume quand le calculateur est occupé. Tant qu'il est allumé en continu, certaines demandes sont refusées (voir V37 dans la fiche des verbes).
- **VERB et NOUN clignotants** : le programme attend quelque chose de l'équipage (une donnée à saisir, ou PRO / ENTR pour continuer).

### Les voyants

Le DSKY du CM a dix voyants. Le DSKY du LM en a deux de plus, ALT et VEL, que le CM n'utilise pas. Le tableau dit ce que signale chaque voyant et ce qu'on fait (les sources n'ont pas toujours le même libellé, voir les remarques en fin de fiche).

| Voyant | Il signale | Que faire |
|---|---|---|
| UPLINK ACTY | Un message complet est arrivé du sol par la liaison montante. | Rien. RSET l'éteint. |
| NO ATT | L'IMU ne peut pas servir de référence d'attitude (par exemple pendant un alignement grossier). | Rétablir la référence (fiche IMU). |
| STBY | Le CMC est en veille. | PRO pour le réveiller (voir « Mise en veille »). |
| KEY REL | Un programme veut afficher quelque chose alors que le clavier est occupé. | KEY REL. |
| OPR ERR | Séquence de touches incorrecte. | RSET, puis recommencer la saisie. |
| TEMP | La température de l'IMU est hors de la plage 126,3 à 134,3 °F. | Rien à faire au DSKY : voir la fiche IMU. |
| GIMBAL LOCK | L'angle du cardan moyen de l'IMU dépasse 70°. | Manœuvrer pour s'éloigner de la zone de blocage. |
| PROG | Le programme a détecté une difficulté de calcul : c'est une alarme. | V05 N09 E pour lire le code d'alarme, traiter la cause, puis RSET. |
| RESTART | Le CMC a détecté une panne matérielle ou logicielle passagère et s'est relancé. | RSET, puis vérifier que le programme en cours tourne. |
| TRACKER | Défaut d'un des coupleurs de données optiques (OCDU), ou mesure de distance VHF sans signal « données valides » en rendez-vous. | Voir les fiches des optiques. |

Le voyant rouge CMC du tableau d'alarmes (fiche C&WS) s'allume en même temps que certains de ces défauts.

## Alimentation et éclairage

| Quoi | Où | Rôle |
|---|---|---|
| G/N COMPUTER MNA et MNB | disjoncteurs du panneau 5 | Alimentent le CMC en 28 V continu, MNA depuis MAIN BUS A, MNB depuis MAIN BUS B. On les arme ensemble. |
| NUMERICS | rhéostat du panneau 8 (INTERIOR LIGHTS) | Règle la luminosité des chiffres verts des deux DSKY, de l'EMS et des chronomètres, et les éteint en bout de course. La LEB a son propre réglage NUMERICS, panneau 100. |
| INTEGRAL | rhéostat du panneau 5 (INTERIOR LIGHTS) | Éclairage des touches et des voyants (à 1/4 avant le lancement). |
| FLOOD | panneaux 5, 8 et 100 selon la phase | Éclairage d'ambiance de la cabine, indépendant du DSKY. |
| G/N PWR (AC1/AC2) | commutateur du panneau 5 | Alimente en alternatif l'éclairage du groupe guidage et navigation. Il ne désigne pas une source du CMC. |
| UP TLM (CM) | commutateur du panneau 2E | ACCEPT laisse passer les messages du sol vers le CMC, BLOCK les bloque. |

Quelques règles du manuel d'exploitation (SC012) :
- Le CMC doit être allumé avant qu'on mette l'IMU en fonctionnement, et allumé ou en veille avant qu'on mette l'IMU en veille. Le CMC se met donc sous tension en premier.
- Le CMC consomme 115 W en fonctionnement et 15 W en veille. En veille, seule la section 3 V (horloge) reste alimentée, ce qui économise environ 100 W.
- Il décrit les disjoncteurs 56 et 57 comme les deux disjoncteurs de fonctionnement de l'AGC. Je suppose qu'ils correspondent à G/N COMPUTER MNA et MNB, mais le manuel ne l'écrit pas.

## Utilisation pendant la mission

### Mise sous tension

La séquence suit la checklist de démarrage ; l'éclairage vient du tutoriel NASSP.
1. Éclairer le DSKY : rhéostat NUMERICS du panneau 8 vers BRT. Sans cela, l'écran reste éteint.
2. Armer les disjoncteurs G/N COMPUTER MNA et MNB (panneau 5).
3. À froid, RESTART et PROG s'allument : c'est le comportement normal. RSET les éteint. Le code d'alarme reste lisible avec V05 N09 E (R3 garde la dernière alarme).
4. Tester les voyants avec V35 E : tous les voyants et tous les segments s'allument environ 5 secondes. V35 n'est accepté que depuis P00 ; ailleurs, seul OPR ERR s'allume (à confirmer dans NASSP).
5. V37 E 00 E pour mettre le CMC en attente (P00).

Dans NASSP, si le CMC avait été laissé en veille, l'écran allumé montre le voyant STBY. Après avoir armé les disjoncteurs, PRO affiche PROG 00 et VERB 37 clignotant, et allume NO ATT ; le tutoriel éteint ce dernier avec RSET.

### Le dialogue de base

On tape VERB, deux chiffres, NOUN, deux chiffres, puis ENTR. Un verbe ou un nom déjà affiché reste valable : pour changer seulement la cible, on retape NOUN et ses chiffres, puis ENTR. Une erreur avant ENTR se corrige en retapant VERB ou NOUN.

Exemples (tutoriel NASSP) :
- **V16 N65 E** : temps de mission en continu (R1 heures, R2 minutes, R3 secondes). Compare avec le MISSION TIMER, juste à gauche du DSKY.
- **V16 N43 E** : latitude, longitude, altitude.
- **V16 N73 E** : altitude, vitesse, incidence. Utile pour contrôler une attitude prograde ou rétrograde.
- **V06 E** : fige l'affichage courant. V16 rafraîchit l'affichage deux fois par seconde, V06 affiche la valeur à l'instant de la validation.
- **V37 E 00 E** : retour au programme d'attente P00.

Quand une donnée à l'écran ne sert plus, V37 E 00 E nettoie l'affichage.

### Saisir une donnée

Quand un verbe demande une donnée, VERB et NOUN clignotent et le registre à charger est vide.
- On saisit 5 caractères par registre. Les caractères en trop sont ignorés.
- Une donnée décimale commence par + ou −, et doit comporter ses 5 chiffres (on ne peut pas supprimer les zéros de tête). Une donnée octale n'a pas de signe et peut omettre ses zéros de tête.
- On ne mélange pas octal et décimal dans un même verbe.
- ENTR valide chaque mot saisi.
- 8 et 9 ne sont acceptés que dans une donnée décimale, + et − qu'avant le premier chiffre. Sinon, OPR ERR s'allume.
- Si on se trompe, CLR efface le registre avant ENTR. Une fois ENTR pressé, il faut recommencer le verbe.
- Une demande de chargement se termine toujours par ENTR (dernier mot), PRO (poursuivre avec les anciennes données, V33) ou V34 (arrêter). Sinon le programme qui l'a lancée risque de ne plus pouvoir être rappelé.

Pendant un affichage ou une saisie, toute touche pressée (sauf RSET) empêche les programmes d'utiliser le DSKY : on garde la main sur l'afficheur. Quand on a fini, on appuie sur KEY REL pour le rendre au programme.

### Quand un voyant s'allume

Voir le tableau des voyants. Les cas fréquents :
- **OPR ERR** : RSET, puis refaire la saisie.
- **KEY REL** : on a gardé le clavier alors qu'un programme veut afficher ; KEY REL.
- **PROG** : V05 N09 E, noter les codes (R1, R2, R3 : premier, deuxième et dernier ; R3 contient toujours le dernier), traiter la cause, puis RSET. Exemple (guide d'exploitation du DSKY) : pendant la sélection d'étoile, 00405 ou 00407 veut dire que l'étoile ne convient pas ; RSET, roulis de 180°, puis V32 E et PRO pour reprendre la séquence de marquage.
- **RESTART** : RSET. Un redémarrage peut aussi venir d'une tension d'alimentation hors tolérance ou d'une panne de l'oscillateur.

### Mise en veille et réveil

P06 met le CMC en veille quand on ne s'en sert pas pendant longtemps. La veille réduit la consommation (15 W au lieu de 115 W) mais l'horloge continue.

1. **V37 E 06 E** : le DSKY affiche V50 N25 clignotant, R1 = 00062 (« appuyez sur PRO »).
2. **PRO** : l'afficheur s'efface et STBY s'allume.
3. Si le CMC doit rester éteint longtemps, on peut aussi couper les deux disjoncteurs G/N COMPUTER et mettre le rhéostat NUMERICS sur OFF (tutoriel NASSP).

Un programme déjà lancé continue de tourner en veille. Le tutoriel le montre avec P15 : l'écran est éteint, la manœuvre se déroule à l'heure prévue.

Pour réveiller le DSKY : **PRO**, puis **RSET**, puis n'importe quelle commande (par exemple V16 E N95 E pour suivre la TLI en cours). Si le programme de mise en veille n'a pas été lancé, PRO commande au contraire de poursuivre sans donnée.

Pour abandonner un programme en cours, V34 E, puis V37 E 00 E. Certains ne s'arrêtent plus ainsi : le tutoriel signale que la séquence de TLI, une fois programmée, ne peut plus être arrêtée par V34 E.

### Redémarrage (V36 E)

V36 E est un redémarrage à froid (« fresh start ») : il réinitialise le logiciel de contrôle des programmes et le système clavier-afficheur, et les procédures initialisent aussi le FDAI 1. Elles enchaînent ensuite sur la mise à jour du vecteur d'état (P27), la mise à zéro des angles IMU et la saisie des angles de référence (REFSMMAT). On l'emploie, par exemple, si la sphère du FDAI ne tourne plus après une coupure électrique.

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

## Remarques et points à confirmer

- **Libellés des voyants selon les sources :**
  - GIMBAL LOCK : 70° dans le manuel d'exploitation et dans *Displays and Controls*, 75° dans le manuel Block II du PGNCS. J'ai retenu 70°.
  - TRACKER : défaut d'un coupleur optique dans *Displays and Controls* et le manuel d'exploitation ; « non utilisé » dans le manuel du PGNCS.
  - PROG : difficulté de calcul (manuel d'exploitation) ou échec d'un contrôle de programme (manuel PGNCS) ; *Displays and Controls* écrit que l'ordinateur demande une information, ce qui ne correspond pas à l'usage des checklists, où PROG est une alarme.
- **NO ATT et RSET :** le manuel d'exploitation ne cite pas NO ATT parmi les voyants que RSET éteint. Le tutoriel NASSP et la présentation du DSKY disent que RSET l'éteint. À vérifier dans NASSP.
- **Disjoncteurs 56 et 57 :** le manuel d'exploitation les présente comme utilisés ensemble, ce qui va avec l'armement simultané de MNA et MNB. Le manuel technique parle d'une seule voie à la fois. Je n'ai pas tranché, et le lien entre 56/57 et MNA/MNB reste une supposition.
- **INTEGRAL et NUMERICS :** *Displays and Controls* donne NUMERICS sur le panneau 8 et INTEGRAL sur le panneau 5, comme les procédures. Le manuel Block II place INTEGRAL sur MDC-8 et sur LEB-100 pour les DSKY ; je ne l'ai pas retenu.
- **BRIGHT/DIM des voyants d'alarme :** je n'ai trouvé cet interrupteur dans aucun manuel. Les procédures ne mentionnent qu'un interrupteur DIM de l'éclairage intérieur (choix des projecteurs 1 ou 2 sur le panneau 8).
- **Perte de mémoire à la coupure :** les manuels fournis ne disent pas si la mémoire vive est perdue quand on coupe les disjoncteurs. Ce qu'ils montrent, c'est qu'un redémarrage exige de recharger le vecteur d'état et les angles de référence. Le cas d'Apollo 13 reste à vérifier dans un document de référence.
- **Notation V37 :** les fiches écrivent « V37 E nn E », la présentation du DSKY écrit « V37 Nnn E ». À confirmer dans NASSP.
- **Source de la description générale du DSKY :** la présentation d'amateur (COUSSINI, 2006) n'est pas un document officiel ; les voyants et les touches ci-dessus sont recoupés avec le manuel d'exploitation Block II et *Displays and Controls*.
- **Panneau 229 :** écarté. Les procédures placent les disjoncteurs de l'ordinateur sur le panneau 5, et le panneau 229 ne concerne que l'EPS et la pyrotechnie.
