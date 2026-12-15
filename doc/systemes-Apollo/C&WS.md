# C&WS, Caution & Warning System

Le C&WS surveille les paramètres critiques du module de commande (CM) et du module de service (SM). Quand une valeur sort de sa plage, il allume un voyant précis, allume les MASTER ALARM et émet une tonalité dans les casques. En vol, l'essentiel est de savoir quoi faire quand l'alarme sonne, de choisir le bon mode du système, et de connaître pour chaque voyant l'instrument qui donne la valeur.

Sources : manuel Block II (section 2.10), manuel *Displays and Controls* (panneau 2A), manuel SC012, checklists de PRÉ-LANCEMENT et de SERVITUDES, fiche URGENCES.

## Quand l'alarme sonne

1. **Appuyer sur un MASTER ALARM** (ils sont sur les panneaux 1, 3 et LEB 122). Cela éteint les MASTER ALARM et coupe la tonalité, et le système est prêt à signaler une autre panne. Le voyant du système en cause reste allumé tant que l'anomalie persiste.
2. **Lire le voyant**, puis l'instrument indiqué dans le tableau ci-dessous pour voir la valeur réelle.
3. **Traiter la panne** avec la fiche du système concerné.

Le MASTER ALARM du panneau 3 est à droite des commutateurs FUEL CELL :

![Panneau 3 : le bouton MASTER ALARM (entouré en rouge) est à droite des commutateurs FUEL CELL (photo du manuel Displays and Controls, panneau 3B)](img/cws-master-alarm-panneau3.png)

Deux précisions du manuel Block II :
- Si une deuxième anomalie touche **le même voyant** alors que la première n'est pas corrigée, le MASTER ALARM ne se rallume pas. Une panne sur un autre voyant le rallume.
- En mode **ACK**, les voyants ne s'allument pas (seuls les MASTER ALARM et la tonalité réagissent). Pour savoir quel voyant est en cause, appuyer sur un MASTER ALARM : le voyant s'allume tant qu'on appuie, et on peut le rappeler ainsi tant que l'anomalie existe.

## Commutateurs

Les quatre commutateurs CAUTION/WARNING sont sur le panneau 2, de gauche à droite.

![Les quatre commutateurs CAUTION/WARNING du panneau 2, numérotés de 1 à 4 de gauche à droite](img/cws-commutateurs-panneau2.png)

- **Commutateur 1, mode (NORM / BOOST / ACK)**
  - NORM : fonctionnement normal, pour la majeure partie de la mission.
  - BOOST : pendant l'ascension, le MASTER ALARM du panneau 1 ne s'allume pas, pour qu'on ne le confonde pas avec le voyant rouge ABORT tout proche. Les autres voyants fonctionnent normalement. On se sert alors du MASTER ALARM du panneau 3 pour surveiller et acquitter.
  - ACK : les voyants d'état sont inhibés pour ne pas éblouir l'équipage dans le noir ; voir ci-dessus pour les consulter.
- **Commutateur 2, surveillance (CSM / CM)**
  - CSM : le système surveille le CM et le SM. À utiliser avant la séparation.
  - CM : désactive les voyants et indicateurs d'événement du SM. À placer juste avant la séparation CM/SM, pour éviter une cascade de fausses alertes.
- **Commutateur 3, alimentation (1 / 2, centre pour couper)** : choisit l'alimentation du système. Au pré-lancement, on passe d'abord sur 2, puis sur 1 (le SC012 le nomme CAUT/WARN POWER, MDC-25). La position centrale coupe toute l'alimentation.
- **Commutateur 4, test des voyants (LAMP TEST 1 / 2, à rappel)** : la position 1 allume les voyants de gauche et le MASTER ALARM du panneau 1 ; la position 2 allume les voyants de droite et le MASTER ALARM du panneau 3. Le test complet se fait avec le commutateur 1 sur NORM ou ACK ; en BOOST, tout se teste sauf le MASTER ALARM du panneau 1. Pour tester les voyants du SM, le commutateur 2 doit être sur CSM ; ceux du CM se testent dans les deux positions. Le troisième MASTER ALARM (LEB 122) se teste avec CONDITION LAMPS sur TEST.

## Le tableau des voyants

![Tableau des voyants du C&WS sur le panneau 2 : à gauche les voyants du CM et du SM, à droite les voyants électriques et des piles à combustible (photo du manuel Displays and Controls, panneau 2A)](img/cws-voyants-panneau2.png)

Les voyants sont jaunes, sauf cinq rouges : **CMC, ISS, C/W, O2 FLOW HI et SUIT COMPRESSOR**. Sur la photo, ils sont dans les cases sombres en bas à droite, dont les libellés ne sont pas lisibles.

La colonne « Module » dit quand le voyant est actif : un voyant « SM » est ignoré quand le commutateur 2 est sur CM.

### Tableau de gauche

