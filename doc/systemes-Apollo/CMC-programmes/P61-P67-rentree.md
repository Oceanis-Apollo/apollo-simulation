# P61 à P67, Entry Programs

Les sept programmes de rentrée atmosphérique du CMC s'enchaînent presque tous automatiquement. L'équipage ne sélectionne à la main que P61 (V37 E 61 E), puis valide au besoin. Le CMC lance P62 à la fin de P61, P63 à la fin de P62, et ainsi de suite jusqu'à P67.

Cette fiche s'appuie sur le manuel AC Electronics d'Apollo 11, qui décrit COLOSSUS 2A (descriptions de programmes et listes de noms), et sur le livret RETOUR DE MISSION (séquences DSKY dans NASSP). Le guide E-2448 rév. 4 ne traite pas ces programmes. Les différences éventuelles avec COLOSSUS 3 ne sont pas vérifiées.

## Enchaînement

| Programme | Rôle | Passage au suivant |
|---|---|---|
| P61 | Préparation de rentrée : navigation, contrôle de l'alignement de l'IMU, données d'initialisation de l'EMS | P62 automatique (PRO) |
| P62 | Séparation CM/SM et manœuvre de pré-entrée vers l'attitude de rentrée | P63 automatique (PRO) |
| P63 | Initialisation des équations de rentrée, maintien de l'attitude, affichages de rentrée, détection de 0,05 g | P64 automatique à 0,05 g |
| P64 | Guidage de rentrée après 0,05 g : attitude de roulis, niveau de traînée constant, seuil de traînée | P65, ou P67 |
| P65 | Guidage « upcontrol » : sortie contrôlée (rebond) | P66, ou P67 |
| P66 | Phase balistique pendant le rebond : maintien d'attitude | P67 à environ 0,2 g |
| P67 | Phase finale : guidage jusqu'à la fin du pilotage | Fin du guidage à 1 000 ft/s |

Règles de transition, d'après AC Electronics (COLOSSUS 2A) :
- P64 sélectionne P67 à 0,2 g si la vitesse est inférieure à 27 000 ft/s à 0,05 g.
- P64 recherche une solution d'upcontrol (P65) si la vitesse dépasse 27 000 ft/s et si les conditions de taux d'altitude et de niveau de traînée sont satisfaites. Sans solution d'upcontrol avec VL supérieur à 18 000 ft/s, il choisit P67.
- P65 est sélectionné par P64 quand le contrôle de traînée constante a ramené la distance prédite à moins de 25 n. mi. de la distance voulue. Il est sauté dans les missions en orbite terrestre. Il passe à P66 quand la traînée devient inférieure à la constante Q7 (sortie du rebond ; valeur non lisible dans le scan), ou directement à P67 si le taux d'altitude est négatif et la vitesse assez faible. Aucune réponse à N69 n'est nécessaire pour le terminer.
- P66 sélectionne P67 quand la traînée remonte à Q7 + 0,5 ft/s², soit environ 0,2 g.
- P67 poursuit le guidage jusqu'à ce que la vitesse par rapport à la Terre atteigne 1 000 ft/s (altitude d'environ 65 000 ft).

## P61, Entry Preparation

**Conditions :** assez de temps de chute libre pour effectuer les manœuvres depuis la pire attitude de départ. L'ISS est en marche et précisément alignée sur une orientation satisfaisante.

**Séquence :**

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 61 E | |
| 2 | V06 N61 : R1 latitude d'impact, R2 longitude d'impact (°), R3 code d'attitude en roulis (+00001 tête en haut, −00001 tête en bas) | Les valeurs peuvent être modifiées par l'équipage selon le livret |
| 3 | V06 N60 : R1 accélération maximale prévue (g), R2 vitesse prévue à 400 000 ft, R3 angle de trajectoire prévu à 400 000 ft | Noter |
| 4 | V06 N63 : R1 distance entre l'altitude EMS et l'impact (n. mi.), R2 vitesse inertielle prévue, R3 temps jusqu'à l'altitude EMS | Noter pour initialiser l'EMS |
| 5 | | PRO : P62 s'enchaîne |

Alarmes liées : 01426 (IMU insatisfaisante), 01427 (IMU inversée), toutes deux pour P61 et P62.

## P62, CM/SM Separation and Preentry Maneuver

**Conditions :** assez de temps de chute libre pour la séparation et la manœuvre. L'IMU est alignée pour la rentrée.

| Étape | Affichage | Action |
|---|---|---|
| 1 | V50 N25 clignotant, R1 = 00041 : code de séparation CM/SM | Séparer le CM du SM avec les commutateurs CM/SM SEP (livret), puis PRO |
| 2 | V06 N61 : latitude, longitude d'impact, code d'attitude en roulis | Le CMC oriente le CM vers l'attitude de rentrée |
| 3 | V06 N22 : angles de cardan finaux à l'interface d'entrée (R1 externe OG, R2 interne IG, R3 moyen MG) | Vérifier |
| 4 | Fin de la manœuvre | PRO : P63 s'enchaîne |

