# ECS, Environmental Control System

L'ECS tient l'air respirable, la pression, la température et l'eau pour les trois astronautes, et refroidit l'électronique de bord, dont l'IMU. En vol on y intervient peu : on le configure avant le lancement, on surveille quelques indicateurs, on fait des gestes ponctuels (évaporateur, vidanges, respiration de la cabine) et on prépare le retour. Cette fiche suit cet ordre : où sont les commandes, ce qu'on lit, ce qu'on fait à chaque phase, ce qui alarme.

Sources : manuel *Displays and Controls* (panneaux 2, 4 et planches des panneaux 300 à 645), manuel Block II, tutoriel CSM 2, checklists de SERVITUDES, PRÉ-LANCEMENT, RETOUR DE MISSION, URGENCES et SYSTÈMES APOLLO. Les repères numérotés (325, 326, 377…) sont ceux des panneaux de NASSP ; dans « 2 : [GLYCOL EVAP] sw », le premier nombre est le numéro de tableau.

## Où sont les commandes

La plupart des commandes ECS que l'on manipule sont sur le **tableau 2** (indicateurs et commutateurs). Les pompes et compresseurs sont sur le tableau 4, leurs disjoncteurs aussi. Les vannes à poignée (300 à 382, 600 à 602) sont dans les baies d'équipement et sous la console.

| Repère | Contenu ECS |
|---|---|
| Tableau 2 | Indicateurs (RADIATOR TEMP, GLY EVAP, ACCUM, H2O, SUIT CAB ΔP, PART PRESS CO2, O2 FLOW, TEMP, PRESS), commutateurs GLYCOL EVAP, ECS RADIATORS, SUIT CIRCUIT, SEC COOLANT LOOP, CABIN FAN, CABIN TEMP |
| Tableau 4 | ECS GLYCOL PUMPS, SUIT COMPRESSOR (disjoncteurs AC1/AC2 puis commutateurs 1 et 2) |
| Tableau 5 | Disjoncteurs : 12 de l'ENVIRONMENTAL CONTROL SYSTEM, 5 du SECONDARY COOLANT LOOP, 6 des CABIN FAN, 6 des ECS RADIATORS, 6 des pompes AC1/AC2 |
| Tableau 7 | DIRECT O2 |
| Tableau 101 | WASTE H2O DUMP, URINE DUMP |
| 300, 301, 302 | Leviers de distribution des scaphandres (SUIT FULL FLOW, CABIN FLOW) |
| 303 | PRIMARY / SECONDARY CABIN TEMP |
| 304, 305 | DRINKING WATER SUPPLY (304), FOOD PREPARATION WATER (305, eau chaude et froide, vidange) |
| 325 | CABIN PRESSURE RELIEF (deux leviers), PRIM GLYCOL TO RADIATORS |
| 326 | OXYGEN (SURGE TANK, SM SUPPLY, REPRESS PKG), GLYCOL RESERVOIR |
| 350 | Accès à l'absorbeur de CO2 (CO2 CANISTER DIVERTER VALVE) |
| 351, 352, 375, 377 à 382 | Vannes de l'ECS : CABIN REPRESS, EMERGENCY CABIN PRESSURE, PRESSURE RELIEF, PLVC, glycol secondaire, accumulateur, régulateur de demande |
| 600, 601, 602 | Vanne d'équilibrage de pression de l'écoutille, REPRESS O2 VALVE, manomètre de repressurisation |
| 604 | Commutateur SUIT PRESS ALARM (ON / OFF) |

### Tableau 2 : indicateurs et commutateurs

![Panneau 2, partie ECS et réservoirs cryogéniques (photo du manuel Displays and Controls)](img/ecs-panneau2-photo.png)

Le sélecteur **ECS INDICATORS** (PRIM / SEC) choisit la boucle dont on lit les quatre cadrans à sa droite : il faut le placer sur la bonne boucle avant de lire quoi que ce soit.

![Indicateurs ECS du tableau 2 : sélecteur ECS INDICATORS, RADIATOR TEMP (INLET, OUTLET), GLY EVAP (TEMP, STEAM PRESS, PRESS)](img/ecs-indicateurs-panneau2.png)