| Voyant | Module | Condition | Où lire la valeur |
|---|---|---|---|
| BMAG 1 TEMP / BMAG 2 TEMP | CM | Un gyroscope BMAG sous 168 °F ou au-dessus de 172 °F. Laisser le commutateur BMAG POWER sur WARM UP jusqu'à l'extinction du voyant | aucun |
| CO2 PP HI | CM | Pression partielle de CO2 à 7,6 mmHg (la fiche d'urgence l'appelle « CO2 PRESS », nom trompeur) | PART PRESS CO2 (tableau 2) |
| PITCH GMBL 1 / 2, YAW GMBL 1 / 2 | SM | Surintensité dans un moteur d'entraînement de cardan du SPS (un par moteur, deux moteurs par axe), le seuil dépendant du temps et de la température. Ce n'est pas le blocage de cardans de l'IMU, qui a son propre voyant GIMBAL LOCK sur le DSKY (angle de cardan intermédiaire au-dessus de 70°) | aucun |
| HI GAIN ANT SCAN LIMIT | — | Limite de balayage de l'antenne à grand gain de la bande S dépassée | voir remarques |
| CRYO PRESS | SM | Pression d'un réservoir cryogénique : O2 sous 800 ou au-dessus de 950 psia, H2 sous 220 ou au-dessus de 270 psia | CRYOGENIC TANKS PRESSURE (tableau 2) |
| GLYCOL TEMP LOW | CM | Glycol primaire sorti des radiateurs à −30 °F, boucle primaire seulement | ECS RADIATOR TEMP, PRIM OUTLET (tableau 2) |
| CM RCS 1 / 2 | CM | Pression d'hélium du collecteur sous 260 ou au-dessus de 330 psia. Actif seulement avec le commutateur 2 sur CM | CM RCS PRESS, MANF (tableau 2) |
| SM RCS A, B, C, D | SM | Température de l'ensemble sous 75 °F ou au-dessus de 205 °F, ou pression secondaire de carburant sous 145 psia ou au-dessus de 215 psia | SM RCS TEMP PKG et PRESS-S (tableau 2) |

### Tableau de droite

| Voyant | Module | Condition | Où lire la valeur |
|---|---|---|---|
| SPS FLANGE TEMP HI | — | Bride de l'injecteur du moteur SPS à 480 °F. Voyant débranché à partir du CSM 108 (Apollo 8 est le CSM 103) | voir remarques |
| FC 1 / 2 / 3 | SM | Pile à combustible : débit H2 au-delà de 0,16 lb/h, débit O2 au-delà de 1,27 lb/h, température de paroi sous 360 ou au-dessus de 475 °F, condenseur sous 155 ou au-dessus de 175 °F, pH de 9, sortie du radiateur à moins de −30 °F | FUEL CELL (tableau 3) : débit H2-O2, MODULE SKIN, MODULE TEMP COND EXH, indicateurs pH HI et FC RAD TEMP LOW |
| INV 1 / 2 / 3 TEMP HI | CM | Onduleur au-dessus de 190 °F | aucun |
| SPS PRESS | SM | Pression d'hélium du réservoir de carburant ou de comburant sous 157 ou au-dessus de 200 psia | SPS PRPLNT TANKS, PRESS FUEL et OXID (tableau 3) |
| AC BUS 1 / AC BUS 2 | CM | Tension alternative sous 95 V ou au-dessus de 130 V. En surtension, l'onduleur est déconnecté du bus | AC VOLTS (tableau 3) |
| FC BUS DISCONNECT | SM | Courant de pile au-delà de 75 A, ou courant inverse supérieur à 4 A pendant 1 à 10 s (4 s selon la fiche d'urgence) | DC INDICATORS FC 1, 2, 3 et DC AMPS (tableau 3) |
| AC BUS 1 / 2 OVERLOAD | CM | Surcharge de l'onduleur : 27 à 30 A pendant 10 à 20 s d'après la fiche d'urgence (le tableau du Block II est illisible sur ce point) | AC VOLTS (tableau 3) |
| CREW ALERT | — | Signal envoyé par le sol, par une commande en temps réel passant par la liaison montante (UDL). Il n'a pas de cause à bord. Seul un second signal du sol l'éteint | aucun |
| MN BUS A / B UNDERVOLT | CM | Tension du bus principal continu à 26,25 ± 0,1 V | DC VOLTS (tableau 3) |
| SPS ROUGH ECO, SPS PU SNSR | — | Libellés visibles sur la photo, non définis dans les documents consultés | — |

### Voyants rouges

| Voyant | Module | Condition | Où lire la valeur |
|---|---|---|---|
| CMC | CM | Défaut de l'ordinateur : perte de l'alimentation, panne d'horloge ou de compteur, erreur de parité, boucle trop longue, TC trap, night watchman. Certains de ces défauts provoquent un restart | voyant CMC du LEB 122 |
| ISS | CM | Défaut de la centrale inertielle : IMU (erreur de servo supérieure à 2,9 mrad pendant 2 s sur un axe, alimentations de 3200 cps ou 800 sous 50 %), PIPA (impulsions absentes ou anormales) ou CDU (erreur fine supérieure à 1 V). Le CMC inhibe le signal IMU en alignement grossier, et le signal PIPA sauf pendant une translation ou une poussée qu'il commande | voyant ISS du LEB 122 ; un défaut PIPA allume aussi PGNC et PROGRAM sur le DSKY |
| C/W | CM | Tension d'alimentation du C&WS hors plage (±11,7 ou ±13,9 V). La tonalité est inopérante | aucun |
| O2 FLOW HI | CM | Débit d'oxygène de 1 lb/h pendant environ 16 s (16,5 s dans la fiche d'urgence) | O2 FLOW (tableau 2) |
| SUIT COMPRESSOR | — | Pression différentielle du compresseur de scaphandres sous 0,22 psia | SUIT COMPR ΔP (tableau 2) |

