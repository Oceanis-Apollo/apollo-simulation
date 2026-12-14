# P40, Service Propulsion System (SPS) Maneuver

P40 gère une manœuvre au moteur SPS commandée par le CMC. Pendant la poussée, il tient à jour le vecteur d'état du CSM, guide la direction de poussée pour atteindre la vitesse voulue, coupe le moteur au bon moment et affiche l'avancement de la manœuvre. On l'utilise pour les grandes manœuvres de changement d'orbite, avec un ajustement fin manuel aux RCS à la fin. Pour une petite manœuvre aux RCS, on utilise P41.

P40 s'emploie quand la vitesse à gagner est suffisante pour que le moteur brûle au moins le temps minimal testé, soit 0,5 s dans la version décrite. La poussée du SPS est d'environ 20 500 lb.

## Avant de l'appeler

- L'IMU est sous tension et alignée ; sinon R02 déclenche les alarmes 00210 (ISS non en marche) ou 00220 (orientation IMU inconnue).
- La routine de chargement du pilote automatique (R03) a été exécutée.
- Un programme de ciblage P3x a été exécuté, par exemple P30. Il fixe les paramètres de poussée.
- Après le P3x, ne pas choisir un autre P3x, P7x ou P23 avant la poussée : ils utilisent les mêmes cases mémoire et détruiraient les paramètres. Ne pas accepter non plus de marques optiques ou VHF en P20 (options 0 ou 4) entre le P3x et P40.
- On l'appelle assez tôt avant l'allumage pour avoir le temps d'armer le SPS et le TVC et d'exécuter l'attitude. Le contrôleur MINKEY peut aussi le sélectionner automatiquement.

## Séquence de touches et affichages

