# P00, CMC Idling

P00 est le programme d'attente du CMC, son état par défaut. Il maintient le calculateur prêt à recevoir un autre programme. Il indique à l'équipage que le CMC n'est engagé dans aucune routine ni aucun programme qui demande l'attention des astronautes. Il laisse le GNCS dans un état où l'équipage peut faire des manœuvres d'attitude manuelles sans souci particulier. Le tutoriel l'appelle « Ourson », et l'état d'attente « Go to the POOH ».

P00 n'est pas la veille : le CMC reste en fonctionnement complet. La veille est P06.

## Ce que fait P00

Pendant que P00 tourne, la routine d'intégration en vol libre maintient les vecteurs d'état du CSM et du LM extrapolés à l'heure présente, sauf si l'extrapolation est arrêtée. Deux modes existent :

| Mode | Comment l'obtenir | Effet |
|---|---|---|
| Extrapolation autorisée | V37 E 00 E | Mode ordinaire. Toutes les 10 minutes, le CMC teste s'il faut extrapoler. Si l'heure actuelle moins l'heure du vecteur d'état atteint au moins quatre pas de temps, le vecteur d'état du CSM est extrapolé par intégration précise jusqu'à environ l'instant présent, jamais au-delà. Sauf si le drapeau SURFFLAG est levé (V44 E), le vecteur du LM est extrapolé de façon à rester synchronisé avec celui du CSM. |
| Extrapolation inhibée | V96 E | V96 arrête l'extrapolation à la fin du pas de temps en cours et place P00 en attente. L'extrapolation reprend quand l'équipage ressélectionne P00 par V37 E 00 E. |

Les seuls affichages de P00 sont 00 dans la case PROG, V37 clignotant, et ceux que l'équipage a demandés.

*Remarques :*
- V96 sert aussi à terminer l'activité en cours et à lancer P00 : le guide dit qu'il arrête l'extrapolation et entre automatiquement en P00.
- Si V96 est utilisé pour arrêter l'intégration pendant la navigation de rendez-vous P20, la synchronisation des vecteurs d'état CSM et LM peut être perdue, et la matrice W peut devenir invalide. Il faut alors la réinitialiser avant de reprendre la navigation.
- Dans le LGC, SURFFLAG est levé automatiquement par P68 ; dans le CMC, il se lève à la main par V44.

## Quand l'utiliser

On sélectionne P00 chaque fois que le GNCS n'a d'autre tâche que de maintenir le vecteur d'état des deux véhicules. C'est le point de départ de la plupart des procédures et l'état dans lequel on revient après la plupart des programmes. Les manœuvres d'attitude peuvent se faire à la main ou en automatique. Pour éviter le blocage des cardans pendant une manœuvre manuelle, l'équipage surveille la sphère du FDAI, ou V16 N20 E pour suivre les angles des CDU.

Au premier démarrage du CMC, avant tout programme, le DSKY affiche PROG 00 et V37 clignotant : « je suis sous le contrôle de P00 et je suis disponible ». Dans le tutoriel, taper PRO à ce moment allume le voyant PROG, que RSET éteint.

## Ce qu'on ne peut faire que sous P00

Certains verbes ne s'exécutent que pendant P00 : si P00 ne tourne pas, ou si un autre verbe étendu, un affichage de marquage ou un affichage prioritaire est actif, le voyant OPR ERR s'allume.

