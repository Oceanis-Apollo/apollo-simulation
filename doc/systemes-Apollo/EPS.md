# EPS, Electrical Power Subsystem

L'EPS fournit toute l'électricité du vaisseau. Au sol et en vol, **trois piles à combustible** produisent le courant continu à partir d'hydrogène et d'oxygène cryogéniques. **Trois batteries** servent à la rentrée, aux pointes de consommation et au secours. **Trois onduleurs** fabriquent le courant alternatif. En vol on le configure une fois, puis on surveille quelques indicateurs : tension des bus, courant des piles, pression des réservoirs cryogéniques.

Sources : manuel Block II, manuel *Displays and Controls* (panneaux 3, 5, 225 à 275), tutoriel CSM 1, checklists de SERVITUDES, PRÉ-LANCEMENT, RETOUR DE MISSION et URGENCES, checklist A08-002. Les valeurs sont celles du Block II ; les écarts entre sources sont dans les remarques.

## Qu'est-ce que l'EPS

Le manuel Block II divise l'EPS en quatre fonctions :

| Fonction | Équipements | Sigles |
|---|---|---|
| Stockage d'énergie | Réservoirs cryogéniques (SM), batteries de rentrée et d'après-amerrissage, batteries pyrotechniques | CRYO, BAT A, BAT B, BAT C, PYRO BAT A, PYRO BAT B |
| Production | 3 piles à combustible | FC 1, FC 2, FC 3 |
| Conversion | 3 onduleurs, chargeur de batteries | INVERTER 1, 2, 3, BAT CHGR |
| Distribution | Bus continus et alternatifs, circuits de mesure, commandes et indicateurs | MAIN BUS A et B (MNA, MNB), BAT BUS A et B, AC BUS 1 et 2, DC INDICATORS, AC INDICATOR |

À retenir côté pilotage :

- **Bus principaux MNA et MNB** : ils alimentent presque tout. Les piles y sont connectées par six interrupteurs du tableau 3.
- **Bus batteries A et B** : alimentés par les batteries A et B. Ils servent surtout à la rentrée, et au secours si un bus principal est perdu.
- **Batterie C** : isolée tant qu'on ne la demande pas (voir plus bas).
- **Batteries pyrotechniques A et B** : réservées aux charges pyrotechniques (séparations, parachutes). Elles ne sont pas rechargées en vol.
- **AC BUS 1 et 2** : courant alternatif 115 V, 400 Hz, triphasé, produit par les onduleurs à partir des bus principaux.

## Où commande-t-on

| Repère | Contenu EPS |
|---|---|
| Tableau 2 | Indicateurs PRESSURE et QUANTITY des réservoirs cryogéniques, commutateurs des réchauffeurs et ventilateurs H2 et O2 |
| Tableau 3 (3B) | Piles à combustible (indicateurs, radiateurs, réchauffeurs, purge, vannes de réactifs, connexion aux bus), voltmètre et ampèremètre, DC INDICATORS, BATTERY CHARGE, onduleurs, AC BUS, AC VOLTS, AC INDICATOR, second MASTER ALARM |
| Tableau 3 (3C) | Deux commutateurs EPS : FC REACS VALVES et H2 PURGE LINE HTR |
| Tableau 5 | Disjoncteurs EPS, FUEL CELL PUMPS, MAIN BUS TIE, BAT CHGR, NONESS BUS |
| 226 | Disjoncteurs des piles à combustible 1, 2, 3 (cinq chacune, dont REACS) |
| 229 | Disjoncteurs EPS BAT BUS A et B, EPS MNA/MNB, pompes ioniques O2 |
| 250 | Disjoncteurs des batteries (BAT A/B/C PWR ENTRY/POST LANDING, BAT C TO BAT BUS A/B, BAT C BAT CHGR/EDS 2), circuits pyrotechniques |
| 252 | Vanne BATTERY VENT |
| 275 | Disjoncteurs MAIN A et B, BAT BUS, BAT C, INVERTER POWER |
| 101 (LEB) | Instrument SYSTEMS TEST, position 4A : pression du collecteur des batteries |

### Tableau 3 : piles, bus, batteries, onduleurs

![Panneau 3B : piles à combustible, MASTER ALARM, voltmètre et ampèremètre, DC INDICATORS, BATTERY CHARGE (photo du manuel Displays and Controls)](img/eps-panneau3b-photo.png)

Le dessin ci-dessous est du panneau 3 de la version Apollo 17 (série J) : la disposition diffère un peu de celle d'Apollo 8, mais on y lit bien les inscriptions de la partie droite. Les commutateurs de la partie gauche sont décrits dans la photo ci-dessus.

