# TELECOM, systèmes de communication du CSM

Le CSM n'a qu'**un seul lien avec la Terre** : le système de télécommunications. Il fait passer la voix, la télémesure (les mesures du vaisseau et de l'équipage), la mesure de distance et de vitesse, la télévision, et il reçoit les mises à jour envoyées par le sol. Il comprend aussi l'interphone entre les trois astronautes, le lien avec le LM et avec les équipes de récupération, et les moyens de se faire repérer après l'amerrissage.

**Dans NASSP**, il faut garder deux choses en tête. D'une part, le tutoriel CSM 1 dit que les radios sont la partie la moins développée du simulateur : la voix (CAP COM, interphone) n'est pas simulée, et seule une partie de la télémesure l'est, par le bouton TEL du MFD Project Apollo. D'autre part, les tableaux et les checklists sont bien là : les commutateurs existent et les procédures les manipulent. Cette fiche explique ce que fait chaque commande réelle, pour comprendre les lignes des checklists, et signale ce que NASSP n'utilise pas.

Sources : manuel Block II (section 2.8, Telecommunication System), manuel *Displays and Controls* (panneaux 2G, 3, 6, 9, 10), tutoriels CSM 1 et CSM 2, SERVITUDES, PRÉ-LANCEMENT, RETOUR DE MISSION, URGENCES, et nos checklists. Les dessins de panneaux sont ceux de la version Apollo 17 (série J) : les repères d'Apollo 8 peuvent différer légèrement.

## Qui parle à qui

| Liaison | Équipement | Commandes principales | Panneaux |
|---|---|---|---|
| Astronaute ↔ astronaute | Interphone (intercom) | MODE, INTERCOM T/R | 9, 10, 6 |
| Astronautes ↔ équipe du pas de tir | PAD COMM (liaison par câble avant le décollage) | PAD COMM T/R | 9, 10, 6 |
| CSM ↔ sol (voix, télémesure, distance, télévision) | **Bande S** (USBE, *Unified S-Band Equipment*) | S BAND NORMAL, S BAND AUX, S BAND ANTENNA | 3 |
| Antenne de la bande S à grande distance | **Antenne à grand gain** (HGA) | TRACK, BEAM, POWER… | 2 (zone 2G) |
| CSM ↔ sol proche, LM, sortie extravéhiculaire, récupération | **VHF/AM** | VHF AM A et B, SQUELCH, VHF ANTENNA | 3 |
| Sol → ordinateur de bord | **Liaison montante** (UDL, *Up-Data Link*) | UP TLM | 2, 3 |
| Enregistrement des données et de la voix | **Enregistreur** (DSE, *Data Storage Equipment*) | TAPE RECORDER, TAPE MOTION | 3 |
| Distance CSM ↔ LM | Mesure de distance VHF, transpondeur de rendez-vous (RNDZ XPNDR) | VHF RANGING, RNDZ XPNDR | 3, baie d'équipement |
| Repérage après l'amerrissage | Balise VHF et antennes de récupération | VHF BCN, VHF ANTENNA sur RECY | 3 |

Le Block II ajoute que, pour que le son sorte ou entre, l'équipement radio doit aussi être dans le bon mode : les panneaux audio ne font que préparer et aiguiller les signaux.

## Les trois panneaux audio : 9, 10 et 6

Chaque astronaute a son poste audio : **panneau 9 pour le commandant** (couchette gauche), **panneau 10 pour le pilote du module de commande** (couchette centrale), **panneau 6 pour le pilote du module lunaire** (couchette droite). Les trois sont identiques. Chaque poste règle ce qu'il entend et ce qu'il émet, indépendamment des autres.

![Panneau audio 9 du commandant (dessin Apollo 17)](img/telecom-panneau-audio-9.png)

| Commande | Positions | Rôle |
|---|---|---|
| **POWER** | AUDIO/TONE, OFF, AUDIO | Alimente le poste. AUDIO/TONE : on entend aussi la tonalité d'alarme. AUDIO : le poste fonctionne, mais sans la tonalité d'alarme |
| **MODE** | INTERCOM/PTT, PTT, VOX | **INTERCOM/PTT** : micro toujours ouvert sur l'interphone, bouton pour parler seulement pour les émissions radio. **PTT** : on appuie pour parler partout, interphone compris (côté I'COM ou côté XMIT de l'interrupteur du câble). **VOX** : le micro s'ouvre à la voix, partout |
| VOX SENS | molette | Règle la sensibilité de la détection vocale |
| **PAD COMM**, **S BAND**, **INTERCOM**, **VHF AM** | T/R, OFF, RCV + molette de volume | T/R : on émet et on reçoit sur cette liaison. RCV : réception seulement. OFF : la liaison est coupée pour ce poste |
| MASTER VOLUME | molette | Volume général dans les écouteurs |
| **AUDIO CONTROL** | NORM, BACKUP | NORM : le poste utilise sa propre électronique. BACKUP : il passe par celle d'un autre poste (si le sien tombe en panne) |
| **SUIT POWER** | POWER, OFF | Alimente les préamplificateurs du micro du casque et ceux de la mesure biomédicale |
| VHF RNG | RESET, NORM | Panneau 9 seulement sur le dessin : remet à zéro la mesure de distance VHF |

Quelques précisions utiles :

- Le bouton pour parler (**PTT**) est sur le câble de communication ou sur la poignée de rotation. Dans l'état « hot mike » de l'INTERCOM/PTT, l'interphone reste ouvert en permanence et seule la radio demande le bouton.
- **Activer un émetteur active aussi son récepteur** : T/R sur S BAND ouvre la voie en émission et en réception.
- En BACKUP, le commandant passe sur le poste du pilote du module lunaire, le pilote du module de commande sur celui du commandant, et le pilote du module lunaire sur celui du pilote du module de commande.
- Chaque poste peut accueillir un second astronaute, pour un fonctionnement de secours.
- Le Block II décrit aussi un **mode relais** : la voix reçue du sol par la bande S est renvoyée par la VHF vers le LM ou l'astronaute en sortie, et inversement. Dans ce mode, le micro du pilote du module de commande n'est pas utilisable.
- La conversation de l'interphone est **enregistrée** par l'enregistreur de bord quand il tourne, mais il n'y a aucun moyen de la réécouter à bord (Block II).

**Dans les checklists** : avant le vol, les trois postes sont mis sous tension (SUIT POWER, POWER sur AUDIO/TONE, MODE sur INTERCOM/PTT), avec des volumes réglés à 5 à peu près, et l'on vérifie les liaisons (« comm checks » : non simulés dans NASSP). À la fin de la checklist PRÉ-LANCEMENT, **PAD COMM passe sur OFF** aux trois postes (le document n'en donne pas la raison ; la liaison par câble avec le pas de tir disparaît de toute façon au décollage).