| Indicateur | Ce qu'il montre |
|---|---|
| RADIATOR TEMP, PRIM/SEC | Température du glycol qui entre dans les radiateurs (INLET) |
| RADIATOR TEMP, PRIM | Température du glycol qui sort des radiateurs primaires (OUTLET) |
| RADIATOR TEMP, SEC | Température du glycol qui sort des radiateurs secondaires |
| GLY EVAP TEMP | Température du glycol à la sortie de l'évaporateur |
| GLY EVAP STEAM PRESS | Pression de la vapeur évacuée par l'évaporateur |
| GLY DISCH PRESS | Pression de sortie des pompes de glycol |
| ACCUM | Quantité de glycol dans l'accumulateur (boucle choisie par ECS INDICATORS) |
| H2O | Quantité d'eau dans le réservoir d'eau potable ou d'eaux usées (selon H2O QTY IND) |
| SUIT / CABIN TEMP | Température de l'atmosphère des scaphandres et de la cabine |
| SUIT / CABIN PRESS | Pression des scaphandres et de la cabine |
| PART PRESS CO2 | Pression partielle de CO2 dans le circuit des scaphandres |
| SUIT CAB ΔP | Différence de pression entre scaphandres et cabine |
| O2 FLOW | Débit total d'oxygène issu du régulateur principal |
| ECS RADIATORS (indicateur) | Gris : régulation de débit n° 1 en service. Chiffre 2 : n° 2 en service |
| CRYOGENIC TANKS PRESSURE / QUANTITY | Pression et pourcentage restant des réservoirs d'O2 et d'H2 du SM. L'indicateur de pression d'O2 sert aussi à lire le SURGE TANK du CM avec O2 PRESS IND |

Les commutateurs du bas du tableau 2 :

- **GLYCOL EVAP** : TEMP IN (AUTO ou MAN), STEAM PRESS (AUTO ou MAN, puis INCR / DECR), H2O FLOW (AUTO, centré = coupé, ON = débit maximal).
- **ECS RADIATORS** : FLOW CONT (AUTO, 1, 2, PWR, MAN SEL), HEATER (PRIM 1, PRIM 2, SEC, OFF).
- **SUIT CIRCUIT** : HEAT EXCH ON ou BYPASS ; H2O ACCUM AUTO 1 / 2 ou manuel.
- **SEC COOLANT LOOP** : PUMP (AC1, AC2 ou OFF) et EVAP.
- **H2O QTY IND** : POT ou WASTE pour l'indicateur d'eau. **POT H2O HTR** : MNA, MNB ou OFF.
- **CABIN FAN 1 et 2**, **CABIN TEMP** (AUTO / MAN et molette).

![Commutateurs GLYCOL EVAP du tableau 2 : TEMP IN, STEAM PRESS (AUTO, MAN, INCR, DECR) et H2O FLOW](img/ecs-commutateurs-evaporateur.png)

### Vannes à poignée

Ce sont les commandes mécaniques des baies d'équipement. Elles se règlent en début de mission et à quelques moments précis.

