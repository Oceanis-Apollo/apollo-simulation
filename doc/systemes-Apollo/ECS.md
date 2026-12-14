# ECS, Environmental Control System

Notes complètes sur le système de contrôle de l'environnement du CSM : ce qu'il fait, comment il est construit, où sont ses commandes, et comment on s'en sert à chaque phase de la mission. Les circuits eau/glycol n'en sont qu'une partie.

Sources : tutoriel CSM 2 (chapitre technologie, pages 55 à 63), checklists de SERVITUDES (pages 11 à 18), PRÉ-LANCEMENT, RETOUR DE MISSION, URGENCES et SYSTÈMES APOLLO. Le manuel AC Electronics et le guide E-2448 ne traitent pas l'ECS. Les repères numérotés (325, 326, 377…) sont ceux des panneaux de NASSP, tels que les donnent les checklists ; dans une ligne comme « 2 : [GLYCOL EVAP] sw », le premier nombre est le numéro de tableau.

## Rôle

L'ECS fournit un environnement optimisé aux trois astronautes pendant 14 jours au maximum (les missions lunaires pouvaient dépasser cette durée, le CSM n'ayant plus qu'un passager pendant les opérations du LM). Il contrôle l'atmosphère du vaisseau et des scaphandres, la pressurisation, la température et la gestion de l'eau. Il élimine le dioxyde de carbone, les odeurs et les particules, et ventile la cabine pendant le vol et après l'amerrissage. Il collecte et stocke l'eau potable issue des piles à combustible, alimente l'évaporateur de glycol, et peut rejeter l'excédent d'eau dans l'espace. Il refroidit aussi l'électronique de bord, dont l'IMU.

En croisière l'équipage retire les scaphandres, pour le confort. Ils sont impératifs au décollage, à la rentrée, pendant la poursuite CSM/LM et en cas de dépressurisation voulue ou non.

| Fonction | Ce que fait l'ECS |
|---|---|
| Oxygène et pression | Réservoirs d'O2 du SM et du CM, régulateur principal, régulation de la pression cabine et scaphandres, soupapes de décharge |
| Circuit des combinaisons | Air recirculé : filtre, compresseur, filtre à nuisances, échangeur, séparateur d'eau |
| Eau | Eau potable des piles à combustible, eaux usées, urines, vidange dans l'espace |
| Régulation thermique | Boucles eau/glycol primaire et secondaire, radiateurs, évaporateurs, ventilation cabine |
| Ventilation | Ventilateurs de cabine, ventilation des batteries du CM, ventilation après amerrissage |

## Oxygène et pressurisation

**Alimentation.** Deux réservoirs d'O2 du SM alimentent l'ECS et l'EPS, pression maintenue à 900 PSI par chauffage électrique. L'O2 passe dans le CM par le cordon ombilical (vanne 326 SM SUPPLY). Un réservoir plus petit du CM (SURGE TANK) assure l'oxygène après la séparation, pour la rentrée. Il est isolé par la vanne 326 SURGE TANK, avec une soupape de décharge qu'on peut isoler (375 OXYGEN SURGE TANK PRESSURE RELIEF). Sa pression se lit sur l'indicateur CRYOGENIC TANKS PRESSURE O2 en mettant O2 PRESS IND sur SURGE TANK.

**Régulation.** Le régulateur principal réduit la pression à 100 PSI pour les sous-systèmes (double régulateur, deux sections en parallèle, soupape qui limite la pression aval à 140 PSI). Le flux passe ensuite par un débitmètre, puis par la vanne 351 CABIN PRESS et le bloc de régulation des scaphandres. Le débit se lit sur l'indicateur O2 FLOW. Une commande DIRECT O2 (panneau 7) permet de doser le débit.

**Pression par phase.**