| Moment | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 40 E | P40 s'affiche. R02 vérifie l'IMU. Le CMC calcule la vitesse à gagner initiale, la direction de poussée et l'orientation IMU préférée. |
| Attitude | V50 N18 clignotant : angles de cardan voulus, OGA (roulis) en R1, IGA (tangage) en R2, MGA (lacet) en R3 | PRO, avec SC CONT sur CMC et mode CMC sur AUTO, pour faire manœuvrer le pilote automatique RCS | Routine R60. Pendant la manœuvre, V06 N18 affiche les angles finaux. |
| Fin de l'attitude | V50 N18 de nouveau | ENTR pour sortir de R60 | Le manuel indique que l'équipage peut passer en SCS pour vérifier le TVC manuel. |
| Test de cardan | V50 N25 clignotant, R1 = 00204 (« test d'entraînement du cardan SPS ») | Armer SPS et TVC, puis PRO ; ou ENTR pour sauter le test | Le cardan de tangage est entraîné de 0° à +2°, à −2°, puis à 0° ; le lacet suit la même séquence. Puis la tuyère est amenée en position de trim après 4 s. |
| Attente | V06 N40 : R1 temps avant coupure (TFC), R2 vitesse à gagner, R3 vitesse acquise | Surveiller. Lancer l'ullage peu avant l'allumage | R1 est négatif avant l'allumage et se rafraîchit chaque seconde. R2 diminue au cours de la poussée. R3 reste proche de zéro jusqu'à l'ullage. |
| Allumage − 35 s | Affichage vide pendant 5 s, puis V06 N40 revient | | Début des cycles AVERAGEG et de mise à jour de la vitesse à gagner. |
| Allumage − 30 à − 25 s | V06 N40 | Surveiller R3 | R3 ne doit pas dépasser 2,0 ft/s. Au-delà, le biais des PIPA est excessif et la poussée peut être arrêtée. |
| Allumage − 5 s | V99 N40 clignotant | Trois choix : V34 E ou nouveau programme pour annuler ; ENTR pour finir sous RCS ; PRO pour autoriser l'allumage SPS | Demande d'autorisation d'allumage. Si PRO est tapé après l'heure d'allumage, le moteur s'allume immédiatement. |
| Allumage | V06 N40 fixe | Surveiller FDAI (erreurs de tangage et lacet) | Le voyant SPS THRUST s'allume. L'accélération est d'environ 0,2 à 1,0 g. |
| Pendant la poussée | V06 N40 | Éviter les verbes étendus | Un affichage V97 (poussée faible) pourrait être masqué. En mode Lambert, la zone de calcul peut manquer. |
| Coupure | V16 N40 clignotant | PRO | Le CMC coupe le moteur ; le voyant SPS THRUST s'éteint. |
| Après la coupure | V16 N85 clignotant : composantes de la vitesse restante dans les axes de contrôle | Annuler le reste avec RHC et THC, jusqu'à la valeur du carnet de procédure. Puis PRO | On arrive ensuite à un V37 clignotant. |

*Remarques :*
- Le manuel précise que le mode de guidage dépend du P3x précédent : ΔV externe (poussée sans rotation, une seule valeur initiale de la vitesse à gagner) ou point de visée Lambert (recalcul périodique). Dans les deux cas, la loi de guidage est le pilotage à produit vectoriel.
- Le tableau indique l'allumage à « t_IG ». Le texte extrait est abîmé sur les notations ; les durées en secondes ci-dessus viennent du texte lisible et sont à confirmer sur le document.

## Après la poussée

AVERAGEG continue à tourner jusqu'au choix d'un nouveau programme. Il faut donc en choisir un tout de suite, pour éviter d'accumuler les erreurs de biais des PIPA. Après la coupure, on peut consulter les paramètres orbitaux avec V82 E (R30 : apogée, périgée et temps de chute libre) ou les paramètres de rendez-vous avec V83 E (R31 : distance, vitesse radiale et angle thêta).

## Poussée faible, routine R40

Si le CMC détecte une poussée trop faible, il lance R40 et affiche V97 N40 clignotant. Les options :
- si le moteur est revenu à pleine puissance, PRO continue la poussée ;
- pour une poussée manuelle, mettre l'interrupteur DIRECT THRUST sur ON puis PRO ;
- pour arrêter et tenter un rallumage, ou finir aux RCS, taper ENTR : P40 reprend avec R1 à 59 min 59 s, et le V99 revient environ 2,5 s plus tard, comme pour un allumage tardif (PRO déclenche alors l'allumage immédiat) ;
- pour abandonner la manœuvre, V34 E, puis mettre les interrupteurs ΔV THRUST A et B sur OFF une fois le nouveau programme choisi.

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00205 | Mauvaise lecture d'une PIPA, pendant la poussée | Passer en commande SCS. |
| 00210 | ISS non en marche | Après V05 N09 E pour identifier l'alarme, KEY REL puis RSET, puis répondre au V37 clignotant. Mettre l'IMU sous tension avant de recommencer. |
| 00220 | Orientation de l'IMU inconnue | Même chose, et réaliser P51 ou P52 avant de relancer P40. |
| 01301 | Argument d'arc sinus ou arc cosinus trop grand pendant R60 : la vitesse initiale à gagner est colinéaire à l'axe Y de la plateforme, la manœuvre mènerait au blocage des cardans | Après vérification, choisir P52 pour réaligner l'IMU, puis rappeler P40. |
| 01407 | La vitesse à gagner augmente : probablement une erreur dans la manœuvre d'attitude initiale | Consulter la procédure de l'équipage. |
| 01703 | Calcul de R41 non terminé à temps, l'heure d'allumage est décalée | Aucune action. R1 présente une discontinuité, et le chronomètre d'événement n'est plus valable. |

## Redémarrage

En cas de redémarrage matériel pendant P40, le voyant RESTART s'allume. Un redémarrage matériel ou logiciel pendant R60 arrête la routine : on la relance avec PRO sur le V50 N18 clignotant qui revient à l'écran.

## Routines liées

- **R02 :** vérification de l'état de l'IMU, au début du programme.
- **R03 :** chargement des données du pilote automatique, avant P40.
- **R60 :** manœuvre d'attitude automatique.
- **R40 :** poussée faible, voir plus haut.
- **R41 :** intégration du vecteur d'état jusqu'au moment où AVERAGEG est lancé. Elle est aussi sélectionnée automatiquement par P15, P41, P47, P61 et P62.
- **R30 et R31 :** consultables après la manœuvre (V82 et V83).

## Compléments d'AC Electronics (COLOSSUS 2A)

- L'IMU doit normalement être en marche depuis 15 minutes avant la poussée.
- L'orientation actuelle de l'IMU est utilisable pour la poussée si l'angle de cardan moyen au moment de l'attitude de poussée ne dépasse pas 45° et si l'IMU a été alignée dans les 3 dernières heures. Sinon, on réalise P52 pour obtenir une nouvelle orientation.
- Pour que le GNCS exécute la manœuvre d'attitude et pilote la poussée, V46 E doit être tapé avant la manœuvre d'attitude (R03 ayant déjà été exécuté).
- Le programme ne surveille pas le commutateur de contrôle SC (canal 31, bit 15) pendant la poussée : le CMC continue d'émettre les commandes du moteur, le discret SPS ON et les commandes d'aiguilles de la FDAI jusqu'à la coupure calculée. Le programme n'est pas écrit pour que le contrôle soit repris puis rendu au GNCS, ce qui n'est pas recommandé. Si le contrôle est retiré au GNCS, le CMC ne calcule plus que la position et la vitesse.
- La ligne TTE (temps avant l'allumage) est réglée pour atteindre zéro au TIG. L'allumage peut être retardé après le TIG si l'équipage le souhaite ou si l'intégration n'est pas terminée à temps.
- Selon le ciblage précédent, la vitesse à gagner est calculée une fois (ΔV externe) ou mise à jour périodiquement par des solutions de Lambert (guidage de Lambert).
