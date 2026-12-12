# Command Module Computer, CMC  

## Alimentation électrique  
Dans le Module de Commande Apollo, le CMC n'a pas de simple bouton marche/arrêt en façade. Son alimentation électrique est redondante, protégée par des disjoncteurs et gérée depuis les panneaux de disjoncteurs et la baie inférieure.  

### Architecture électrique (Redondance)  
- Double bus principal (Main Bus A et B). Le CMC consomme environ 70 watts sous 28 volts en courant continu (DC). Pour éviter toute coupure en cas de panne électrique, il est relié simultanément aux deux bus principaux du vaisseau (Main A et Main B) via deux alimentations internes indépendantes.  
- Continuité automatique. Si l'un des deux bus chute (comme lors de l'accident d'Apollo 13 sur le Main Bus B), l'autre bus prend instantanément le relais sans redémarrer l'ordinateur ni effacer sa mémoire.  

### Commandes et disjoncteurs dans le cockpit  

Pour mettre le CMC sous tension ou l'éteindre, il faut agir sur les panneaux suivants:  
- Panneau 229 (Baie d'équipement inférieure - LEB). C'est ici que se trouvent les deux disjoncteurs principaux de puissance de l'ordinateur:  
  - CMC - MNA (alimentation principale depuis le Main Bus A)  
  - CMC - MNB (alimentation principale depuis le Main Bus B)  
- Panneau 5 (Panneau principal droit). Il regroupe les disjoncteurs secondaires liés à l'affichage et au système de guidage:  
  - DSKY (alimente les écrans et claviers du panneau principal et de la baie inférieure)  
  - IMU et OPTICS (alimentent la plateforme inertielle et le sextant, indispensables au fonctionnement complet du système de guidage PGNCS)  
- Interrupteur GN POWER (Panneau 2 ou LEB selon la configuration). Permet d'activer l'ensemble du système de guidage et de navigation (Guidance & Navigation).  

## Gestion de la consommation en vol (Mode Veille)
- Programme P00 (CMC Idling). En croisière vers la Lune, l'ordinateur reste allumé pour conserver sa mémoire vive (vecteurs d'état, horloge mission), mais on le place en mode veille (P00) et on éteint l'affichage du DSKY (via la touche STBY ou en coupant l'éclairage) afin d'économiser environ 15 à 20 watts sur les piles à combustible.  
- Extinction complète (Mission Apollo 13). En cas d'urgence critique sur les réserves électriques, tirer les disjoncteurs CMC - MNA et CMC - MNB coupe totalement l'ordinateur. La mémoire morte (Core Rope) conserve le programme, mais toutes les données de navigation en mémoire vive (RAM) sont perdues et devront être rechargées au redémarrage.  
Souhaitez-vous que l'on voie la procédure complète de redémarrage à froid (Cold Power-Up) du CMC (comme dans Apollo 13) ou comment surveiller les tensions des bus Main A et B sur le panneau électrique de NASSP ?  


## Contrôle de la luminosité du DSKY (CMC)  
- Potentiomètres NUMERICS et INTEGRAL (Panneau 5 et Panneau 100). Sur le panneau principal (juste à droite du DSKY sur le panneau 5) ainsi que dans la baie inférieure (panneau 100), deux molettes contrôlent l'intensité lumineuse des afficheurs verts électroluminescents du DSKY (NUMERICS) et le rétroéclairage de ses touches (INTEGRAL).  
- Commutateur CAUTION / WARNING (Panneau 5). Un interrupteur à bascule BRIGHT / DIM permet de réduire l'intensité des voyants d'alarme du DSKY (comme PROG, OPR ERR ou TEMP) ainsi que du tableau d'alarme principal lors des phases de nuit orbitale.  