![Panneau 3, partie droite, version Apollo 17 : DC AMPS, DC VOLTS, DC INDICATORS, BATTERY CHARGE, AC INVERTER, AC BUS 1 et 2, AC VOLTS, AC INDICATOR](img/eps-panneau3-dessin.png)

| Commande | Positions | Rôle |
|---|---|---|
| FUEL CELL REACTANTS (3 commutateurs) | ON / OFF, avec indicateur | Ouvre ou ferme les vannes d'hydrogène et d'oxygène de chaque pile |
| FUEL CELL MAIN BUS A (3) et MAIN BUS B (3) | ON / OFF | Connecte chaque pile au bus A, au bus B ou aux deux. Indicateur gris = connectée, rayé = déconnectée |
| FUEL CELL MAIN BUS RESET | RESET | Réarme les circuits de sous-tension d'un bus |
| FUEL CELL HEATERS (3) | ON / OFF | Réchauffeurs de chaque pile |
| FUEL CELL RADIATORS (3) | NORMAL / EMER BYPASS | Radiateur complet, ou 3/8 de la surface contournée. Rappel au centre. Voir plus bas |
| FUEL CELL PURGE (3) | H2 / O2 / centre | Purge des impuretés d'une pile (1 min 20 s) |
| FUEL CELL INDICATOR | 1, 2, 3 | Choisit la pile lue sur les indicateurs de débit, de températures et de pH |
| DC INDICATORS | FUEL CELL 1, 2, 3, MAIN BUS A, B, BAT BUS A, B, BAT CHARGER, BAT C, PYRO BAT A, B | Choisit ce que lisent le voltmètre DC VOLTS et l'ampèremètre DC AMPS |
| BATTERY CHARGE | OFF / A / B / C | Choisit la batterie à recharger |
| AC INVERTER 1, 2, 3 | MNA / MNB / OFF | Alimente l'onduleur par un bus principal. L'onduleur 1 est sur MNA, le 2 sur MNB, le 3 sur l'un ou l'autre |
| AC BUS 1 et AC BUS 2 | 1, 2, 3 / OFF / RESET | Applique un onduleur à ce bus. RESET réarme la protection de tension |
| AC INDICATOR | AC BUS 1 ΦA, ΦB, ΦC ; AC BUS 2 ΦA, ΦB, ΦC | Phase lue sur AC VOLTS |

Le voltmètre **DC VOLTS** et l'ampèremètre **DC AMPS** sont les deux cadrans ronds au-dessus du sélecteur DC INDICATORS. Les indicateurs des piles (débit H2 et O2, MODULE SKIN, COND EXH) sont en haut à gauche du tableau 3.

### Tableau 5 : disjoncteurs et commutateurs

![Panneau 5, partie haute : FUEL CELL PUMPS, MAIN BUS TIE, BAT CHGR, NONESS BUS et rangées de disjoncteurs (dessin de la série J)](img/eps-panneau5-dessin.png)

| Commande | Positions | Rôle |
|---|---|---|
| FUEL CELL PUMPS (3) | AC1 / OFF / AC2 | Pompe de circulation du glycol de chaque pile, alimentée par un bus alternatif. Habituellement la pile 1 sur AC1, les piles 2 et 3 sur AC2 |
| MAIN BUS TIE BAT A/C et BAT B/C | AUTO / OFF | En AUTO, les batteries sont reliées aux bus principaux et prennent le relais si la tension baisse. On met OFF sur la batterie que l'on recharge |
| BAT CHGR | AC1 / OFF / AC2 | Source alternative du chargeur |
| NONESS BUS | MNA / OFF / MNB | Bus non essentiel : on le coupe pour économiser l'énergie |

### Baies : disjoncteurs des batteries, des piles et des onduleurs

![Panneau 250 (baie inférieure) : disjoncteurs des batteries et du circuit pyrotechnique](img/eps-panneau250.png)

![Panneau 252 : vanne BATTERY VENT](img/eps-battery-vent.png)

![Panneau 275 : MAIN A et B, FLIGHT/POST LANDING et INVERTER POWER](img/eps-panneau275.png)

![Panneau 226 : disjoncteurs des piles à combustible 1, 2, 3 et des réchauffeurs cryogéniques](img/eps-panneau226.png)

![Panneau 229 : EPS MNA/MNB, EPS BAT BUS A et B, pompes ioniques O2](img/eps-panneau229.png)

Ces dessins viennent de la planche Apollo 17 : les repères sont ceux de la version J.