| Phase | Pression et débit |
|---|---|
| Pré-lancement | La commande REPRESS est fermée. Débit réglé à environ 0,2 lb/h pour purger les combinaisons, puis environ 0,6 lb/h juste avant l'entrée de l'équipage. La légère surpression garantit que les scaphandres ne sont pas pollués |
| Début du lancement | La cabine reste en liaison avec l'extérieur jusqu'à 6 PSI nominaux. Puis les évents CABIN PRESSURE RELIEF maintiennent cette valeur |
| Orbite d'attente | DIRECT O2 fermée pour économiser l'oxygène |
| Croisière | Régulation à 5 PSIA, débit de l'ordre de 0,4 lb/h |
| Dépressurisation | Scaphandres maintenus à 3,5 PSIA. Le régulateur de pression cabine est mis hors service. L'EMERGENCY CABIN PRESSURE donne un fort débit pour garder 3,5 PSIA au moins 5 minutes et compense une fuite d'au plus 1/2 pouce |
| Avant la rentrée | Le circuit des scaphandres est isolé de la cabine. Le bloc de régulation commande la pression des scaphandres |
| Descente | Cabine maintenue en pression jusqu'à ce que la pression extérieure dépasse celle de l'habitacle de 0,9 PSI, puis la soupape de cabine s'ouvre |

En cas de micrométéorite perforant la peau pendant une phase en manches de chemise, l'EMERGENCY CABIN PRESSURE maintient une pression de sécurité jusqu'à ce que les astronautes s'équipent.

Les scaphandres sont pressurisés un peu au-dessus de la cabine, et le différentiel est mesuré en permanence : toute fuite d'un scaphandre est détectée immédiatement.

## Circuit des combinaisons

L'air des scaphandres est recirculé : filtre d'entrée qui protège le compresseur, compresseur (SUIT COMPRESSOR) qui vainc les pertes de charge, filtre qui retient les nuisances de l'air vicié (expiration, transpiration), échangeur de chaleur qui régule la température, séparateur d'eau qui envoie l'eau vers le réservoir des eaux usées. Au pré-lancement, on peut l'alimenter directement avec l'air de la cabine (économie des réserves jusqu'à la fermeture de l'écoutille). L'ombilical des scaphandres comporte plusieurs circuits indépendants : air respirable et fluides de régulation thermique sont doublés, avec des liaisons électriques (interphone, VHF).

**Équipement partiel ou manches de chemise.** L'équipage contamine l'atmosphère de la cabine, et les contaminants ne peuvent pas être retirés des circuits des combinaisons. Il faut donc reconfigurer le conditionnement pour faire sortir du gaz vers la cabine par le bloc SUIT CIRCUIT RETURN VALVE. En mode partiellement équipé : débrancher les tuyaux de retour et les obturer avec les bouchons. En manches de chemise : déconnecter les tuyaux (en les obturant) et placer les leviers des tableaux 300, 301 et 302 sur CABIN FLOW. Le checklist de pré-lancement les met sur SUIT FULL FLOW (scaphandres portés).

## Eau potable et eaux usées

