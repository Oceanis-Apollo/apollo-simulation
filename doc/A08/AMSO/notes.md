# Notes

**IMPORTANT**: Ecodage: Windows 1252

## IMFD
- MNU / MOD: configuration  
  - Nodal Regression: **Yes**
    Par défaut, IMFD calcule des trajectoires idéales en supposant que les planètes sont parfaitement rondes (calculs képlériens classiques).  
    - Si l'option est désactivée (OFF) : IMFD ignore cette dérive. Si tu prépares un rendez-vous orbital ou un tir interplanétaire plusieurs jours à l'avance en orbite basse terrestre, ton orbite aura pivoté entre-temps et tu manqueras ta cible.  
    - Si l'option est activée (ON) : IMFD anticipe la rotation de ton orbite de départ (source) et de l'orbite d'arrivée (target) dans le temps pour que ta fenêtre de tir reste précise.  
    Activée car Non-spherical gravity sources cochée dans le menu Parameters du Launchpad d'Orbiter, pour AMSO et NASSP.
  - Mission Timer: **GET** par féfaut pour Apollo
  - Timer Start MJD: MJD de GET 000:00:00.
  - LambertAP Mode: **Apollo P30** (AGC, Programmation d'une poussée ΔV externe)  
  - Landing Target: Pour viser un point au sol (vide si pas de tel point)  
  - Time Of Landing: C'est le binôme de Landing Target : Puisqu'une planète ou une lune tourne sur elle-même, une base au solchange constamment de position dans l'espace. Time Of Landing permet au programme Map de dessiner où se trouvera cette base précise au moment de l'atterrissage. Liasser tel quel s'il n'y a pas de Landing Target.  
  - AutoBurn Maxrate: **à régler selon le cas**. C'est la vitesse maximale de rotation de l'AB de IMFD. Limiter cette vitesse permet de rester dans des limites des RCS. Sur Apollo:  
    - 0.5°/sec (0,5 degré par seconde) : C'est la vitesse nominale utilisée pour se mettre en attitude avant un burn (il faut alors 6 minutes pour faire un demi-tour complet de 180°).  
    - 0.2°/sec (0,2 degré par seconde) : C'est la vitesse lente utilisée pour économiser les ergols RCS, notamment quand le module lunaire (LM) est amarré (15 minutes pour faire un 180°).  
    - 2.0°/sec (2 degrés par seconde) : Utilisée uniquement pour les manœuvres rapides à proximité (comme la séparation du 3e étage S-IVB ou le demi-tour de transposition et d'amarrage).  
  - Glass Cockpit Mode: **Yes**. C'est une paramètre de présentation, je préfère Yes.  
  - Entry Intrf.Alt: **121.9k**. Il n'existe qu'une seule interface atmosphérique dans une mission Apollo; celle de la Terre. Dans la documentation officielle d'Apollo (comme le Flight Plan et le Mission Report), toute la navigation de rentrée atmosphérique (angle d'entrée cible d'environ -6.5° et distance jusqu'au point d'amerrissage dans le Pacifique) est référencée par rapport à cette altitude précise de 400 000 pieds (121,92 km).
  - AB RCS Threshold: 1.524 (5ft/s) mais **2.0** convient très bien : elle reproduit exactement la réalité historique d'Apollo, où les corrections de trajectoire (Midcourse Corrections) inférieures à environ 1 à 1,5 m/s (3 à 5 ft/s) étaient effectuées aux RCS plutôt qu'avec le gros moteur SPS (qui nécessitait en plus une poussée d'ullage).
  - AB Throttle Down: **0.000**. Avec 0, IMFD poussera à 100 % du début à la fin et coupera le moteur d'un coup à la milliseconde calculée.  
  - Parking Orbit Altitude: **185.2k**.N'a de sens que si on effectue un décollage avec IMFD, ce qui n'est pas le cas dans AMSO. Mais ca n'empêche pas de mettre la valeur nominale (100nm=185.2km).
  - Propagate TEj: **No**. On garde le contrôle sur les horaires d'éjection.
  - Secure cut-off: **Yes**. C'est une option utilisée uniquement par le programme Map d'IMFD qui détermine comment la carte prédit ta trajectoire après un allumage moteur.  
    - Yes: Le programme Map trace la trajectoire future en utilisant directement le vecteur d'état théorique calculé à la coupure moteur par les programmes de navigation (comme Target Intercept ou Delta Velocity). C'est instantané, fluide et montre immédiatement où tu iras si le tir est parfait.  
    - No: Le programme Map simule physiquement la poussée seconde par seconde (en prenant en compte la poussée réelle de tes moteurs et le vecteur de poussée) pour dessiner la trajectoire. C'est plus lourd en calcul, mais cela reflète mieux l'effet réel d'un moteur lourd ou d'une poussée longue (comme le TLI du 3e étage S-IVB).  
  - P30 Comp. Mode: **1.000**. C'est la convention standard moderne (utilisée sur NASSP 7 et les versions récentes d'Orbiter), qui oriente correctement la compensation du vecteur de poussée P30.

- Crs / Target Intercept / Set:  
  Pour aller à la cible, Target Intercept résout une équation à deux dates fixes: TEj (Time of Ejection): L'heure exacte à laquelle allumer le moteur SPS pour quitter l'orbite actuelle. TIn (Time of Intercept): L'heure exacte à laquelle on souhaite arriver au niveau de la cible. IMFD calcule instantanément la direction et la vitesse de poussée nécessaires (Tot=ΔV total) pour que la trajectoire croise la cible au moment où elle s'y trouve.
  - REF: Permet de définir le corps de référence gravitationnelle autour duquel IMFD effectue ses calculs (par défaut Earth au départ de la Terre).
  - TGT: Cible de la trajectiorr d'interception.  
  - MOD: Changement du mode d'affichage. En fonction du mode on accède à certains paramètres de calcul de la trajectoire.  
  - PRJ: Définit le mode de projection dans l'affichage.  
    - Self: Aligne l'écran sur le plan de l'orbite actuelle.  
    - Target : Aligne l'écran sur le plan orbital de la cible (par exemple le plan de l'orbite de la Lune autour de la Terre).
    - Ecliptic : Vue du dessus par rapport au plan du système solaire (l'écliptique).  
    - Equator : Vue du dessus par rapport à l'équateur de la planète (ex. l'équateur terrestre).  
    - Periapsis : Oriente la vue par rapport au périapside (le point le plus bas) de ta trajectoire autour de la planète de référence (Pe. Reference), très utile en approche finale de la Lune pour voir comment on contourne l'astre.
  - BV: Burn Vector  
  - Src: Définit l'objet qui effectue le voyage (le point de départ du calcul de trajectoire dans IMFD).
  - AB: Autoburn

  - Offset Mode: Dans le programme Target Intercept d'IMFD, l'option Offset permet d'éviter de foncer droit vers son centre.
    - Par défaut (Offset Disabled): IMFD calcule une trajectoire d'impact direct pile au centre de la Lune.
    - En activant Vel. Frame: On déplace le de passage à une distance précise de la Lune grâce à trois coordonnées liées à la vitesse d'arrivée:
	  - Rad: La distance par rapport au centre de la Lune  
	  - Lon: Décale le point vers l'avant ou l'arrière en logitude  
	  - Lat: Décale le point au-dessus ou en dessous du plan orbital (ce qui permet de régler ton inclinaison lunaire EqI)  
    - Prograde: ne pas changer
    - TEj: Time of ejection
    - TIn: Time of injection
    - Burn Guidance Modes  
      - Realtime Guidance Mode  
      Realtime mode is designed for short duration course correction maneuvers. The maneuver can be considered to be short when the traveled central angle (the Reference Planet being the vertex) during the burn is very small. Realtime mode is improper in long duration low orbit maneuvers like the TLI burn, although it can be used with no problems. In this mode, the software computes the target velocity vector in realtime and the vector changes its magnitude and direction while the vessel moves forward. This mode is recommended for any type of mid-course corrections.
      - Off-Axis Guidance Mode  
      Off-Axis mode is specially designed for the Apollo TLI burn. This mode applies some thrust for all 3 axes and can be used even if the orbits are not perfectly aligned. This mode will compute a numerical solution to place the vessel in target trajectory. This mode requires that the time to ejection (TEj) is higher than 3 seconds. Below the 3 seconds the program no longer generates new information for the burn execution programs (Autoburn / Thrust Monitor Program) as during this time they are preparing to execute the burn. This mode is recommended for long duration low orbit maneuvers like TLI, TEI, Orbit Insertions and Orbit Ejections.  
      - ProGrade Guidance Mode  
      Off-Axis mode normally replaces this mode for guidance but it is still used by some programs. The thrust is applied directly in a prograde or retrograde direction. This mode also requires that the time to ejection (TEj) is higher than 3 seconds. 
    - Transfer Types:  
      -Off-Plane (Poussée unique directe — celle utilisée dans ton tutoriel) :
        - Principe : Un seul allumage moteur au départ (TEj) qui intègre directement la montée ou la descente vers la cible en 3D, sans aucune manœuvre intermédiaire de changement de plan.
	    - Avantage : Simple, direct, et idéal dès que ton orbite de départ est déjà bien alignée avec celle de la cible (comme l'orbite d'attente d'Apollo grâce à la fenêtre de tir et à l'azimut de lancement).
      - Source Plane (Changement de plan à l'approche) :
	    - Principe : Tu restes dans ton plan orbital de départ pendant la majeure partie du trajet, puis IMFD calcule une 2e manœuvre en route (environ 90° avant l'arrivée, réglable via LPC) pour basculer vers la cible.
      - Target Plane (Changement de plan au départ) :
	    - Principe : Inverse de Source Plane : tu montes/descends dès le début du transfert pour rejoindre rapidement le plan orbital de la cible (utile pour Terre → Mars).
      - Two-Plane (Double changement de plan) :
	    - Principe : Combine les deux méthodes précédentes avec une cassure au départ et une à l'arrivée (rarement utile).
    - TOF:  unlock on fixe les temps de vol librement







Map
  - REF: Sert choisir par rapport à quelle planète tu veux lire les paramètres orbitaux affichés (PeA, ApA, EqI ou PeT).  
  - TGT: Sert à désigner l'objet dont on veut afficher la trajectoire et les points de rencontre sur la carte. Il n'a aucune influence sur le calcul de trajectoire. Il indique simplement à la carte quel astre surligner.  
  - MOD: Changement du mode d'affichage.
    - Mode 1 — Données de survol et de périapside (l'écran le plus utile pour Apollo 8): Affiche l'heure de passage au plus bas (GET ou PeT), l'altitude minimale au-dessus de l'astre (PeA), l'inclinaison par rapport à l'équateur (EqI), la vitesse au périgée (PeV) et les infos sur la base au sol si une Landing Target est définie.  
    - Mode 2 — Éléments orbitaux classiques: Affiche la forme complète de l'orbite autour de l'astre sélectionné (Ref) : altitude d'apogée (ApA), altitude de périgée (PeA), excentricité (Ecc), inclinaison écliptique (Inc), et période orbitale.  
    - Mode 3 — Données d'approche et de rentrée atmosphérique: Affiche les paramètres liés au contact avec l'atmosphère (basés sur RefAltitude de 121.92 km) : angle de rentrée (Ang), heure d'entrée (GET), et distance par rapport à la cible.  
    - Mode 4 — Configuration du moteur de calcul de Map
  - PRJ: Définit le mode de projection dans l'affichage.  
    - Self: Aligne l'écran sur le plan de l'orbite actuelle.  
    - Target : Aligne l'écran sur le plan orbital de la cible (par exemple le plan de l'orbite de la Lune autour de la Terre).
    - Ecliptic : Vue du dessus par rapport au plan du système solaire (l'écliptique).  
    - Equator : Vue du dessus par rapport à l'équateur de la planète (ex. l'équateur terrestre).  
    - Periapsis : Oriente la vue par rapport au périapside (le point le plus bas) de ta trajectoire autour de la planète de référence (Pe. Reference), très utile en approche finale de la Lune pour voir comment on contourne l'astre.
  - Slf: Affichage self  
  - Soi: Affichage sphere of influence  
  - Int: Affichage des interceptions  
  - Pln: Affiche du plan programmé sur l'autre MFD  
  - Fnd: Affiche la cible au moment prévu de l'iterception  
  - Cnt: Centrage  
  - Sel: Fait défiler les différents points de périapside (Pe 1 of 2, Pe 2 of 2...) et les corps de référence (Ref) rencontrés tout au long la trajectoire
  - Dsp: affichage ou non de la trajectoire de cible   
  - Azo: Zoom automatique  

  - Legs/Frame: Vitesse de calcul de la trajectoire. On laisse la valeur par défaut.
  - Accuracy: Contrôle la précision du calcul de trajectoire. Une précision plus élevée donne un résultat plus juste (indispensable autour de la Lune) en demandant un peu plus de calcul au processeur. Bonne valeur: 1.000 (Max).  
  - MassLimit: Fixe le seuil de masse minimale (en kilogrammes) en dessous duquel le programme Map ignore l'attraction gravitationnelle des petits astres (comme les astéroïdes ou les minuscules lunes irrégulières) afin d'alléger les calculs.
  - Period Limit: Evite de calculer une trajectoire périodique infinie.   
  - Hyper. Limit: Idem pour un hyperbole.  
  - Time Limit: Limite de calcul en durée de trajectoire.  
  - Tgt WeakPe: Option du programme Map qui force IMFD à calculer et afficher les données de survol (PeA, PeT, EqI) par rapport à ta cible (TGT), même si ta trajectoire passe encore trop loin pour entrer dans sa sphère d'influence gravitationnelle (SOI).  
  - One Pe/Ref: Si One Pe/Ref est désactivé (No): IMFD enregistre tous les passages (Pe 1 of 3 = départ Terre, Pe 2 of 3 = survol Lune, Pe 3 of 3 = retour Terre). On pêut alors faire défiler chaque étape avec Sel .
  - RefAltitude: Définit l'altitude exacte (au-dessus de la surface d'une planète) qui sert de seuil d'entrée atmosphérique (Entry Interface) pour tous les calculs de rentrée d'IMFD.  
  - Method: En gros plus c'est élevé plus c'est précis. On peut utiliser RK7 (8).  
  - Use Celbody: Indique au programme Map d'aller lire la position exacte des planètes et de la Lune directement dans les éphémérides haute précision d'Orbiter, plutôt que de les calculer avec une formule képlérienne simplifiée. YES!  
  - Adaptive: Ne pas toucher  
  - Err. Toler: Ne pas toucher  

TLI
LMFD
  REF: 'Earth'  
  TGT: 'Moon'  
  Src: 'x' (vaisseau actuel, équivalent à 'AS-503')  
RMFD
  MNU / OpMode: 0 (si LMFD est bien ID: 0, sinon corriger)  
  Map
  PRJ: Self
  MOD: -> Map-config
  Accuracy: 1.000 (Max)  
  use celbody: yes
  Dsp: All (affiche trajectoire de la lune)
  Soi:  affichage sphere d'influence
  Pln: Map Course-Plan
  Int
  Fnd: on voit la position de moon à interception
  Sel: Pe 2 of 3, Ref Moon
  Cnt: 'p-moon'
  SEL: 
LMFD
  MOD: Operation modes
  Offset mode: Vel. Frame 
  Prograde
  TEj: 'GET 002:50:37'  
  TIn: 'GET 069:08:20'
  off-axis
  off-plane
  TOF unlock


## Bibliographie:  
- [IMFD Manual - OrbiterWiki](https://www.orbiterwiki.org/wiki/IMFD_Manual)  
- [IMFD Full Manual/Playbacks - Orbiter Forum](https://www.orbiter-forum.com/resources/imfd-full-manual-playbacks.2468/)  
- [From The Earth to The Moon P1 v26.11.23 - Orbiter Forum](https://www.orbiter-forum.com/resources/from-the-earth-to-the-moon-p1-v26-11-23.5742/)  