## Utilisation

### Mise en service des onduleurs

1. 275 : disjoncteurs INVERTER POWER 1, 2, 3 armés. 5 : disjoncteurs INVERTER CONTROL armés.
2. 3 : AC IND sur la phase voulue, puis commutateur AC INVERTER 1 sur MNA.
3. 3 : AC BUS 1 sur 1. Lire **113 à 117 V** sur chaque phase.
4. Même chose pour AC BUS 2 avec l'onduleur 2 sur MNB.

Avant le lancement, AC BUS 1 est sur l'onduleur 1 (MNA) et AC BUS 2 sur l'onduleur 2 (MNB). L'onduleur 3 est la réserve.

**Changer d'onduleur** : connecter le nouveau, déconnecter l'ancien, acquitter l'alarme, puis RESET du commutateur AC BUS. Le verrouillage empêche d'appliquer deux onduleurs sur le même bus. Un seul onduleur peut alimenter toute la charge alternative.

### Mise en service des piles à combustible

1. DC INDICATORS sur FUEL CELL et FUEL CELL INDICATOR sur la pile 1.
2. REACTANTS ON sur la pile : environ **28 V** et **3 A** à vide.
3. MAIN BUS A et B selon le schéma voulu. En fonctionnement normal, la pile 1 alimente le bus A, la pile 2 les bus A et B, la pile 3 le bus B.
4. FUEL CELL PUMPS : pile 1 sur AC1, piles 2 et 3 sur AC2. SKIN et COND EXH reviennent dans le vert.
5. Au sol, les trois commutateurs FC RADIATORS sont mis de NORMAL à EMER BYPASS (SERVITUDES), puis reviennent au centre.
6. FC HEATERS en haut.
7. FC REACS VALVES sur **LATCH** avant le lancement (maintient la tension pendant la poussée, car les commutateurs REACTANTS ne peuvent alors plus fermer les vannes). On le remet sur **NORMAL** après l'insertion en orbite. Les trois disjoncteurs FC REACS (226) sont ouverts pendant la préparation.

Deux piles suffisent pour la mission, une pour le retour avec des charges réduites.

### Vérifier l'EPS (SERVITUDES)

| Mesure | Attendu |
|---|---|
| MAIN BUS A et B | 26,5 à 31 V |
| BAT BUS A et B | environ 34 V d'après le manuel Block II ; la checklist retient 35 à 37,5 V, SERVITUDES 31,5 à 38 V ; moins de 3 A |
| BAT C | 31,5 à 38 V, courant nul |
| PYRO BAT A et B | 36,5 à 37,5 V, courant nul |
| AC BUS 1 et 2 | 113 à 117 V sur chaque phase |
| Pile : débit H2 / O2 | 0,01 à 0,05 lb/h / 0,1 à 0,4 lb/h en charge légère (limites 0,01 à 0,15 et 0,1 à 1,2 dans SERVITUDES) |
| Pile : MODULE SKIN | 390 à 450 °F |
| Pile : COND EXH | 150 à 175 °F |
| DC AMPS par pile | 5 à 20 A d'après la checklist A08-002 |

### Batteries

- **Normalement seules A et B** sont reliées aux bus principaux (MAIN BUS TIE sur AUTO). Elles prennent le relais si la tension du bus baisse.
- **Batterie C** : isolée avant le lancement (disjoncteurs MAIN A-BAT C et MAIN B-BAT C ouverts à 275). On les ferme avant la séparation CSM/CM, ou pendant la recharge de A et B. Les disjoncteurs BAT C TO BAT BUS A et B (250) sont normalement ouverts : secours.
- **Tension normale** : 37,2 V en circuit ouvert. Environ 29 V à 35 A, **27 V minimum**.
- **Pyro** : ne pas laisser le sélecteur DC INDICATORS sur PYRO BAT ou BAT C plus longtemps que nécessaire, la mesure les décharge.

**Recharge en croisière** (checklist de SERVITUDES) :

1. Fermer les disjoncteurs BAT CHGR (tableau 5). BAT CHGR sur AC1 ou AC2.
2. MAIN BUS TIE sur OFF pour la batterie en charge (les deux sur OFF pour la C). Pour la C, fermer aussi le disjoncteur BAT C BAT CHGR/EDS 2 (250).
3. BATTERY CHARGE sur A, B ou C. Lire la tension sur DC VOLTS en BAT CHARGER ; **39,8 V** = charge terminée.
4. Arrêter : BATTERY CHARGE sur OFF, MAIN BUS TIE sur AUTO, disjoncteurs de recharge ouverts.