- Au décollage le CM n'emporte pas toute l'eau de la mission : seul le réservoir d'eau potable du CM est rempli, avec une autonomie réduite. L'eau potable est produite par les piles à combustible (H2 et O2 des réservoirs cryogéniques), stockée dans le SM, puis passe par l'ombilical pour remplir le réservoir du CM.
- Des raccords rapides à clapet permettent à l'équipage de soutirer de l'eau, soit refroidie soit chauffée par un réchauffeur électrique (un commutateur active le réchauffeur).
- L'indicateur ACCUM PRIM/SEC H2O affiche, selon H2O QTY IND, la quantité d'eau potable (POT) ou le niveau du réservoir d'eaux usées (WASTE).
- Eaux usées et urines : les deux vidanges ne fonctionnent que si le CSM et le S-IVB sont séparés. Il faut armer le disjoncteur du réchauffeur (WASTE H2O DUMP HTR ou URINE DUMP HTR), mettre en chauffe, puis ouvrir la vanne (352 pour l'eau usée, 251 OVBD DRAIN pour les urines). La vidange d'un réservoir saturé prend environ 35 minutes, et il faut toujours laisser environ un quart du réservoir pour l'évaporateur de régulation thermique.
- Le séparateur d'eau du circuit des combinaisons envoie l'eau récupérée vers le réservoir d'eaux usées, qui se vide périodiquement dans l'espace, automatiquement ou par l'équipage.

## Régulation thermique : les boucles eau/glycol

### Principe

Dans le vide, la seule source de chaleur du vaisseau est le rayonnement solaire, trop faible, et les piles à combustible, mais certains équipements doivent être refroidis. Deux circuits eau/glycol, primaire et secondaire, contrôlent la température des scaphandres, de la cabine et de certains équipements, dont l'IMU et les BMAG (le tutoriel cite 800 W de chaleur chacun pour les BMAG, valeur que je ne peux pas confirmer). Chaque membre d'équipage diffuse environ 10 W. Le circuit primaire fonctionne pendant toute la mission, le secondaire n'est mis en service qu'en cas de défaillance du primaire, selon le tutoriel. Les deux circuits sont pressurisés par des dispositifs à variation de volume.

Quand un circuit dépasse un seuil de température, son fluide part vers les radiateurs externes (conduction et rayonnement infrarouge). Des vannes permettent de shunter les radiateurs si la température devient trop faible. Un lien manuel permet d'établir une liaison thermique entre primaire et secondaire. Deux évaporateurs refroidissent le mélange et évacuent la vapeur dans l'espace. Tout est géré automatiquement par des thermostats, mais l'équipage peut intervenir sur de nombreuses vannes.

Le primaire a deux pompes, alimentées par AC1 ou AC2 (disjoncteurs ΦA, ΦB, ΦC du tableau 4). Le secondaire a sa propre pompe. L'accumulateur du primaire maintient une pression positive à l'entrée de pompe et compense les variations de volume. Le réservoir de glycol, normalement contourné, n'est utilisé que pendant le lancement.

Le flux refroidi se sépare en deux : une partie va vers l'IMU, l'autre vers l'échangeur des scaphandres (vanne 382 SUIT HT EXCH PRIMARY GLYCOL) puis vers le bloc PRIMARY CABIN TEMP (303), commandé selon la température cabine.

### Les vannes et commutateurs à connaître

| Commande | Rôle |
|---|---|
| 325 PRIM GLYCOL TO RADIATORS | Tirée = BYPASS, poussée = NORMAL. En BYPASS le fluide ne circule que dans le CM : au lancement les radiateurs sont inutilisables à cause de l'échauffement aérodynamique. On les isole dans les quatre minutes qui précèdent le décollage. Le manuel Block II donne environ 75 secondes avant le lancement (la feuille d'Apollo 8 : T−00:02:00) et confirme la poignée poussée = radiateurs en service. Dans l'espace on repousse la poignée dès que le radiateur est assez refroidi : c'est la position normale en croisière. Elle n'est tirée que ponctuellement si le circuit l'exige |
| 377 GLYCOL TO RADIATORS SEC | NORMAL ou BYPASS pour les radiateurs du circuit secondaire |
| 326 GLYCOL RESERVOIR (INLET, OUTLET, BYPASS) | Trois vannes : entrée, sortie et contournement du réservoir. BYPASS ouvert en fonctionnement normal |
| 378 PRIM GLYCOL ACCUM | CLOSE isole l'accumulateur en cas de défaillance ; le réservoir le remplace |
| 379 PRIM ACCUM FILL | Remplissage de l'accumulateur primaire |
| 382 SUIT HT EXCH PRIMARY GLYCOL / SECONDARY GLYCOL | Alimente l'échangeur de chaleur des scaphandres : FLOW ou BYPASS. Le sous-tableau 382 est protégé par un clapet à ouvrir |
| 382 PRIMARY GLYCOL EVAP INLET TEMP | Vanne MIN à MAX qui dérive une partie du fluide pour le réchauffer si la température de retour tombe sous 43 °F (nominal 45 °F). Motorisée : elle change seule d'orientation, y compris en accélération temporelle. Le secondaire n'en a pas : il a un réchauffage électrique |
| 382 EVAP WATER CONTROL (PRIMARY, SECONDARY) | AUTO pour l'alimentation en eau des évaporateurs |
| 382 WATER ACCUMULATOR | Vannes RMTE |
| 303 PRIMARY CABIN TEMP (et SECONDARY CABIN TEMP) | Bloc de température cabine. Vers H, il envoie du glycol chaud à l'échangeur de cabine, vers C du glycol froid. Le réglage manuel à la clé hexagonale n'est pas implémenté dans NASSP |
| 2 : GLYCOL EVAP TEMP IN | AUTO ou MAN. En AUTO, régule la température du liquide entrant dans l'évaporateur par mélange chaud et froid |
| 2 : GLYCOL EVAP STEAM PRESS | AUTO ou MAN (puis INCR/DECR). En AUTO, la pression de vapeur est régulée automatiquement. En MAN, INCR augmente la pression de vapeur de l'évaporateur principal, DECR la diminue. Un transfert complet de la valve prend environ 58 secondes |
| 2 : GLYCOL EVAP H2O FLOW | AUTO = alimentation automatique de l'évaporateur primaire. Centré = coupé. ON = évaporation maximale |
| 2 : ECS RADIATORS FLOW CONT | MAN SEL, AUTO 1, AUTO 2, PWR |
| 2 : ECS RADIATORS HEATER | PRIM 1, PRIM 2, SEC, OFF |
| 4 : ECS GLYCOL PUMPS sel 1 et sel 2 | AC1 ou AC2 |
| 2 : SEC COOLANT LOOP PUMP et EVAP | Pompe en courant alternatif du circuit secondaire (AC1 ou AC2 selon les checklists) et évaporateur du secondaire (EVAP, RESET) |
| 2 : ECS INDICATORS | PRIM ou SEC : choix du circuit affiché sur les indicateurs |
| 2 : CABIN FAN 1 et 2 | Ventilateurs de cabine |
| 2 : CABIN TEMP AUTO / MAN et molette | Régulation de la température de cabine |