| Verbe | Rôle | Déroulement |
|---|---|---|
| V49 E | Routine R62 : manœuvre d'attitude définie par l'équipage | V06 N22 clignotant : angles de cardan finaux voulus, au 0,01°. PRO si satisfaisant ; sinon V2x E, charger les angles extérieur, intérieur et moyen en R1, R2 et R3, puis PRO. R62 appelle ensuite R60. |
| R60 | Manœuvre d'attitude automatique, appelée par R62 ou R63 | V50 N18 clignotant : « effectuez la manœuvre automatique ». SC CONT sur CMC, mode CMC sur AUTO, puis PRO. V06 N18 s'affiche pendant la manœuvre. Si l'angle de cardan moyen commence à dépasser 70°, on reprend à la main avec le RHC. À la fin, ou dès que le RHC quitte son cran, V50 N18 revient. ENTR termine R60 et R62 et revient en P00 ; V34 E aussi ; PRO relance la manœuvre automatique. La vitesse de manœuvre est celle choisie lors du dernier R03. |
| V89 E | Routine R63 : attitude finale de rendez-vous | V06 N78 apparaît aussitôt, avec γ à zéro et ρ à zéro pour l'axe de suivi voulu en R1 et R2. Pour un autre axe du vaisseau, V24 E et charger les bonnes données. Le CMC calcule les angles de cardan pour l'instant présent plus une minute, puis les affiche par V06 N18 clignotant. PRO pour une manœuvre guidée par le calculateur, V32 E pour recycler à un moment ultérieur, V34 E pour terminer et revenir en P00. Appelable uniquement depuis P00. |
| V35 E | Test des voyants du DSKY | Tous les voyants s'allument pendant 5 s, puis le verbe se termine. Le guide indique un comportement limité quand P00 ne tourne pas, mais la phrase est tronquée dans le texte extrait. Un redémarrage pendant V35 peut mettre l'IMU en alignement grossier : le voyant NO ATT s'allume alors. |
| V43 E | Chargement des aiguilles d'erreur du FDAI | Conçu pour le contrôle au sol des aiguilles. On charge les angles voulus en R1, R2 et R3 (au 0,01° ; l'ordre des axes est à confirmer) et on observe la déflexion. L'angle maximal traité est 16,88°. L'affichage s'efface une fois les angles chargés et les aiguilles gardent leur indication. Pour recharger d'autres angles, par exemple zéro, retaper V43 E. |
| V91 E | Somme de contrôle de chaque banque mémoire | V05 N01 clignotant : R1 donne la somme des bits de la banque dont le numéro est en R2, et R3 le facteur de bourrage. PRO pour passer à la banque suivante, jusqu'à la banque 43. V34 E termine. |
| V41 N91 E | Alignement grossier des optiques (OCDU) | V21 N92 clignotant : charger l'angle d'arbre en R1 et l'angle de trunnion en R2 ; ou V33 E pour utiliser les valeurs stockées. Le CMC affiche V41 et pilote les optiques vers ces angles. |

*Remarques :*
- Le guide donne pour V41 N91 l'alarme 00115 (OPTICS MODE hors CMC : le mettre sur CMC, puis RSET) et l'alarme 00117 (optiques non disponibles : choisir un autre moment).
- Le texte extrait ne donne pas toutes les conditions d'erreur de V89 (conditions 1 à 3).
- Le guide dit que V43 peut être utilisé en vol : il faut d'abord mettre le code de configuration du DAP RCS à zéro par R03, puis taper V46 E pour passer en mode sans DAP. Cette précision est reprise telle quelle.

## Alarmes

Quand le voyant PROG s'allume, V05 N09 E affiche le code, sauf si le CMC l'a déjà fait. Après la correction, RSET éteint le voyant et l'alarme.

| Code | Signification | Que faire |
|---|---|---|
| 00115 | OPTICS MODE pas sur CMC pendant V41 N91 | Mettre le commutateur sur CMC, puis RSET. |
| 00117 | Optiques non disponibles pendant V41 N91 | Choisir un autre moment pour l'alignement grossier des optiques. |
| 01520 | V37 refusé : l'IMU est dans sa mise sous tension de 90 s, en cours de calage (cage), ou en cours de mise à zéro. Aussi refusé pour un programme autre que P00 après le démarrage du DAP de rentrée en P62, pendant l'intégration de P76 et P77, pendant P06, ou pendant l'intégration du vecteur d'état en P00 et en P20 (options 1, 2 et 5) | Attendre que le voyant COMP ACTY ne soit plus allumé en continu, ou que l'alignement de l'IMU soit fini, puis refaire V37. Depuis P06 ou P62 et P67, choisir P00 puis le programme voulu. |
| 00210 | IMU non en fonctionnement, lors de R02 en début de R63 | Mettre l'IMU sous tension avant V89. |
| 00220 | IMU non alignée, aucune REFSMMAT stockée, lors de R02 en début de R63 | Exécuter P51 avant V89. |
| 20430 | État-vecteur sous la surface, ou dépassement de calcul pendant l'extrapolation du vecteur d'état | Causes possibles : mauvais vecteur d'état, mauvais paramètres d'éphéméride. |

## Redémarrage

P00 est protégé contre les redémarrages. Pour un redémarrage complet du CMC, on utilise V36 E : il remet le CMC à zéro et initialise le FDAI n°1. Les procédures enchaînent ensuite sur la mise à jour du vecteur d'état (P27), la mise à zéro des angles de l'IMU (V41 N20), la saisie des angles de référence (V25 N07), puis P51 pour réaligner l'IMU. Le détail du redémarrage figure dans la fiche CMC.

## Programmes et routines liés

- **P06 :** la veille, à ne pas confondre avec P00.
- **R60, R62, R63 :** manœuvres d'attitude appelées depuis P00.
- **R02 :** contrôle de l'IMU, appelé par R63.
- **R03 :** chargement des données du pilote automatique, qui fixe la vitesse de manœuvre.
- **P20 :** si V96 arrête l'intégration pendant la navigation de rendez-vous, voir les remarques plus haut.