Avant une poussée SPS : arrêter la recharge et remettre les deux MAIN BUS TIE sur AUTO.

**BATTERY VENT** (252) : ouvert (VENT) cinq secondes après l'insertion en orbite et la purge de cabine, puis fermé. La pression du collecteur (SYSTEMS TEST, position 4A) doit rester nulle.

### Réservoirs cryogéniques

Deux réservoirs d'hydrogène et deux d'oxygène dans le SM, avec réchauffeurs et ventilateurs commandés depuis le tableau 2. L'oxygène sert aux piles **et** à l'ECS (air de la cabine et des scaphandres) : une forte consommation côté ECS vide les mêmes réservoirs. Voir ECS.md pour SURGE TANK et SM SUPPLY.

| Grandeur | O2 | H2 |
|---|---|---|
| Pression normale | 865 à 935 psia | 225 à 260 psia |
| Mini | 150 psia | 100 psia |
| Réchauffeurs en marche automatique | enclenchés à 865, coupés à 935 | enclenchés à 225, coupés à 260 |
| Alarme C&WS CRYO PRESS | au-dessus de 950 ou sous 800 | au-dessus de 270 ou sous 220 |
| Soupapes de décharge | 983 à 1010 psig, refermée à 965 | 273 à 285 psig, refermée à 268 |
| Quantité utilisable | 320 lb par réservoir | 28 lb par réservoir |

- Les réchauffeurs et ventilateurs ne se mettent en marche en automatique que lorsque **les deux** réservoirs sont passés sous le seuil.
- La **jauge de quantité** est la plus fiable juste après l'arrêt des ventilateurs. Elle est moins précise dans la zone d'environ 45 à 25 % (O2) et 53 à 33 % (H2).
- Déséquilibre maximal entre réservoirs : 2 à 4 % (O2), 3 % (H2). Au-delà de 5 %, on centre le commutateur de réchauffeur du réservoir le plus vide pour rééquilibrer la consommation.
- **Brassage** : ventilateurs H2 et O2 en marche, le courant monte d'environ 4 A par ventilateur sur DC AMPS.
- Surpression d'hydrogène : purger une pile (purge H2 non programmée) ou augmenter la consommation électrique.

### Purges des piles

Les purges évacuent les gaz inertes qui s'accumulent et font baisser le rendement.

1. H2 PURGE LINE HTR (3C) en marche **20 minutes avant** une purge H2.
2. FUEL CELL PURGE de la pile concernée sur H2 ou O2. Durée : **80 secondes** pour H2, environ 2 minutes pour O2 d'après le manuel.
3. Surveiller le débit et la température, laisser le délai d'attente avant la purge suivante.

Pas de purge H2 sur une pile dont l'indicateur **pH HI** est actif. Une purge dégradée peut être faite si le courant de la pile chute d'environ 5 A.

### Radiateurs des piles