## VHF/AM : la radio de proximité

La VHF/AM est la radio de proximité : elle sert pour parler à la Terre en orbite et pendant la récupération, au LM, à un astronaute en sortie, et aux équipes de récupération. Le Block II la décrit comme **deux émetteurs et deux récepteurs indépendants**, A sur **296,8 MHz** et B sur **259,7 MHz**.

![Panneau 3, partie basse : bande S, liaison montante, VHF, enregistreur (dessin Apollo 17)](img/telecom-panneau3-radios.png)

| Commande | Positions | Rôle |
|---|---|---|
| **VHF AM A** et **B** | DUPLEX / OFF / SIMPLEX | Choisit le mode. SIMPLEX A : émission et réception sur 296,8 MHz, voix. SIMPLEX B : même chose sur 259,7 MHz. DUPLEX A : émission sur 296,8 et réception sur 259,7 (voix et données biomédicales). DUPLEX B : émission sur 259,7 et réception sur 296,8 (voix et mesure de distance). Les modes B sont les modes de secours |
| **RCV ONLY** | B DATA / OFF / A | Récepteur seul. B DATA : réception des données de télémesure à faible débit du LM. A : récepteur pour surveiller la fréquence pendant la récupération |
| **SQUELCH A**, **B** | molettes | Réglage du seuil de bruit : le récepteur ne s'ouvre que sur un signal plus fort que le seuil |
| **VHF BCN** | ON / OFF | Balise de récupération (voir plus bas) |
| **VHF RANGING** | ON / OFF | Mesure de distance VHF avec le LM |
| **VHF ANTENNA** | LEFT, RIGHT, RECY | Choisit l'antenne (voir ci-dessous) |