| Commande | Rôle et usage |
|---|---|
| 325 PRIM GLYCOL TO RADIATORS | Tirée = BYPASS, poussée = NORMAL. En BYPASS le glycol ne circule que dans le CM : au lancement les radiateurs sont inutilisables à cause de l'échauffement aérodynamique. On les isole dans les quatre minutes qui précèdent le décollage (le manuel Block II donne environ 75 secondes ; la feuille d'Apollo 8 : T−00:02:00). Dans l'espace, poignée repoussée dès que le radiateur est refroidi : c'est la position normale de croisière. Tirée seulement ponctuellement |
| 377 GLYCOL TO RADIATORS SEC | NORMAL ou BYPASS pour les radiateurs du circuit secondaire |
| 326 GLYCOL RESERVOIR (INLET, BYPASS, OUTLET) | Entrée, contournement et sortie du réservoir. BYPASS ouvert en fonctionnement normal : le réservoir de glycol n'est utilisé que pendant le lancement |
| 378 PRIM GLYCOL ACCUM | CLOSE isole l'accumulateur en cas de défaillance ; le réservoir le remplace |
| 379 PRIM ACCUM FILL | Remplissage de l'accumulateur primaire |
| 382 SUIT HT EXCH PRIMARY / SECONDARY GLYCOL | Alimente l'échangeur de chaleur des scaphandres : FLOW ou BYPASS. Le sous-tableau 382 est protégé par un clapet à ouvrir |
| 382 PRIMARY GLYCOL EVAP INLET TEMP | Vanne MIN à MAX qui dérive une partie du fluide pour le réchauffer si la température de retour tombe sous 43 °F (nominal 45 °F). Motorisée : elle change seule d'orientation, y compris en accélération temporelle. Le secondaire n'en a pas : il a un réchauffage électrique |
| 382 EVAP WATER CONTROL (PRIMARY, SECONDARY) | AUTO pour l'alimentation en eau des évaporateurs |
| 382 WATER ACCUMULATOR | Vannes RMTE |
| 303 PRIMARY CABIN TEMP (et SECONDARY CABIN TEMP) | Vers H, glycol chaud à l'échangeur de cabine ; vers C, glycol froid. Le réglage manuel à la clé hexagonale n'est pas implémenté dans NASSP |
| 300, 301, 302 | SUIT FULL FLOW (scaphandres portés) ou CABIN FLOW (gaz vers la cabine, équipage en partie équipé) |

![Vannes 325 (glycol vers les radiateurs, CABIN PRESSURE RELIEF) et 326 (réservoir de glycol, oxygène)](img/ecs-vannes-325-326.png)

![Leviers des scaphandres 300 à 302 et température de cabine 303](img/ecs-leviers-300-303.png)

![Vannes 375 à 379 : surge tank, PLVC, glycol secondaire, accumulateur primaire](img/ecs-vannes-375-379.png)

![Panneaux 380 (régulateur de demande, SUIT CIRCUIT RETURN VALVE) et 382 (coolant control panel)](img/ecs-panneaux-380-382.png)

![Panneaux 351 (régulateurs de pression, EMERGENCY CABIN PRESSURE, repressurisation) et 352 (eaux usées)](img/ecs-panneaux-351-352.png)