## Alimentation

Le C&WS reçoit du courant continu 28 V des bus principaux A et B. Deux disjoncteurs C/W, MNA et MNB, sont sur le panneau 5 ; la fermeture d'un seul suffit au fonctionnement normal.

![Les deux disjoncteurs C/W MNA et MNB du panneau 5 (le disjoncteur LM PWR-1 à droite n'a pas de rapport)](img/cws-disjoncteurs-panneau5.png)

- **Deux alimentations redondantes** dans l'unité de détection, choisies par le commutateur 3. Le SC012 donne comme source la pile à combustible avant la séparation CSM/CM, les batteries du CM après.
- **Défaut d'alimentation** : le voyant C/W s'allume et le MASTER ALARM s'active, mais la tonalité n'est pas émise. Sélectionner l'autre alimentation avec le commutateur 3 éteint le voyant ; réarmer alors l'alarme.
- **Passage d'une alimentation à l'autre** : le commutateur passe par OFF, ce qui allume le voyant C/W et active le MASTER ALARM. Il faut acquitter.
- **Si les deux alimentations sont perdues**, le C&WS ne signale plus que les alarmes « événement » : CMC, ISS, BMAG 1 et 2 TEMP, SPS ROUGH ECO, PITCH et YAW GMBL, O2 FLOW HI, AC BUS 1 et 2, AC BUS 1 et 2 OVERLOAD, MN BUS A et B UNDERVOLT, CREW ALERT. Les voyants de mesure analogique ne fonctionnent plus.

Pour la tonalité, chaque astronaute peut la couper dans son casque avec l'interrupteur POWER de son panneau audio (9 pour le commandant, 10 pour le pilote du CM, 6 pour le pilote du LM) : AUDIO/TONE laisse passer l'alarme, AUDIO la bloque (voix seules), et il existe une position OFF. Le niveau de la tonalité est préréglé et n'est pas modifiable. Un boîtier d'alarme complémentaire (tone booster, stocké sous le casier A3) peut aussi réveiller l'équipage pendant le sommeil, car il réagit à la lampe MASTER ALARM.

## Remarques et points à confirmer

- **Nombre de voyants** : le manuel *Displays and Controls* annonce 37 voyants, mais la liste qu'il donne n'en nomme que 36. La photo du tableau montre 39 positions : les 36 nommés plus SPS PRESS, SPS ROUGH ECO et SPS PU SNSR. Les procédures de test et les feuilles de vérification donnent 34 (14 à gauche, 20 à droite). Je ne sais pas expliquer ces écarts ; ils tiennent peut-être à la version du vaisseau. Je n'ai pas pu rattacher chaque voyant du checklist à une case de la photo.
- **Voyants à confirmer** : HI GAIN ANT SCAN LIMIT est absent de la liste du Block II et du SC012, mais présent sur la photo et dans *Displays and Controls*. Le voyant SPS FLANGE TEMP HI est débranché à partir du CSM 108 (Block II). Le SC012 (Apollo 12) liste à la place SPS WALL TEMP HI, à 378 °F.
- **CREW ALERT** : le Block II et *Displays and Controls* disent la même chose, le signal vient du sol et ne s'éteint que par un signal du sol. La mention « pH HI du tableau 3 » de la fiche d'urgence est probablement une confusion avec l'indicateur pH HI des piles à combustible, un autre indicateur.
- **Valeurs des piles à combustible** : la fiche d'urgence donne 0,171 lb/h (H2), 1,276 lb/h (O2) et 150 à 175 °F (condenseur), un peu différents du Block II (0,16, 1,27, 155 à 175). Je retiens le Block II.
- **Panneaux** : les manuels disent « panneau 2 », « panneau 1 », « panneau 3 » et « panneau 122 », et *Displays and Controls* parle aussi du panneau 2A (voyants et commutateurs du C&WS) et du panneau 1A (MASTER ALARM de gauche). Le suffixe « 3B » des notes d'origine ne figure pas dans ces documents.
- **Panneau 229** : écarté. Le disjoncteur C/W de ce panneau n'apparaît pas dans les manuels.
- **Liens avec les bus** : le schéma du SC012 relie l'une des alimentations du C&WS au bus MN A. L'autre n'est pas identifiée dans le texte extrait ; les disjoncteurs MNA et MNB du panneau 5 restent à relier aux positions 1 et 2 du commutateur 3.
- **Module lunaire** : l'introduction d'origine disait que le système surveille aussi le LM. Les extraits consultés ne décrivent que le CM et le SM.