Le radiateur lui-même est passif : la chaleur des piles passe dans le glycol, qui circule jusqu'aux radiateurs du carénage entre le CM et le SM, où elle est rayonnée dans l'espace. Ce qui consomme du courant, ce sont les **vannes** qui contournent une partie de la surface. Le manuel dit que le bus relais des batteries alimente les vannes de réactifs et de radiateurs. Chaque pile a un disjoncteur **RAD/REACS** au panneau 226 (je déduis que c'est celui que la checklist appelle « FC RAD ») : disjoncteur ouvert, le commutateur FUEL CELL RADIATORS n'a plus d'effet sur la vanne. Le manuel ne précise pas le type de vanne.

Chaque commutateur **FUEL CELL RADIATORS** : NORMAL = radiateur complet, EMER BYPASS = 3/8 de la surface contournée. Il revient au centre quand on le lâche. L'indicateur au-dessus du commutateur : **rayé** = une partie est contournée, **gris** = radiateur complet.

Le manuel indique qu'on passe en EMER BYPASS quand l'échappement du condenseur tombe sous **150 °F** ou quand la sortie du radiateur passe sous **−30 °F**. Le contournement sert surtout après la panne de deux piles. L'indicateur **FC RAD TEMP LOW** est rayé quand la sortie du radiateur est à −30 °F ou moins, gris au-dessus.

### Rotation des piles (repos)

SERVITUDES prévoit un cycle de repos des piles (2/1, une heure). Avant de déconnecter une pile :

- avec **un onduleur** en service, les piles restantes vont sur les deux bus ;
- avec **deux onduleurs**, chaque pile reste sur un bus distinct.

Fermer les vannes de réactifs seulement une fois la température de paroi sous **300 °F**, sauf fuite, pression de régulateur trop haute ou panne totale.

## Lire les indicateurs

### DC INDICATORS

| Position | Ce que l'on lit |
|---|---|
| FUEL CELL 1, 2, 3 | Tension et courant de la pile |
| MAIN BUS A, B | Tension du bus principal |
| BAT BUS A, B | Tension du bus batterie |
| BAT CHARGER | Tension du chargeur |
| BAT C | Tension de la batterie C |
| PYRO BAT A, B | Tension des batteries pyrotechniques (le courant n'est pas lu sur toutes les positions) |

### Limites de tension

| Grandeur | Valeurs |
|---|---|
| Courant continu | Normale 29 ± 2 V, minimum 26,2 V, plage prudente 26,5 à 30 V, maximum 31 V |
| Pile à combustible | Normale 27 à 31 V, maximum 31,5 V, minimum 20,5 V à 2295 W en urgence |
| Courant alternatif | 115,5 V (+1, −1,5) |
| Surintensité d'une pile | 75 A sans déclenchement ; au-delà de 112 A, déconnexion après 25 à 300 s |
| Puissance minimale | 420 W pour qu'une pile reste autonome |

### Pile à combustible : températures

| Grandeur | Valeur |
|---|---|
| MODULE SKIN, normal | 385 à 450 °F |
| Autonome minimum | 385 °F |
| Récupération | 360 °F |
| Maximum | 500 °F |
| COND EXH | 150 à 175 °F |

## Voyants et alarmes

Les voyants correspondants sont décrits dans C&WS.md.

| Voyant | Ce qui le déclenche | Ce qu'on regarde |
|---|---|---|
| CRYO PRESS | Pression O2 sous 800 ou au-dessus de 950 psia, H2 sous 220 ou au-dessus de 270 psia (voyant commun) | PRESSURE du tableau 2 pour savoir quel réservoir |
| FC 1 / 2 / 3 | Débit H2 > 0,16 lb/h, O2 > 1,27 lb/h, MODULE SKIN sous 360 °F ou au-dessus de 475 °F, COND EXH sous 155 °F ou au-dessus de 175 °F, pH 9, sortie du radiateur ≤ −30 °F | FUEL CELL INDICATOR sur la pile concernée |
| FC BUS DISCONNECT | Courant d'une pile > 75 A, ou courant inverse | Les talkbacks des interrupteurs MAIN BUS de la pile |
| MN BUS A / B UNDERVOLT | Tension du bus à environ 26,25 V | DC VOLTS sur MAIN BUS A ou B. Après correction, commutateur MAIN BUS RESET |
| AC BUS 1 / 2 | Tension alternative sous 95 V ou au-dessus de 130 V | AC VOLTS. En surtension, l'onduleur est déconnecté du bus |
| AC BUS 1 / 2 OVERLOAD | Surcharge de l'onduleur | AC VOLTS, charge alternative |
| Température onduleur | 190 °F | |

Les valeurs de déclenchement viennent de C&WS.md et du Block II.

### Perte d'un bus (rappels de la checklist URGENCES)

- **Perte d'un bus principal** : armer le disjoncteur BAT C du bus concerné (275). Connecter une pile à ce bus, puis RESET.
- **Perte de BAT BUS A ou B en poussée SPS** : couper le disjoncteur BAT A (ou B) du circuit SPS, puis armer BAT C (275).
- **Perte d'un bus principal à la rentrée** : voir les pages de URGENCES.

## Remarques et points à confirmer

- **Tension du bus batterie** : le manuel Block II donne environ 34 V, SERVITUDES 31,5 à 38 V, la checklist A08-002 35 à 37,5 V. Je ne tranche pas.
- **Indicateurs rayé et gris** : dans les textes extraits des tutoriels les symboles sont perdus. Les définitions retenues viennent de *Displays and Controls* : gris = connecté ou normal, rayé = déconnecté ou contourné.
- **Dessins des baies et du panneau 3** : ils sont de la version Apollo 17 (série J). La photo du panneau 3B est de l'époque Block II.
- **Valeurs des piles dans les checklists** : la plage de débit H2 de SERVITUDES (0,01 à 0,15) est plus large que celle de la checklist (0,01 à 0,05) ; la deuxième est celle d'une charge légère.
- **Durées de purge** : 80 secondes pour H2 et 2 minutes pour O2 viennent du Block II ; SERVITUDES donne 1 minute 20 pour les deux.
- Non vérifié : le comportement des indicateurs de radiateur lorsque le disjoncteur est ouvert.