### Régulation de la température cabine

Dans la procédure de refroidissement de la cabine (SERVITUDES p. 18), la molette règle : 9 pour 80 °F, 5 pour 75 °F, 0 pour 70 °F. Avec le commutateur CABIN TEMP sur MAN, la température descend à 70 °F quelle que soit la molette. Plusieurs heures avant la séparation CM/SM, PRIMARY CABIN TEMP est mis en butée sur C et les deux CABIN FAN sont actifs, pour que le primaire assure le refroidissement de la cabine. L'auteur du checklist note qu'il constate une température cabine indépendante de plusieurs configurations (300, 301, 302, 303, leviers du 325, vannes 326, 377, 378, 379).

## Où sont les commandes

| Repère | Contenu ECS |
|---|---|
| Tableau 2 | Indicateurs ECS (RADIATOR TEMP, GLY EVAP, ACCUM H2O QUANTITY, SUIT CAB ∆P, PART PRESS CO2, O2 FLOW, TEMP, PRESS), commutateurs GLYCOL EVAP, ECS RADIATORS, SUIT CIRCUIT, SEC COOLANT LOOP, CABIN FAN, CABIN TEMP |
| Tableau 4 | ECS GLYCOL PUMPS, SUIT COMPRESSOR (cb AC1/AC2 puis commutateurs 1 et 2) |
| Tableau 5 | Disjoncteurs : 12 de l'ENVIRONMENTAL CONTROL SYSTEM, 5 du SECONDARY COOLANT LOOP, 6 des CABIN FAN, 6 des ECS RADIATORS, 6 des pompes AC1/AC2 |
| Tableau 7 | DIRECT O2 |
| Tableau 101 | WASTE H2O DUMP, URINE DUMP |
| Tableaux 300, 301, 302 | Leviers de distribution des scaphandres (SUIT FULL FLOW, CABIN FLOW) |
| 303 | PRIMARY / SECONDARY CABIN TEMP |
| 325 | CABIN PRESSURE RELIEF (deux leviers, haut et bas), PRIM GLYCOL TO RADIATORS |
| 326 | OXYGEN (SURGE TANK, SM SUPPLY, REPRESS PKG), GLYCOL RESERVOIR |
| 351, 352, 375, 377 à 382 | Vannes de l'ECS : CABIN REPRESS, EMERGENCY CABIN PRESSURE, PRESSURE RELIEF, PLVC, glycol secondaire, accumulateur, régulateur de demande |
| 600, 601, 602 | Vanne d'équilibrage de pression de l'écoutille, REPRESS O2 VALVE, manomètre de repressurisation |