D'après le livret, l'orientation voulue est roulis 0° (portance vers le haut), lacet nul et tangage de 29° au-dessus de l'horizon environ (à vérifier au hublot d'amarrage).

## P63, Entry Initialization

Programme sélectionné automatiquement par P62. Il initialise les équations de rentrée, maintient l'attitude et établit les affichages de rentrée. Il détecte 0,05 g et sélectionne alors P64.

**Affichage :** V06 N64 : R1 accélération de traînée (g), R2 vitesse inertielle (ft/s), R3 distance jusqu'à l'impact (n. mi., + si dépassement). L'équipage peut aussi demander V16 N64 E ou V16 N68 E (commande de roulis, vitesse inertielle, taux d'altitude).

Dans le livret NASSP, N64 est affiché avec R3 en distance ×10. Selon la même source, l'initialisation de l'EMS se fait avant la détection de 0,05 g. Les systèmes du SCS sont commutés comme décrit dans le livret.

## P64, Entry Post 0.05 g

Sélectionné automatiquement par P63. Il lance le guidage de rentrée à 0,05 g, établit le mode 0,05 g du SCS et continue les affichages. Voir les règles de transition plus haut.

**Affichage :** V06 N68 : R1 angle de roulis commandé (°), R2 vitesse inertielle (ft/s), R3 taux d'altitude (ft/s). À la demande : V16 N68, V16 N64.

## P65, Entry Upcontrol

Guidage vers la sortie contrôlée (rebond). Utilisé conjointement avec l'EMS pour que l'équipage décide s'il faut passer aux procédures de secours.

**Affichage :** V16 N69 : R1 angle de roulis commandé, R2 niveau de traînée (g), R3 vitesse de sortie (ft/s). À la demande : V06 N68, V16 N64, V16 N68.

## P66, Entry Ballistic

Maintient l'attitude du CM pendant la phase balistique. Il sélectionne P67 quand la traînée remonte à Q7 + 0,5 ft/s², soit environ 0,2 g.

**Affichage :** V06 N22 : angles de cardan désirés. À la demande : V16 N64, V16 N68.

## P67, Entry Final Phase

Poursuit le guidage de rentrée jusqu'à 1 000 ft/s par rapport à la Terre. Le livret indique que le CMC engage P67 à 0,2 g.

**Affichages :**

| Noun | Contenu |
|---|---|
| V06 N66 | R1 angle de roulis commandé (°), R2 écart latéral prévu (n. mi., + sud), R3 erreur de distance (n. mi., + dépassement) |
| V16 N67 | Affiché sous 1 000 ft/s d'après le livret : R1 distance jusqu'à la cible (n. mi., + dépassement), R2 latitude actuelle, R3 longitude actuelle |
| V16 N64, V16 N68 | À la demande |

Après P67, le livret fait passer à la procédure de descente atmosphérique (EMS et altimètre, interrupteur CS CONT sur SCS).

## Nouns utiles

N60 (g max, vitesse et angle à 400 000 ft), N61 (point d'impact et attitude), N62 (vitesse, taux d'altitude, altitude), N63 (distance et temps EMS), N64 (traînée, vitesse, distance à l'eau), N66 (commande, écarts latéral et longitudinal), N67 (distance, position actuelle), N68 (commande de roulis, vitesse, taux d'altitude), N69 (commande, niveau de traînée, vitesse de sortie), N22 (angles de cardan désirés), N25 (code de checklist).

*Remarques :*
- Le guide E-2448 rév. 4 ne couvre pas ces programmes. Les descriptions viennent d'AC Electronics (COLOSSUS 2A) et les séquences DSKY du livret RETOUR DE MISSION ; je n'ai pas pu les recouper avec COLOSSUS 3.
- Le livret donne R2 de N61/N63 en m/s dans un cas (« vitesse d'entrée à 0,05 g en m/s ») alors que le reste utilise des ft/s : conflit d'unités à tester dans NASSP.
- Le livret affiche aussi des valeurs « ×100 » ou « ×10 » dans les registres (angles ×100, distances ×10) alors que les noms d'AC Electronics donnent des valeurs décimales : je garde les unités d'AC Electronics et signale le décalage.
- Le tutoriel NASSP ne fait pas la rentrée avec les programmes : le CMC y est supposé hors service, et la rentrée est pilotée à la main avec l'EMS (par exemple vitesse d'entrée de 30 890 ft/s, soit environ 10 750 m/s, et distance estimée de 1 350 n. mi. dans son exemple).
- Redémarrage : non précisé dans les sources lues pour ces programmes. Alarmes : seules 01426 et 01427 sont rattachées à P61 et P62 dans le tableau d'AC Electronics.
