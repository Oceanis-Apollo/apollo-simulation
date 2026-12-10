# Caution & Warning System
 Système d'alerte central qui surveille les paramètres critiques du module de commande et de service (CM/SM) et du module lunaire afin de prévenir immédiatement l'équipage en cas de panne ou de valeur hors tolérance.  

## Interrupteurs  
Les interrupteurs CAUTION/WARNING switches se trouvent sur le Panneau 2A (en haut au centre de la console principale, sous le chronomètre de mission). Il s'agit d'un groupe de quatre interrupteurs (notés S7, S8, S9 et S10 sur le plan technique) qui contrôlent le comportement des alertes visuelles, l'alimentation et le test des voyants du système d'alarme.  

Détail des quatre interrupteurs (de gauche à droite)  
- Interrupteur 1 — Mode d'alerte (NORMAL / BOOST / ACK):  
  - NORMAL: Position standard utilisée durant la majeure partie de la mission.  
  - BOOST: Désactive le voyant Master Alarm sur le Panneau 1A pendant le décollage pour éviter toute confusion avec le voyant rouge ABORT situé juste à côté.  
  - ACK (Acknowledge): Désactive uniquement les voyants d'alerte sur le Panneau 2.  
- Interrupteur 2 — Systèmes surveillés (CSM / CM):  
  - CSM: Position normale permettant de surveiller l'ensemble du module de commande et de service.  
  - CM: Utilisé après la séparation des modules avant la rentrée atmosphérique pour ne surveiller que les systèmes du module de commande.  
- Interrupteur 3 — Alimentation (POWER 1 / 2): Permet de sélectionner la source d'alimentation électrique principale ou secondaire du système Caution and Warning.  
- Interrupteur 4 — Test des voyants (LAMP TEST 1 / 2): Sert à vérifier le bon fonctionnement des ampoules du panneau d'alarme (la position 1 teste les voyants de gauche et la position 2 teste ceux de droite).  

## Disjoncteurs dédiés au système Caution & Warning  
Le système d'alarme (Caution and Warning) et les systèmes surveillés possèdent leurs propres disjoncteurs (circuit breakers) répartis sur les panneaux latéraux et inférieurs du module de commande.  
- Panneau 5: Le groupe INSTRUMENTS (à gauche au milieu) comporte deux disjoncteurs nommés C&W alimentés par les bus principaux A (MNA) et B (MNB).  
  - Rôle principal: Ils fournissent la puissance électrique directe aux circuits logiques, aux relais d'alarme et aux ampoules des 37 voyants du panneau 2A ainsi qu'aux voyants Master Alarm.  
  - Redondance (MNA / MNB): Il y en a deux car le système d'alarme est vital et dispose d'une double alimentation (Main Bus A et Main Bus B) sélectionnable via l'interrupteur POWER sur le panneau 2A.  
- Panneau 229: Situé dans la baie d'équipement intermédiaire droite (RHIEB), ce panneau comporte également un disjoncteur C&W sous la section GROUP 5.  
  - Rôle principal: Situé sous l'étiquette GROUP 5 de la baie droite (RHIEB), ce disjoncteur alimente les boîtiers de conditionnement de signaux (SCE). Ces boîtiers convertissent les mesures brutes des capteurs (températures, pressions, tensions) en signaux exploitables par l'ordinateur et le système d'alarme.  
  - Fonctionnement: Il ne fait pas partie de la double alimentation principale des voyants du tableau de bord, mais protège l'acquisition des données en amont.  

## Panneau d'alarme  
Le panneau d'alarme (Panneau 2A) regroupe 37 voyants lumineux (32 jaunes pour les avertissements et 5 rouges pour les urgences critiques) répartis en deux matrices au sommet de la console centrale. Lorsqu'un voyant s'allume, il déclenche simultanément les voyants MASTER ALARM ainsi qu'une alarme sonore dans les casques de l'équipage.  

Matrice de gauche (Contrôle de vol, propulsion et environnement)  

- BMAG 1 TEMP / BMAG 2 TEMP (jaune): Température excessive dans l'assemblage gyroscopique 1 ou 2.  
- PITCH GMBL 1 / PITCH GMBL 2 (jaune): Surintensité dans le moteur de cardan de tangage (principal ou secondaire).  
- YAW GMBL 1 / YAW GMBL 2 (jaune): Surintensité dans le moteur de cardan de lacet (principal ou secondaire).  
- CM RCS 1 / CM RCS 2 (jaune): Surpression ou sous-pression dans les réservoirs d'ergols du système de contrôle par réaction (RCS) du module de commande.  
- SM RCS A, B, C, D (jaune, 4 voyants): Pression ou température hors tolérance dans l'un des quatre blocs moteurs RCS du module de service.  
- HI GAIN ANT SCAN LIMIT (jaune): Limite de balayage atteinte par l'antenne à gain élevé en bande S.  
- CRYO PRESS (jaune): Surpression ou sous-pression dans les réservoirs cryogéniques d'oxygène ou d'hydrogène.  
- CO₂ PP HI (jaune): Pression partielle de dioxyde de carbone trop élevée dans le circuit des combinaisons.  
- GLYCOL TEMP LOW (jaune): Température trop basse de l'eau glycolée en sortie de radiateur.  
- SPS FLANGE TEMP HI (jaune): Température excessive au niveau de la bride de la chambre de combustion du moteur principal (SPS).  
- CMC (rouge): Perte d'alimentation ou défaillance d'un composant de l'ordinateur de bord.  
- ISS (rouge): Panne d'une unité clé du système de guidage inertiel.  