## Utilisation pendant la mission

### Avant le lancement

1. **Activation de l'ECS et des circuits de glycol** (vers T−3:20, SERVITUDES p. 11) : armer les disjoncteurs (voir tableau 5), puis les pompes sur AC1 une à une, en vérifiant la pression GLY EVAP et le niveau d'accumulateur. Au même moment le circuit est mis dans la configuration de lancement (vannes 325, 326, 377, 378, 379, 351, 375, FLOW CONT, évaporateurs).
2. **Surveillance du CO2** : une note du checklist invite à surveiller régulièrement PART PRESS CO2 à partir de T−3:00 (avant la mise en service du C/W).
3. **Mise en rotation des gyroscopes** : la ligne « ECS GLYCOL PUMPS sur 1-AC1 » apparaît dans le même bloc que BMAG PWR, G/N PWR sur AC1 et la mise en service de l'IMU : le refroidissement de la centrale est prévu avant son alignement.
4. **Entrée de l'équipage (T−2:40)** : Project Apollo MFD > CRW fixe le nombre d'équipiers à 3. NASSP fait consommer l'air du vaisseau à l'équipage même écoutille ouverte, il ne faut donc pas tarder à pressuriser les scaphandres.
5. **Pressurisation des scaphandres** : disjoncteurs du SUIT COMPRESSOR armés, compresseur 1 sur AC1 (ventilation audible), SUIT COMPR ∆P environ 0,5 à 0,9 PSI.
6. **Fermeture de l'écoutille et pressurisation de la cabine** : vérifier que le levier de la vanne d'équilibrage des pressions (600) est en position P et ne pas le déplacer (on perdrait l'affichage SUIT/CABIN de TEMP, PRESS et PART PRESS CO2), REPRESS O2 VALVE (601) et EMERGENCY O2 VALVE (600) fermées, manomètre de repressurisation (602) environ 900 PSI. Si la valeur est trop basse : procédure de fermeture de l'écoutille / pressurisation (page 44 du manuel).
7. **Quatre minutes avant le décollage** : radiateurs en BYPASS (vanne 325 tirée).

### En vol

- **Montée** : cabine à 6 PSI puis maintenue par les évents. Le réservoir de glycol est dans la boucle pendant le lancement.
- **Orbite d'attente** : DIRECT O2 fermée, vanne 325 repoussée pour utiliser les radiateurs une fois refroidis.
- **Croisière** : 5 PSIA, glycol primaire en NORMAL, vérification périodique du CO2. À chaque période de repos : vérifier le CO2, fermer la vidange des déchets et l'évent, EMERGENCY CABIN PRESSURE sur BOTH, vannes d'oxygène dans leur position, ouvrir DIRECT O2 au maximum jusqu'à environ 5 PSIA aux deux indicateurs (SUIT et CABIN), puis la remettre à mi-course.
- **Eau** : gestion du réservoir de potable et de l'accumulateur. Vidange des eaux usées et des urines quand le CSM est séparé du S-IVB.

### Avant la séparation et la rentrée (checklist de retour)

1. **À −04:15:00 (heure du checklist de retour) : remplir le réservoir d'O2 du CM.** REPRESS PKG sur FILL pendant 10 s puis ON, vérifier SURGE TANK au-dessus de 865 PSIA, REPRESS PKG sur OFF.
2. **De −04:15:00 à −03:45:00** : vérification de l'environnement équipage, EVAP WATER CONTROL sur AUTO (secondaire puis primaire), SUIT HT EXCH sur FLOW.
3. **À −02:15:00 : activation de l'évaporateur secondaire** : ECS INDICATORS sur SEC, pompe secondaire sur AC2, SEC COOLANT LOOP sur EVAP, vérification des pressions et de la température de sortie. Un peu plus tard, SUIT CIRCUIT HEAT EXCH est mis en BYPASS 20 s, puis ON 20 s, puis OFF, et ECS INDICATORS revient sur PRIM.
4. **Avant la séparation** : le circuit du CM est isolé du SM (voir les vannes 325 et 377 dans le tutoriel). Le tutoriel place la séparation à 110 000 ft.
5. **À 50 000 ft** : leviers haut et bas de CABIN PRESSURE RELIEF sur BOOST ENTRY.
6. **À 20 000 ft** : si la pression cabine n'est pas remontée vers 16 PSIA, leviers du haut sur BOOST ENTRY et du bas sur DUMP.
7. **À 3 000 ft** : leviers du bas sur DUMP. **À 800 ft** : leviers du bas sur CLOSE.

### Après l'amerrissage

La cabine est ventilée par l'air ambiant en ouvrant la valve POST LDG VENT (déverrouillée) et par les ventilateurs : en position haute 150 ft³/min, en position centrale 100 ft³/min, le bruit étant nettement audible sur VENT HIGH. Le commutateur POST LANDING VENT se place sur HIGH ou LOW, puis sur OFF.

## Valeurs de contrôle (checklists)

| Paramètre | Valeur attendue |
|---|---|
| O2 des réservoirs cryogéniques | 865 à 935 PSIA (environ 900 PSIA) |
| Débit O2 (indicateur O2 FLOW) | 0,3 à 0,5 lb/h à l'activation de la boucle primaire ; 0,4 à 0,7 lb/h lors d'une configuration de pré-lancement |
| Pression GLY EVAP PRESS à l'activation | 37 à 50 PSIA |
| Accumulateur (échelle de gauche) | 25 à 75 % |
| ECS RADIATOR TEMP, primaire, vérification | INLET entre 60 °F et 97 °F, OUTLET entre 35 °F et 60 °F |
| GLY EVAP TEMP OUTLET | 35 à 75 °F (primaire), 38 à 75 °F (secondaire) |
| GLY EVAP STEAM | 0,09 à 0,25 PSIA |
| GLY EVAP PRESS (circuit en régime) | 39 à 51 PSIA (60 PSIA maximum) |
| Secondaire, vérification | INLET maximum 97 °F, OUTLET entre 40 et 70 °F |
| Température cabine, combinaisons | CABIN environ 70 à 85 °F, SUIT environ 65 à 85 °F |
| Pression cabine et combinaisons | Environ 4 à 14 PSI (échelles différentes), pression SUIT légèrement supérieure à CABIN |
| SUIT COMP ∆P | Environ 0,5 à 0,9 PSI |
| SUIT CAB ∆P | 0 in H2O avant fermeture, environ −2 in H2O ensuite |
| Pression partielle de CO2 | Inférieure à 7,6 mmHg |
| Manomètre de repressurisation (602) | Environ 800 à 900 PSI |
| Retour du fluide de glycol | 45 °F nominal ; réchauffer sous 43 °F ; manuel au-dessus de 50,5 °F en sortie des radiateurs |

## Procédures de SERVITUDES (résumé)

- **Activation de la boucle primaire** (p. 12) : ECS INDICATORS sur PRIM, pompes 2 puis 1 sur AC1 en vérifiant pression et accumulateur, radiateurs : FLOW CONT en MAN SEL sur PWR, puis AUTO sur 2, AUTO sur 1, 2 sur AUTO, PWR sur OFF, enfin débit d'oxygène réglé par DIRECT O2.
- **Évaporateur primaire** : activation avec STEAM PRESS et H2O FLOW sur AUTO ; désactivation avec STEAM PRESS sur MAN, H2O FLOW sur OFF puis INCR pendant une minute. Réapprovisionnement : STEAM PRESS sur MAN, INCR pendant une minute puis OFF, attendre 15 minutes, H2O FLOW sur ON deux minutes puis AUTO.
- **Vérification de l'évaporateur primaire** : avec Project Apollo MFD > ECS > PRM, on émule la charge thermique (−2400 pour le minimum, 3000 pour le maximum, 0 pour revenir). Charge minimale : après 30 min INLET sous 60 °F et PRIM OUTLET vers −10 °F ; si PRIM OUTLET sort des limites le témoin GLYCOL TEMP LOW s'allume et l'alarme se déclenche, et le témoin s'éteint en environ deux minutes après le retour de HEATER sur PRIM 1. Charge maximale : les températures montent hors échelle puis redeviennent normales lentement.
- **Vérification du circuit secondaire** (p. 13) : 377 sur NORMAL, indicateurs sur SEC, HEATER sur SEC, pompe sur AC1 puis AC2, EVAP, puis retour sur PRIM, HEATER OFF et 377 sur BYPASS.
- **Vérification des systèmes ECS** (p. 14 et 15) : environnement équipage, pressurisation de l'oxygène (SURGE TANK et SM SUPPLY, chute à environ 850 PSIA en 30 s puis retour à environ 900 PSIA), circuit primaire, radiateurs (FLOW CONT MAN SEL sur PWR, HEATER sur PRIM 1).
- **Procédure de refroidissement de la cabine** (p. 18) : 377 sur BYPASS, 382 SUIT HT EXCH PRIMARY GLYCOL sur FLOW, 382 EVAP WATER CONTROL SECONDARY sur AUTO, SUIT CIRCUIT HEAT EXCH en BYPASS 20 s puis OFF, ECS INDICATORS sur SEC, pompe secondaire sur AC2, pressions et accumulateur vérifiés, évaporateur sur EVAP. Désactivation en sens inverse.
- **Gestion de l'eau** (p. 16) : accumulateur au-dessus de 85 % → vanne 352 PRESSURE RELIEF sur OFF. Sur WASTE, si moins de 30 % → 379 PRIM ACCUM FILL sur ON, à 45–55 % sur OFF.

## Alarmes et pannes

| Témoin du C/W | Cause | Seuil |
|---|---|---|
| CO2 PRESS | Taux de CO2 élevé (nom trompeur) | Plus de 7,6 mmHg |
| GLYCOL TEMP LOW | Glycol trop froid en sortie de radiateur | PRIM OUTLET inférieur à −30 °F |
| CRYO PRESS | Pression des réservoirs cryogéniques | O2 : moins de 800 ou plus de 950 PSIA |
| O2 FLOW HI | Débit d'O2 de l'ECS | 1 lb/h pendant plus de 16,5 s |
| SUIT COMPRESSOR | Différence de pression combinaison/extérieur | Moins de 0,22 PSIA (non lisible sur le manomètre) |

- **CO2 PRESS** : armer les disjoncteurs du SUIT COMPRESSOR, mettre les commutateurs 1 ou 2 sur AC1 ou AC2. Activer les deux compresseurs fait redescendre le taux, de façon non linéaire.
- **Perte de AC BUS 1 pendant la rentrée** : ECS GLYCOL PUMPS sur AC2 et SUIT COMPRESSOR 1 (ou 2) sur AC2. **Perte de AC BUS 2** : les mêmes sur AC1.
- **ISS** : ce voyant signale un problème thermique ou un blocage de cardans de l'IMU. Un glycol défaillant concerne donc aussi la centrale.
- Une procédure d'urgence de coupure des systèmes avant la rentrée (URGENCES) coupe les pompes de glycol (ECS GLYCOL PUMPS sur OFF), FLOW CONT et les deux réchauffeurs de radiateurs.

## Liens avec le CMC et l'IMU

- Le CMC ne commande rien dans l'ECS : aucune commande ECS n'apparaît dans les fiches de programmes, de verbes ou de noms.
- Le glycol primaire refroidit l'IMU et les BMAG. Les notes IMU donnent les limites de température (perte de calibrage sous 120 °F ou au-dessus de 140 °F) et exigent une heure de fonctionnement avant des données inertielles valables : le contrôle thermique compte donc pour la navigation.
- La séquence de pré-lancement met les pompes de glycol sur AC1 dans le bloc qui met en route les gyroscopes.

*Remarques :*
- **Secondaire** : le tutoriel dit que le circuit secondaire n'est utilisé qu'en cas de panne du primaire. Le manuel Block II confirme : le primaire assure le contrôle thermique sauf dégradation de ses performances. Le checklist de retour active pourtant l'évaporateur secondaire à −02:15:00, et la procédure de refroidissement de la cabine l'utilise volontairement ; je ne sais pas si c'est une pratique réelle ou propre à NASSP.
- **Vanne 325** : les sources emploient « poussée » aussi bien pour NORMAL que pour « fermer » (PRÉ-LANCEMENT : « poussée pour fermer » juste avant le début des tests) et « tirée » pour BYPASS. Le manuel Block II lève l'ambiguïté : poignée enfoncée (poussée) = circulation dans les radiateurs, tirée = BYPASS. « Poussée pour fermer » du PRÉ-LANCEMENT désigne donc très probablement la poignée enfoncée, c'est-à-dire la position NORMAL (déduction).
- **Pompe secondaire** : les checklists la mettent sur AC1 (pré-lancement) et sur AC2 (retour, procédure de refroidissement de cabine). Je n'ai pas de règle générale.
- **Ventilateurs de cabine** : le checklist de refroidissement affirme que la température diminue avec CABIN FAN 1 et 2 sur OFF, et qu'elle augmente dans l'autre position. L'un des deux sens est probablement mal copié : à vérifier sur le PDF.
- **Valeurs d'accumulateur** : plusieurs plages différentes selon les passages (25 à 75 %, 25 à 50 %, 50 à 75 %, 39 à 55 % pour le secondaire, 25 % minimum à droite, 30 à 60 % pour WASTE). Elles dépendent de H2O QTY IND (POT ou WASTE) et de l'état du circuit. Je n'ai pas pu toutes les rattacher.
- **Charge thermique du MFD** : les chiffres −2400 et 3000 n'ont pas d'unité dans les textes.
- **Pression cabine en croisière** : 5 PSIA selon le tutoriel, « environ 4 à 14 PSI » selon la vérification (échelles différentes, signalé par le checklist).
- **NASSP** : le tutoriel signale que le réglage manuel de la vanne 303 à la clé n'est pas implémenté, et que les crans du levier 325 sont simplifiés (seule une encoche est effective, le verrou limite à trois ou quatre positions).
- **Non couvert** : alimentation électrique détaillée de l'ECS (autre que les disjoncteurs cités), consommation en ampères, schémas complets des tuyauteries. Les sources n'en donnent pas.