![Sélecteur VHF ANTENNA (dessin Apollo 17)](img/telecom-vhf-antenne.png)

**Les antennes.** Le module de service porte deux antennes VHF « scimitar » opposées, l'une du côté +Y (droite), l'autre du côté −Y (gauche). Chacune ne couvre à peu près qu'un hémisphère : **pour couvrir toutes les directions il faut alterner entre elles** avec le sélecteur VHF ANTENNA. La position **RECY** est l'antenne de récupération n° 2 du module de commande, qui sert après l'amerrissage. Le Block II précise que les antennes de récupération se déploient **automatiquement 8 secondes après l'ouverture du parachute principal**.

Les checklists d'Apollo 8 utilisent surtout les points suivants.

- Avant le lancement : VHF ANTENNA sur SM LEFT, essai des radios avec les deux VHF en DUPLEX (essais non simulés dans NASSP), squelch réglé, puis VHF A, B, RCV ONLY, VHF BCN et VHF RANGING remis sur OFF.
- Au retour (RETOUR DE MISSION) : VHF coupées avant l'entrée atmosphérique, puis à 10 000 pieds **VHF ANTENNA sur RECY, VHF AM A en SIMPLEX et VHF BCN sur ON**.
- Si le module de commande se retrouve à l'envers, la procédure coupe les VHF et la balise avant de gonfler les flotteurs (voir FLOAT-BAGS).

## Bande S : la liaison principale

Pour les communications à longue distance, c'est **la bande S** qui assure le lien. Le *Unified S-Band Equipment* (USBE) réunit deux transpondeurs (principal et secondaire) et un émetteur FM. Il fait trois choses à la fois : la **voix** et la **télémesure** vers le sol, la **mesure de distance et de vitesse** (le sol envoie une porteuse que le vaisseau renvoie, et mesure le décalage Doppler et le temps de parcours d'un code), et la **réception des mises à jour** du sol. C'est aussi **le seul moyen d'envoyer de la télévision**.

Fréquences données par le Block II : réception à 2106,4 MHz, émission à 2287,5 MHz par le transpondeur, et 2272,5 MHz pour l'émetteur FM (télévision, instruments scientifiques, relecture de l'enregistreur).

Les commutateurs sont sur le panneau 3 (voir le dessin plus haut).