Matrice de droite (Énergie électrique, télécommunications et oxygène)  

- SPS PRESS (jaune): Anomalie de pression dans le système de propulsion de service.  
- FC 1 / FC 2 / FC 3 (jaune, 3 voyants): Anomalie de température, de pression ou de débit dans l'une des trois piles à combustible.  
- INV 1 TEMP HI / INV 2 TEMP HI / INV 3 TEMP HI (jaune, 3 voyants): Surchauffe de l'onduleur 1, 2 ou 3.  
- AC BUS 1 / AC BUS 2 (jaune): Surtension ou sous-tension sur le bus électrique alternatif 1 ou 2.  
- FC BUS DISCONNECT (jaune): Déconnexion automatique d'une pile à combustible du bus principal continu.  
- AC BUS 1 OVERLOAD / AC BUS 2 OVERLOAD (jaune): Surcharge électrique sur le bus alternatif 1 ou 2.  
- CREW ALERT (jaune): Alerte déclenchée à distance par le contrôle au sol (et ne pouvant être éteinte que par le sol).  
- MN BUS A UNDERVOLT / MN BUS B UNDERVOLT (jaune): Sous-tension sur le bus principal continu A ou B.  
- C/W (rouge): Tension d'alimentation du système Caution and Warning lui-même hors tolérance.  
- O₂ FLOW HI (rouge): Débit d'oxygène trop élevé depuis le régulateur principal.  
- SUIT COMPRESSOR (rouge): Pression différentielle trop faible au niveau du compresseur des combinaisons.  

## Master Alarm  
Le vaisseau Apollo dispose de trois boutons-poussoirs lumineux MASTER ALARM rouges répartis dans la cabine: deux sur la console principale (MDC) et un dans la baie d'équipement inférieure (LEB). Ils s'allument en rouge vif dès qu'une anomalie déclenche l'un des 37 voyants d'alarme, accompagnés d'un signal sonore continu dans les casques de l'équipage.  
- Panneau 1A: Situé à gauche de la console principale (face au commandant), sous l'altimètre et le moniteur de rentrée (Entry Monitor System). Ce bouton peut être inhibé pendant le décollage grâce à l'interrupteur CAUTION/WARNING placé en position BOOST afin d'éviter toute confusion avec le voyant rouge ABORT tout proche.  
- Panneau 3B: Situé à droite de la console principale (face au pilote du module lunaire), entre les commandes des piles à combustible.  
- Panneau 122: Situé au pied de la couchette centrale dans la baie d'équipement inférieure (LEB), sous le poste de navigation optique, permettant à l'astronaute qui y travaille debout de voir et couper l'alarme.  

Fonctionnement:  
- Acquittement (Reset): Appuyer sur n'importe lequel de ces trois boutons éteint immédiatement les trois voyants rouges Master Alarm et coupe le signal sonore dans les casques.  
- Maintien du diagnostic: Le voyant spécifique de la panne (parmi les 37 voyants du Panneau 2A) reste allumé même après l'appui sur Master Alarm tant que l'anomalie persiste, permettant à l'équipage d'identifier le problème au calme sans le bruit de l'alarme.
Veux-tu savoir comment est configurée l'alarme sonore (intensité, coupure individuelle sur les panneaux audio 6, 9 et 10) ou explorer le Panneau 2C (l'ordinateur de bord DSKY) ?

## Volume sonore
Chaque astronaute peut couper individuellement le signal sonore d'alarme dans son casque via l'interrupteur POWER de son panneau audio dédié (Panneau 9 pour le commandant, Panneau 10 pour le pilote du CM et Panneau 6 pour le pilote du LM). Le volume du signal sonore est quant à lui fixe et indépendant du réglage du volume général du casque. Il y a de grandes chances que ce ne soit pas simulé (à tester).  

Configuration sur les panneaux audio (Panneaux 6, 9 et 10)  
- Interrupteur POWER: Situé en haut à droite de chaque panneau audio, cet interrupteur à trois positions commande l'alimentation du module audio de la station.
  - AUDIO/TONE (position haute): Alimente le centre audio principal et autorise la diffusion de la tonalité d'alarme (Master Alarm tone) dans le casque de l'astronaute.
  - AUDIO (position centrale): Maintient les communications vocales normales mais coupe la tonalité d'alarme dans ce casque précis (utilisé notamment pendant les périodes de sommeil d'un membre d'équipage).  
  - OFF (position basse): Coupe complètement l'alimentation électrique du module audio de cette station.

Intensité sonore et circuit de secours
- Volume fixe non réglable: La molette MASTER VOLUME ajuste uniquement le volume des voix (intercom et radio), tandis que le signal d'alarme est injecté à un niveau sonore préréglé élevé directement dans l'écouteur pour garantir qu'il soit toujours entendu.  
- Secours en cas de panne (AUDIO CONTROL): L'interrupteur AUDIO CONTROL permet de basculer en position BACKUP pour router les signaux vers le module audio d'un coéquipier (du Panneau 6 vers le 10, ou du 9 vers le 6) en cas de défaillance matérielle.  

## Bibliographie
- [Apollo Operations Handbook - Command and Service Module](https://drive.proton.me/urls/64Z7YPN85G#tvbMPc27TYmD) p 639/1010  
- [Displays and Controls](https://drive.proton.me/urls/Y5XK26X2G0#9g82QdmQL4mm) p 10/41, 11/41, et 12/41.  