![Vannes d'écoutille 600 (équilibrage de pression), 601 (REPRESS O2) et manomètre 602](img/ecs-ecoutille-600-602.png)

## Utilisation pendant la mission

### Avant le lancement

1. **Activation de l'ECS et des circuits de glycol** (vers T−3:20) : armer les disjoncteurs du tableau 5, puis les pompes sur AC1 une à une, en vérifiant la pression GLY EVAP et le niveau d'accumulateur. Au même moment on met le circuit en configuration de lancement : vannes 325, 326, 377, 378, 379, 351, 375, FLOW CONT, évaporateurs.
2. **CO2 à surveiller** : PART PRESS CO2 régulièrement à partir de T−3:00, avant la mise en service du C/W.
3. **IMU** : « ECS GLYCOL PUMPS sur 1-AC1 » est dans le même bloc que BMAG PWR et G/N PWR sur AC1. Le glycol doit refroidir la centrale avant son alignement.
4. **Entrée de l'équipage (T−2:40)** : Project Apollo MFD > CRW fixe l'équipage à 3. NASSP fait consommer l'air à l'équipage même écoutille ouverte : ne pas tarder à pressuriser les scaphandres.
5. **Pressurisation des scaphandres** : disjoncteurs du SUIT COMPRESSOR armés, compresseur 1 sur AC1 (ventilation audible), SUIT COMPR ΔP vers 0,5 à 0,9 PSI.
6. **Fermeture de l'écoutille et pressurisation de la cabine** : vérifier que le levier d'équilibrage (600) est en position P et ne plus le toucher, sinon on perd l'affichage SUIT/CABIN de TEMP, PRESS et PART PRESS CO2. REPRESS O2 VALVE (601) et EMERGENCY O2 VALVE (600) fermées, manomètre (602) vers 900 PSI. Valeur trop basse : procédure de fermeture de l'écoutille / pressurisation (page 44 du manuel).
7. **Quatre minutes avant le décollage** : radiateurs en BYPASS (vanne 325 tirée).

Pression et débit d'O2 attendus au sol : débit réglé vers 0,2 lb/h pour purger les scaphandres, puis vers 0,6 lb/h juste avant l'entrée de l'équipage (légère surpression, scaphandres non pollués). Commande REPRESS fermée.

### En vol

- **Montée** : la cabine reste en liaison avec l'extérieur jusqu'à 6 PSI, puis les évents CABIN PRESSURE RELIEF maintiennent cette valeur. Le réservoir de glycol est dans la boucle pendant le lancement.
- **Orbite d'attente** : DIRECT O2 fermée pour économiser l'oxygène, vanne 325 repoussée pour utiliser les radiateurs une fois refroidis.
- **Croisière** : cabine régulée à 5 PSIA, débit d'O2 vers 0,4 lb/h, glycol primaire en NORMAL, CO2 vérifié régulièrement. À chaque période de repos : vérifier le CO2, fermer la vidange des déchets et l'évent, EMERGENCY CABIN PRESSURE sur BOTH, vannes d'oxygène dans leur position, ouvrir DIRECT O2 au maximum jusqu'à environ 5 PSIA aux deux indicateurs (SUIT et CABIN), puis la remettre à mi-course.
- **Eau** : l'eau potable est produite par les piles à combustible, stockée dans le SM, puis remplit le réservoir du CM par l'ombilical ; au décollage le CM n'emporte qu'une autonomie réduite. La vidange des eaux usées et des urines ne fonctionne que si le CSM est séparé du S-IVB. Armer le disjoncteur du réchauffeur (WASTE H2O DUMP HTR ou URINE DUMP HTR), mettre en chauffe, puis ouvrir la vanne (352 pour l'eau usée, 251 OVBD DRAIN pour les urines). Une vidange de réservoir saturé prend environ 35 minutes ; laisser environ un quart du réservoir pour l'évaporateur. Quand l'accumulateur dépasse 85 %, vanne 352 PRESSURE RELIEF sur OFF. Sur WASTE, si moins de 30 %, 379 PRIM ACCUM FILL sur ON, puis sur OFF vers 45 à 55 %.
- **Dépressurisation** (cas d'urgence) : les scaphandres restent à 3,5 PSIA. L'EMERGENCY CABIN PRESSURE donne un fort débit pour garder 3,5 PSIA au moins 5 minutes et compense une fuite d'au plus 1/2 pouce.

### Équipage partiel ou manches de chemise

L'équipage contamine l'atmosphère de la cabine, et les contaminants ne peuvent pas être retirés du circuit des scaphandres. Il faut donc reconfigurer le conditionnement pour que le gaz sorte vers la cabine par le bloc SUIT CIRCUIT RETURN VALVE.

- **Partiellement équipé** : débrancher les tuyaux de retour et les obturer avec les bouchons.
- **Manches de chemise** : déconnecter les tuyaux (en les obturant) et placer les leviers 300, 301 et 302 sur CABIN FLOW. Le checklist de pré-lancement les met sur SUIT FULL FLOW (scaphandres portés).

### Avant la séparation et la rentrée (checklist de retour)

1. **À −04:15:00** : remplir le réservoir d'O2 du CM. REPRESS PKG sur FILL pendant 10 s puis ON, vérifier SURGE TANK au-dessus de 865 PSIA, REPRESS PKG sur OFF.
2. **De −04:15:00 à −03:45:00** : vérification de l'environnement équipage, EVAP WATER CONTROL sur AUTO (secondaire puis primaire), SUIT HT EXCH sur FLOW.
3. **À −02:15:00** : activation de l'évaporateur secondaire. ECS INDICATORS sur SEC, pompe secondaire sur AC2, SEC COOLANT LOOP sur EVAP, vérification des pressions et de la température de sortie. Un peu plus tard : SUIT CIRCUIT HEAT EXCH en BYPASS 20 s, puis ON 20 s, puis OFF, et ECS INDICATORS revient sur PRIM.
4. **Avant la séparation** : le circuit du CM est isolé du SM (vannes 325 et 377), et le circuit des scaphandres est isolé de la cabine : le bloc de régulation commande alors la pression des scaphandres. Le tutoriel place la séparation à 110 000 ft.
5. **À 50 000 ft** : leviers haut et bas de CABIN PRESSURE RELIEF sur BOOST ENTRY.
6. **À 20 000 ft** : si la pression cabine n'est pas remontée vers 16 PSIA, leviers du haut sur BOOST ENTRY et du bas sur DUMP.
7. **À 3 000 ft** : leviers du bas sur DUMP. **À 800 ft** : leviers du bas sur CLOSE. Pendant la descente, la cabine est maintenue en pression jusqu'à ce que la pression extérieure dépasse celle de l'habitacle de 0,9 PSI ; la soupape de cabine s'ouvre alors.

### Après l'amerrissage

La cabine est ventilée par l'air ambiant en ouvrant la valve POST LDG VENT (déverrouillée) et par les ventilateurs : 150 ft³/min en position haute, 100 en position centrale, le bruit étant nettement audible sur VENT HIGH. Le commutateur POST LANDING VENT se place sur HIGH ou LOW, puis sur OFF.

## Procédures de la boucle de glycol

Ces gestes sont tirés de SERVITUDES. Dans la plupart, on met d'abord ECS INDICATORS sur la boucle concernée pour lire les bons cadrans.

- **Activer la boucle primaire** : ECS INDICATORS sur PRIM, pompes 2 puis 1 sur AC1 en vérifiant pression et accumulateur. Radiateurs : FLOW CONT en MAN SEL sur PWR, puis AUTO sur 2, AUTO sur 1, 2 sur AUTO, PWR sur OFF. Enfin régler le débit d'oxygène avec DIRECT O2.
- **Évaporateur primaire** : activer avec STEAM PRESS et H2O FLOW sur AUTO. Désactiver avec STEAM PRESS sur MAN, H2O FLOW sur OFF, puis INCR pendant une minute. Réapprovisionner : STEAM PRESS sur MAN, INCR pendant une minute puis OFF, attendre 15 minutes, H2O FLOW sur ON deux minutes puis AUTO. Un transfert complet de la valve prend environ 58 secondes.
- **Vérifier l'évaporateur primaire** : avec Project Apollo MFD > ECS > PRM, on émule la charge thermique (−2400 pour le minimum, 3000 pour le maximum, 0 pour revenir). Charge minimale : après 30 minutes INLET sous 60 °F et PRIM OUTLET vers −10 °F. Si PRIM OUTLET sort des limites, GLYCOL TEMP LOW s'allume et l'alarme se déclenche ; le témoin s'éteint environ deux minutes après le retour de HEATER sur PRIM 1. Charge maximale : les températures montent hors échelle puis redeviennent normales lentement.

  ![Écran Project Apollo MFD > ECS : A = état de l'équipage, B = charge thermique des boucles (Actual, Test, Total)](img/ecs-mfd-charge-thermique.png)

- **Vérifier le circuit secondaire** : 377 sur NORMAL, indicateurs sur SEC, HEATER sur SEC, pompe sur AC1 puis AC2, EVAP, puis retour sur PRIM, HEATER OFF et 377 sur BYPASS.
- **Vérifier la pressurisation d'oxygène** : SURGE TANK et SM SUPPLY, chute à environ 850 PSIA en 30 s puis retour à environ 900 PSIA. Radiateurs : FLOW CONT MAN SEL sur PWR, HEATER sur PRIM 1.
- **Refroidir la cabine** (SERVITUDES p. 18) : 377 sur BYPASS, 382 SUIT HT EXCH PRIMARY GLYCOL sur FLOW, 382 EVAP WATER CONTROL SECONDARY sur AUTO, SUIT CIRCUIT HEAT EXCH en BYPASS 20 s puis OFF, ECS INDICATORS sur SEC, pompe secondaire sur AC2, pressions et accumulateur vérifiés, évaporateur sur EVAP. Désactiver en sens inverse. La molette CABIN TEMP règle : 9 pour 80 °F, 5 pour 75 °F, 0 pour 70 °F. Sur MAN, la température descend à 70 °F quelle que soit la molette. Plusieurs heures avant la séparation CM/SM, PRIMARY CABIN TEMP est mis en butée sur C et les deux CABIN FAN sont actifs, pour que le primaire refroidisse la cabine.

## Valeurs de contrôle

| Paramètre | Valeur attendue |
|---|---|
| O2 des réservoirs cryogéniques | 865 à 935 PSIA (environ 900) |
| Débit O2 (indicateur O2 FLOW) | 0,3 à 0,5 lb/h à l'activation de la boucle primaire ; 0,4 à 0,7 lb/h en configuration de pré-lancement |
| GLY EVAP PRESS à l'activation | 37 à 50 PSIA |
| GLY EVAP PRESS en régime | 39 à 51 PSIA (60 maximum) |
| Accumulateur (échelle de gauche) | 25 à 75 % |
| ECS RADIATOR TEMP, primaire | INLET entre 60 et 97 °F, OUTLET entre 35 et 60 °F |
| ECS RADIATOR TEMP, secondaire | INLET 97 °F maximum, OUTLET entre 40 et 70 °F |
| GLY EVAP TEMP OUTLET | 35 à 75 °F (primaire), 38 à 75 °F (secondaire) |
| GLY EVAP STEAM | 0,09 à 0,25 PSIA |
| Température cabine, combinaisons | CABIN environ 70 à 85 °F, SUIT environ 65 à 85 °F |
| Pression cabine et combinaisons | Environ 4 à 14 PSI (échelles différentes), SUIT légèrement supérieure à CABIN |
| SUIT COMP ΔP | Environ 0,5 à 0,9 PSI |
| SUIT CAB ΔP | 0 in H2O avant fermeture, environ −2 in H2O ensuite |
| Pression partielle de CO2 | Inférieure à 7,6 mmHg |
| Manomètre de repressurisation (602) | Environ 800 à 900 PSI |
| Glycol au retour | 45 °F nominal ; réchauffer sous 43 °F ; passage manuel au-dessus de 50,5 °F en sortie des radiateurs |

## Alarmes et pannes

| Voyant du C&WS | Cause | Seuil |
|---|---|---|
| CO2 PP HI | CO2 trop élevé, mesuré dans le circuit des scaphandres (la fiche d'urgence l'appelle « CO2 PRESS », nom trompeur) | Plus de 7,6 mmHg |
| GLYCOL TEMP LOW | Glycol primaire trop froid en sortie de radiateur | PRIM OUTLET sous −30 °F |
| CRYO PRESS | Pression d'un réservoir cryogénique hors plage | O2 : sous 800 ou au-dessus de 950 PSIA ; H2 : sous 220 ou au-dessus de 270 PSIA |
| O2 FLOW HI | Débit d'O2 de l'ECS trop élevé | 1 lb/h pendant plus de 16,5 s |
| SUIT COMPRESSOR | Différence de pression compresseur de scaphandres trop faible | Moins de 0,22 PSIA (non lisible sur le manomètre) |

- **CO2 PP HI** : armer les disjoncteurs du SUIT COMPRESSOR, mettre les commutateurs 1 ou 2 sur AC1 ou AC2. Activer les deux compresseurs fait redescendre le taux, de façon non linéaire.
- **Perte de AC BUS 1 pendant la rentrée** : ECS GLYCOL PUMPS sur AC2 et SUIT COMPRESSOR 1 (ou 2) sur AC2. **Perte de AC BUS 2** : les mêmes sur AC1.
- **Coupure des systèmes avant la rentrée** (URGENCES) : coupe les pompes de glycol (ECS GLYCOL PUMPS sur OFF), FLOW CONT et les deux réchauffeurs de radiateurs.
- **ISS** : ce voyant signale la défaillance d'un des éléments clés du sous-système inertiel (manuel *Displays and Controls*). Un glycol défaillant refroidit moins l'IMU, mais le voyant ne dit pas que la cause est thermique.

## Comprendre le circuit

Dans le vide, la chaleur du vaisseau ne s'évacue que par rayonnement. Deux boucles d'eau et de glycol, primaire et secondaire, prennent la chaleur des scaphandres, de la cabine et de l'électronique (dont l'IMU) et la rejettent par les radiateurs externes ou par les évaporateurs. Le primaire travaille toute la mission ; le secondaire sert de secours, selon le tutoriel et le Block II. Tout est géré par des thermostats, l'équipage intervient sur les vannes et les évaporateurs.

![Schéma général de l'ECS : oxygène, eau, circuit des combinaisons et boucles de glycol primaire et secondaire](img/ecs-schema-general.png)

La boucle primaire et ses vannes, avec les repères que l'on retrouve dans les checklists :

![Boucle de refroidissement primaire, avec les vannes et commutateurs repérés (les repères noirs sont ceux du schéma général)](img/ecs-boucle-primaire.png)

Une seule pompe du primaire fonctionne à la fois, l'autre est en secours. Le sélecteur ECS GLYCOL PUMPS (tableau 4) choisit sa source, AC1 ou AC2, à travers les disjoncteurs ΦA, ΦB et ΦC.

![Alimentation des pompes du circuit primaire par AC1 ou AC2](img/ecs-alimentation-pompes.png)

Côté oxygène : deux réservoirs d'O2 du SM alimentent l'ECS et l'EPS, pression maintenue vers 900 PSI par chauffage électrique. Le régulateur principal réduit à 100 PSI pour les sous-systèmes. Un réservoir plus petit du CM (SURGE TANK) assure l'oxygène après la séparation, pour la rentrée ; sa pression se lit sur l'indicateur CRYOGENIC TANKS PRESSURE O2 en mettant O2 PRESS IND sur SURGE TANK.

Côté scaphandres : l'air est recirculé par le compresseur (SUIT COMPRESSOR), filtré et refroidi, et l'eau est envoyée au réservoir des eaux usées. Les scaphandres sont pressurisés un peu au-dessus de la cabine, et le différentiel mesuré en permanence signale immédiatement une fuite.

## Remarques et points à confirmer

- **Secondaire** : le tutoriel et le Block II disent que le secondaire n'est utilisé qu'en cas de panne du primaire. Le checklist de retour active pourtant l'évaporateur secondaire à −02:15:00, et la procédure de refroidissement de la cabine l'utilise volontairement ; je ne sais pas si c'est une pratique réelle ou propre à NASSP.
- **Vanne 325** : les sources emploient « poussée » aussi bien pour NORMAL que pour « fermer » (PRÉ-LANCEMENT : « poussée pour fermer » juste avant les tests) et « tirée » pour BYPASS. Le manuel Block II lève l'ambiguïté : poignée enfoncée = circulation dans les radiateurs, tirée = BYPASS. « Poussée pour fermer » désigne donc très probablement la poignée enfoncée, c'est-à-dire NORMAL (déduction).
- **Vanne 600** : le checklist de pré-lancement l'emploie à la fois comme vanne d'équilibrage des pressions de l'écoutille et comme « EMERGENCY O2 VALVE ». Je n'ai pas pu lever cette contradiction.
- **Pompe secondaire** : les checklists la mettent sur AC1 (pré-lancement) et sur AC2 (retour, refroidissement de cabine). Je n'ai pas de règle générale.
- **Ventilateurs de cabine** : le checklist de refroidissement affirme que la température diminue avec CABIN FAN 1 et 2 sur OFF, et qu'elle augmente dans l'autre position. L'un des deux sens est probablement mal copié : à vérifier sur le PDF.
- **Valeurs d'accumulateur** : plusieurs plages différentes selon les passages (25 à 75 %, 25 à 50 %, 50 à 75 %, 39 à 55 % pour le secondaire, 25 % minimum à droite, 30 à 60 % pour WASTE). Elles dépendent de H2O QTY IND (POT ou WASTE) et de l'état du circuit ; je n'ai pas pu toutes les rattacher.
- **Charge thermique du MFD** : les chiffres −2400 et 3000 n'ont pas d'unité dans les textes.
- **Pression cabine en croisière** : 5 PSIA selon le tutoriel, « environ 4 à 14 PSI » selon la vérification (échelles différentes, signalé par le checklist).
- **Chaleur des BMAG** : le tutoriel cite 800 W de chaleur chacun ; je n'ai pas pu confirmer cette valeur.
- **NASSP** : le réglage manuel de la vanne 303 à la clé n'est pas implémenté, et les crans du levier 325 sont simplifiés (une seule encoche effective, le verrou limite à trois ou quatre positions).
- **Non couvert** : alimentation électrique détaillée de l'ECS (autre que les disjoncteurs cités), consommation en ampères, schémas complets des tuyauteries.