| Commande | Positions | Rôle |
|---|---|---|
| **S BAND NORMAL – XPNDR** | PRIM / OFF / SEC | Choisit le transpondeur 1 ou 2, ou les éteint. **En passant de PRIM à SEC, on marque un arrêt au centre** pour que le relais interne suive (Block II) |
| **S BAND NORMAL – PWR AMPL** (gauche) | PRIM / centre / SEC | Choisit l'amplificateur de puissance 1 ou 2. Au centre : mode contournement (le D&C parle de *bypass* du transpondeur choisi), amplificateur coupé |
| **S BAND NORMAL – PWR AMPL** (droite) | HIGH / centre / LOW | Niveau de puissance : fort ou faible. Au centre : amplificateur coupé (la feuille d'Apollo 8 note « off (ctr) ») |
| **S BAND NORMAL – MODE (voix)** | VOICE / OFF / RELAY | VOICE : voix du vaisseau. RELAY : renvoie vers le sol la voix VHF du LM, ou la voix et les données d'un astronaute en sortie |
| **MODE (PCM, clé)** | PCM / OFF / KEY | PCM : télémesure numérique. KEY : clé d'urgence (manuel D&C) |
| **MODE (distance)** | RANGING / OFF | Renvoie le code de mesure de distance envoyé par le sol |
| **S BAND AUX – TAPE** | TAPE / OFF / DN VOICE BU | TAPE : relecture de l'enregistreur par l'émetteur FM. DN VOICE BU : voix de secours par le transpondeur choisi, si le PMP tombe en panne (Block II) |
| **S BAND AUX – TV** | TV / OFF / SCI | Active l'émetteur FM et l'amplificateur non choisi : TV = caméra de télévision, SCI = instruments scientifiques |
| **PWR AMPL** (voyant) | rayé / gris | Le manuel D&C dit : rayé quand un amplificateur est activé, gris quand les deux sont éteints. **La feuille d'Apollo 8 et le tutoriel CSM 2 l'utilisent autrement** : rayé au départ, gris après les 90 secondes de chauffe, quand l'amplificateur est prêt. En procédure, on suit la feuille |
| **S BAND SQUELCH ENABLE** | ENABLE / OFF | Active le seuil de bruit de la bande S (le manuel liste le commutateur sans le détailler) |
| **S BAND ANTENNA** (gauche) | A / B / C | Choisit l'une des antennes omnidirectionnelles A, B ou C |
| **S BAND ANTENNA** (droite) | OMNI / D / HI GAIN | OMNI : utilise la gauche. D : antenne omnidirectionnelle D. HI GAIN : antenne à grand gain (désactive les quatre omnidirectionnelles) |

**Les antennes omnidirectionnelles.** Il y en a quatre, A à D, plates et encastrées dans le module de commande, à 45° des axes +Z, −Y, −Z et +Y. Elles servent **près de la Terre**, et en secours à la grande distance. On prend celle qui « voit » le sol : la checklist d'Apollo 8 prend B sur le pas de tir, D au lancement (règle de la documentation d'Apollo 7 : D si l'azimut est inférieur à 96°, sinon C), et la procédure standard de SERVITUDES prend A.

**Ordre de mise en route** (PRÉ-LANCEMENT et tutoriel CSM 2) :

1. XPNDR sur PRIM, puis PWR AMPL sur PRIM et LOW (appel de courant sur le bus principal A).
2. **Attendre environ 1 minute 30** que l'amplificateur chauffe, en surveillant le voyant PWR AMPL.
3. MODE sur VOICE, PCM et RANGING.
4. Antenne : OMNI sur A, D sur OMNI.
5. Squelch, puis débit PCM (voir plus bas).

Dans le tutoriel CSM 2, on met l'amplificateur sur PRIM et HIGH près de la Terre, où la réception est forte et où l'on peut se permettre des transferts rapides ; on n'oublie pas de revérifier le voyant PWR AMPL une fois la procédure engagée.

## L'antenne à grand gain

Aux distances lunaires, les antennes omnidirectionnelles ne suffisent plus (le Block II dit que l'antenne à grand gain donne le gain nécessaire pour la liaison bidirectionnelle à ces distances). L'**antenne à grand gain** (HGA, *High Gain Antenna*) est un réseau de quatre paraboles dont le faisceau se pointe vers la Terre. Elle est repliée contre le module de service et se **déploie à la transposition et à l'amarrage**, quand les panneaux du carénage s'ouvrent (Block II). Elle a deux modes de pointage, automatique ou manuel, et **trois ouvertures de faisceau**.

![Panneau 2G, commandes de l'antenne à grand gain (photographie du manuel Displays and Controls)](img/telecom-hga-panneau-2G.png)

| Commande | Positions | Rôle |
|---|---|---|
| **TRACK** | AUTO / MAN / REACQ | AUTO : l'antenne suit seule la station au sol. MAN : elle va dans la direction réglée avec PITCH et YAW. REACQ : elle balaie pour retrouver la station |
| **BEAM WIDTH** | WIDE / MED / NARROW | Ouverture du faisceau. Plus il est étroit, plus le gain est fort et plus il faut pointer précisément |
| **PITCH POSITION**, **YAW POSITION** | molettes | Pointage manuel en tangage et en lacet |
| Cadrans **PITCH**, **YAW** | degrés | Position actuelle de l'antenne |
| **S-BAND ANT** | cadran | Force du signal reçu **après l'accrochage avec le sol**. Plein cadran : environ −60 dB. Sert à régler au maximum (« tune for max ») |
| **POWER** | POWER / STBY / OFF | POWER : alimente l'antenne. STBY : seulement les chauffages du bras. OFF : tout est coupé |
| **SERVO ELEC** | PRIM / SEC | Choisit l'un des deux servomécanismes redondants |

Gains du Block II :

| Mode | Gain en émission | Gain en réception |
|---|---|---|
| WIDE | 9,2 dB | 3,8 dB |
| MED | 20,7 dB | 22,8 dB |
| NARROW | 26,7 dB | 23,3 dB |

**Pour s'en servir** (Block II, SERVITUDES) : on met le pointage en manuel pour une première acquisition, on cherche le maximum sur le cadran S-BAND ANT, puis on passe en AUTO. **WIDE** est le faisceau facile à accrocher, **NARROW** donne le meilleur gain.

La configuration de départ de la checklist d'Apollo 8 est : POWER sur OFF, TRACK AUTO, BEAM WIDE, SERVO ELEC sur PRIM. Les deux disjoncteurs de l'antenne (HIGH GAIN ANT FLT BUS et GRP 2, panneau 225) sont ouverts avant le lancement ; SERVITUDES demande de les vérifier armés pour la configuration standard. Avant l'entrée atmosphérique, RETOUR DE MISSION remet **POWER sur OFF**.

La procédure de SERVITUDES « Gestion antennes avant orientation vaisseau » donne l'enchaînement pour orienter l'antenne avant une manœuvre : OMNI sur C, D sur HI GAIN, TRACK sur MAN, POWER sur STBY puis POWER, PITCH sur −30°, YAW sur 300°, puis TRACK sur REACQ. La « configuration standard » qui suit remet OMNI sur A, D sur OMNI, TRACK AUTO, BEAM WIDE, STBY, PITCH 0° et YAW 180°. **Les valeurs de pointage ne sont pas expliquées dans les documents ; je les cite telles quelles.**

Si l'antenne atteint la limite de son balayage, le voyant HIGH GAIN ANT SCAN LIMIT s'allume au tableau d'alarmes (URGENCES).

## Liaison montante et télémesure

Le sol peut **envoyer des données** à l'ordinateur de bord (le vecteur d'état, avec P27), des commandes en temps réel, et des données de référence de temps pour l'horloge centrale du vaisseau (CTE). Le récepteur de liaison montante (UDL) reçoit ces messages, les vérifie, et les aiguille. Trois commutateurs de la bande S décident de ce qui passe.

| Commande | Panneau | Positions | Rôle |
|---|---|---|---|
| **UP TLM CM** | 2 | ACCEPT / BLOCK | **Laisse passer ou bloque les messages vers l'ordinateur de bord (CMC)**. En BLOCK, le sol ne peut rien écrire dans le CMC |
| **UP TLM IU** | 2, juste à côté | ACCEPT / BLOCK | Même chose pour l'ordinateur du lanceur (unité instrumentale). Sans effet sur le vol dans NASSP |
| **UP TLM DATA / UP VOICE BU** | 3 | DATA / UP VOICE BU | DATA : le signal de 70 kHz va au récepteur de liaison montante. UP VOICE BU : il va aussi aux centres audio, voie de secours pour la voix si le discriminateur de 30 kHz tombe en panne |
| **UP TLM CMD** | 3 | NORM / RESET / OFF | NORM : alimente l'UDL. RESET : remet à zéro les relais de commandes en temps réel (rappel au centre). OFF : coupe l'UDL |
| **PCM BIT RATE** | 3 | HIGH / LOW | Débit de la télémesure : **HIGH 51,2 kbit/s**, **LOW 1,6 kbit/s**. HIGH aussi pour la vitesse d'enregistrement (voir DSE) |
| **POWER SCE**, **PMP** | 3 | NORM / AUX | Alimentation des équipements qui conditionnent les mesures (SCE) et préparent le signal à émettre (PMP, *Premodulation Processor*) |

**Quand on veut recevoir un transfert** (SERVITUDES, tutoriel CSM 1) : UP TLM CM sur ACCEPT, UP TLM IU sur ACCEPT (pour une éjection TLI), UP TLM DATA sur DATA, PCM BIT RATE sur HIGH si la réception est bonne (près de la Terre), sinon LOW, plus lent mais plus sûr. **Après le transfert, on remet UP TLM sur BLOCK et le débit sur LOW**, pour ne pas laisser le calculateur ouvert à un échange que l'on n'a pas lancé. Voir la fiche P27 et la fiche MFD-ProjectApollo pour la suite (bouton TEL puis SV du MFD).

Après l'insertion, la checklist d'Apollo 8 met PCM BIT RATE sur LOW. Avant le lancement, **UP TLM CMD est sur OFF**, puis repasse sur NORM à T−00:55:00 environ, tandis que **UP TLM CM reste sur BLOCK**.

## L'enregistreur de bande (DSE)

Le DSE enregistre **la télémesure, la voix de l'interphone et trois voies d'instruments scientifiques** pendant le vol propulsé ou quand on est hors de portée radio, et on le **relit** (on l'écoule, « dump ») quand une station sol est en vue. Il enregistre aussi la télémesure du LM.

| Commande | Positions | Rôle |
|---|---|---|
| TAPE RECORDER (gauche) | PCM/ANLG / LM/PCM | Ce que l'on relit : PCM/ANLG = télémesure du CSM, voix CSM et LM et trois voies analogiques scientifiques. LM/PCM = télémesure du LM enregistrée par le CSM |
| TAPE RECORDER (centre) | RECORD / centre / PLAY | Enregistrement, arrêt, ou relecture |
| TAPE RECORDER (droite) | FWD / centre / REWIND | Sens de défilement. REWIND : rembobinage à 120 pouces par seconde |
| **TAPE MOTION** (voyant) | rayé / gris | Le manuel D&C dit : rayé quand la bande défile, gris quand elle est arrêtée. Voir les remarques en fin de fiche |

La vitesse d'enregistrement dépend de PCM BIT RATE : **HIGH = 15 pouces par seconde, LOW = 3,75**. La relecture se règle toute seule d'après le débit enregistré (15 pouces par seconde pour le débit élevé, 120 pour le débit bas). Les données du LM se relisent toujours à 120.

Dans les checklists : avant le vol, on rembobine la bande (RECORD et REWIND, puis retour au centre), puis on met PCM/ANLG, RECORD et FWD pour le lancement. À l'entrée, RETOUR DE MISSION demande d'activer l'enregistrement à DET ≈ 15:00.

## Distance et rendez-vous

**La mesure de distance VHF** donne la distance, la vitesse de rapprochement et un angle entre le CSM et le LM. Elle se déroule ainsi (SERVITUDES, page 17) :

1. VHF AM A sur OFF, VHF AM B sur DUPLEX, VHF RANGING sur ON.
2. Panneau 1 : sélecteur EMS TEST sur ΔV SET / VHF RNG, commutateur MODE sur BACKUP / VHF RNG.
3. Panneau 9 : VHF RNG sur RESET pendant une seconde au moins, puis NORM.
4. Au DSKY : V83 E (puis V16 N54 : distance, vitesse de rapprochement, angle θ) ou V85 E (V16 N53 : distance, vitesse, angle φ). Voir les fiches R31 et P20.
5. À la fin : EMS TEST sur OFF, MODE sur STBY, VHF RANGING sur OFF.

**Le transpondeur de rendez-vous (RNDZ XPNDR)** répond au radar de rendez-vous du LM, en bande X, et sert à mesurer la distance CSM–LM depuis le LM. Il se commande dans la baie d'équipement de gauche (LEB) : PWR / OFF / HEATER et TEST / OPERATE. La checklist de l'équipage de secours le met en chauffage (HEATER) et le sélecteur de test sur OPERATE, puis le coupe en fin de préparation.

## Récupération

Après l'amerrissage, **la balise VHF** (VHF BCN) émet un signal que les équipes de récupération suivent pour trouver la capsule, avec l'antenne de récupération n° 1. L'antenne de récupération n° 2 sert à la voix VHF et au sélecteur VHF ANTENNA sur RECY. Les deux se déploient à 8 secondes après l'ouverture du parachute principal. Une trappe d'accès permet de raccorder une radio de survie à l'une ou l'autre.

## Par phase de vol

| Phase | Ce qu'on fait avec les radios |
|---|---|
| **Pré-lancement** | Postes audio sous tension, essai des liaisons, bande S mise en route (XPNDR PRIM, PWR AMPL, attente 1 min 30), UP TLM CMD sur OFF puis NORM, enregistreur rembobiné, HGA sur OFF |
| **Lancement** | PAD COMM sur OFF, UP TLM CM et IU sur BLOCK, antenne omnidirectionnelle D ou C, enregistreur sur FWD |
| **Insertion et orbite** | PCM BIT RATE sur LOW, UP TLM CM sur ACCEPT si une mise à jour est attendue (P27), puis BLOCK |
| **Croisière lunaire** | Antenne à grand gain déployée à la transposition, pointée et en AUTO, BEAM WIDE par défaut |
| **Rendez-vous** | VHF B en DUPLEX, VHF RANGING, mesure de distance (R31, P20) |
| **Retour** | HGA sur OFF, VHF coupées avant l'entrée, enregistreur activé vers DET 15:00 |
| **Descente** | À 10 000 pieds, VHF ANTENNA sur RECY, VHF AM A sur SIMPLEX, VHF BCN sur ON |

## En cas d'urgence

- **Perte du bus alternatif 1 pendant l'entrée** : bande S sur le transpondeur secondaire et l'amplificateur secondaire (XPNDR sur SEC, PWR AMPL sur SEC), d'après URGENCES.
- **Économie d'énergie** (URGENCES, tension basse) : on coupe d'abord ce qui consomme le plus, avec le gain de courant donné par le document : **RANGING sur OFF (1,4 A)**, **S BAND AUX TAPE sur OFF (5,3 A)**, **S BAND AUX TV sur OFF (5,3 A)**.
- **Couper les communications radio tout en gardant la voix** : MODE PCM sur OFF, S BAND AUX TAPE sur DN VOICE BU, UP TLM CMD sur RESET puis OFF, PCM BIT RATE sur HIGH, TAPE RECORDER sur OFF, SCE PWR sur OFF (le document note aussi les courants économisés pour ces lignes ; je ne les ai pas repris, car la mise en page ne permet pas de les associer sûrement à chaque ligne).

## Remarques et points à confirmer

- **Panneau du commutateur UP TLM IU** : le dessin du panneau 2 montre les deux commutateurs ACCEPT / BLOCK (CM et IU) côte à côte, et le tutoriel CSM 2 demande « CM et IU sur ACCEPT » au tableau 2. La feuille d'Apollo 8 numérote celui-ci 122.
- **Voyant PWR AMPL** : le D&C (série J) et la feuille d'Apollo 8 ne se lisent pas de la même façon, voir le tableau de la bande S. Je n'ai pas pu trancher.
- **Voyant TAPE MOTION** : le D&C dit rayé pendant que la bande défile. C'est cohérent avec la checklist de lancement (enregistreur sur FWD), mais la checklist de l'équipage de secours attend aussi le voyant rayé avant tout défilement : le désaccord n'est pas résolu.
- **Valeurs de pointage de l'HGA** (−30°/300°, 0°/180°) : citées de SERVITUDES, non expliquées.
- **Ouvertures de faisceau** de l'HGA : le Block II les donne, mais le scan est illisible pour les valeurs d'ouverture du faisceau MED ; je n'ai gardé que les gains.
- **Mode relais** et **clé d'urgence** (MODE KEY) : décrits par le Block II et le D&C, non utilisés par les checklists d'Apollo 8.
- **Débit PCM à la montée** : la checklist d'Apollo 8 met LOW à l'insertion ; le tutoriel CSM 1 présente HIGH comme la valeur pour une bonne réception.
- **NASSP** : la voix (CAP COM, interphone) n'est pas simulée ; la télémesure l'est partiellement (MFD Project Apollo, bouton TEL). Le tutoriel CSM 1 qualifie les radios de partie la moins développée.
