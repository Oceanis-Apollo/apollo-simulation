# Insertion Checklist

## Ce que contient cette checklist

L'*Insertion Checklist* est la procédure de l'équipage juste après l'insertion en orbite basse : on vérifie l'orbite, on charge le pilote automatique (DAP), on arrête ce que la montée a laissé en service, on règle l'ECS pour l'orbite, on purge les piles à combustible, on éjecte les couvercles des optiques et on aligne la plate-forme. Elle s'achève sur l'attente des messages de manœuvre du sol, avant la checklist de TLI (injection translunaire). Elle fait suite à la checklist de lancement.

Quelques lignes appellent des sous-checklists d'un autre onglet du classeur (« Perform … Check », P52, P27 Update). Quand le fichier existe, un lien est donné dans la ligne ; les autres ne sont pas encore détaillées.

## Les étapes

### Postorbital Insertion Check

On vérifie les paramètres de l'orbite, puis on arrête ce qui ne sert plus (moteurs de cardan, servo TVC, liaisons batteries). Les heures du début sont comptées à partir de l'insertion en orbite.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| Insertion +00:01:30 | GMBL MOT P1 - OFF | 1 |  | Les moteurs de cardan du SPS (le moteur de service) sont arrêtés : l'inverseur GMBL MOT PITCH 1 du panneau 1 coupe la première voie de tangage. Le SPS ne servira pas avant longtemps et le Block II prévoit quatre inverseurs de ce type (tangage 1 et 2, lacet 1 et 2). Le procédé figure aussi dans la mise hors tension SCS d'AS-205. L'heure est donnée par rapport à l'insertion en orbite : 90 s après. |
|  | GMBL MOT Y1 - OFF | – |  | Même coupure pour la voie de lacet 1. |
|  | GMBL MOT P2 - OFF | – |  | Même coupure pour la voie de tangage 2. |
|  | GMBL MOT Y2 - OFF | – |  | Même coupure pour la voie de lacet 2. Les quatre moteurs de cardan sont désormais hors service. |
|  | MN BUS TIE BAT A/C - OFF | 5 |  | Les inverseurs MAIN BUS TIE relient les batteries aux bus principaux. Avant le décollage on les a mis sur BAT A/C et BAT B/C (voir la checklist de lancement). Sur OFF, le Block II précise qu'on débranche les charges des bus principaux de la batterie concernée : les bus sont alors alimentés par les piles à combustible seules. La raison du moment choisi n'est pas donnée dans les manuels. |
|  | MN BUS TIE BAT B/C - OFF | – |  | Même coupure pour la liaison batterie B / bus. Pour la batterie C il faut les deux inverseurs sur OFF ; c'est le cas ici. |
|  | TVC SERVO PWR 1 - OFF | – |  | Alimentation des servo-amplificateurs de la commande de poussée vectorielle (TVC), qui orientent le moteur SPS. Coupée, comme dans la procédure SCS d'AS-205. |
|  | TVC SERVO PWR 2 - OFF | – |  | Même coupure pour la voie 2 du TVC. |
|  | FLT RCDR - OFF | – |  | L'enregistreur de vol est arrêté. Le classeur indique « Not Implemented Yet » : la ligne n'a pas d'effet dans NASSP. Dans la checklist de lancement, il avait été mis sur FWD 45 s avant la mise à feu. |
|  | KEY REL | – |  | KEY REL : on rend le DSKY au calculateur. Le voyant KEY REL s'allume quand le CMC veut afficher quelque chose alors que l'équipage tient le clavier ; la touche libère l'affichage, et le programme en cours peut reprendre la main. |
|  | Read Ha, Hp, TFF | – |  | On lit sur le DSKY l'altitude d'apogée (Ha), l'altitude de périgée (Hp) et le temps de chute libre jusqu'à l'interface (TFF). Ces trois valeurs sont celles de l'affichage V16 N44 de la routine R30. Le classeur ne donne pas le nom du noun ; c'est un rapprochement avec la fiche R30. Attendre 5 s avant la ligne suivante (délai interne du classeur). |
|  | PRO | – |  | PRO termine R30 en réponse à l'affichage V16 N44 (fiche R30). Le calculateur revient alors à l'affichage de P11. Attendre 2 s. |
|  | Read VI, H dot, H pad | – |  | On lit la vitesse inertielle (VI), la vitesse d'altitude (H dot) et l'altitude au-dessus du rayon du pas de tir (H pad) : c'est l'affichage N62 de P11. Attendre 5 s. |
|  | V37E 00E | – |  | V37 E 00 E : on quitte P11 et on passe en P00, le programme d'attente. Attendre 2 s. |
|  | V66E | – |  | V66 E copie le vecteur d'état du CSM dans celui du LM. Ici, le CSM est encore attaché à l'étage S-IVB, qui est la cible suivie ensuite par V83 : la copie sert donc à placer dans la case « LM » une position identique à celle du CSM, et l'écart avec l'étage S-IVB (distance et vitesse relative) part de zéro. Cette explication est une déduction à partir du texte « Range, range rate of S-IVB » de la ligne V83. On passe par P00 d'abord parce que la fiche des verbes avertit que V66 pendant AVERAGEG risque de détruire le vecteur d'état du CSM. Attendre 2 s. |

#### Start DAP

On charge les données du pilote automatique (DAP) pour la configuration CSM + S-IVB, on l'active, puis on contrôle la distance relative à l'étage.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | V48E | – |  | V48 E ouvre le chargement des données du pilote automatique (DAP). Le calculateur affiche V04 N46 clignotant, avec la configuration actuelle du DAP. |
|  | V24E | – |  | V24 E : on charge R1 et R2 en une seule frappe, c'est-à-dire les deux codes de N46. |
|  | 31102E | – |  | Le code de R1 (N46) se lit chiffre par chiffre : 3 = configuration CSM + S-IVB (le CSM est encore attaché à l'étage) ; 1 = quads A/C utilisés pour la translation en X ; 1 = quads B/D utilisés pour la translation en X ; 0 = zone morte de 0,5° ; 2 = vitesse de rotation de 0,5°/s. C'est le sens donné dans la colonne Info du classeur et dans la fiche R03. |
|  | 01111E | – |  | Le code de R2 (N46) : 01111 = roulis avec les quads B/D, et les quatre groupes de propulseurs A, B, C et D utilisés. Le classeur le résume par « B/D roll, all quads enabled ». |
|  | PRO | – |  | PRO accepte N46 : les codes sont convertis en paramètres du calculateur. Le calculateur passe à N47 (masses). Cette conversion n'a lieu que par PRO ; V34 E ne la déclenche pas. |
|  | PRO | – |  | PRO accepte N47 (masse du CSM et masse du LM, à contrôler ou à changer ; le classeur ne demande ici que PRO). Le calculateur passe à N48. Attendre 2 s. |
|  | PRO | – |  | PRO accepte N48 (calage du moteur en tangage et lacet, même remarque) : R03 se termine. Attendre 2 s. |
|  | V46E | – |  | V46 E : on active le DAP avec les réglages qu'on vient de charger. Le calculateur tient désormais l'attitude du vaisseau dans la configuration CSM + S-IVB. |
|  | V83E | – |  | V83 E demande l'affichage de paramètres de rendez-vous n° 1 (routine R31) : V16 N54 avec la distance, la vitesse de rapprochement et l'angle thêta. |
|  | Check R1 = R2 = 0 | – |  | On vérifie que R1 (distance) et R2 (vitesse de rapprochement) valent zéro : le classeur précise qu'il s'agit de la distance et de la vitesse relative de l'étage S-IVB. Le CSM étant encore attaché à lui, ces deux valeurs doivent être nulles ; cette explication est une déduction. Attendre 10 s. |
|  | PRO | – |  | PRO termine R31 et rend le DSKY. |

### Post Insertion Checklist

On met le vaisseau en configuration d'orbite : les systèmes d'atterrissage et de redressement sont désarmés, les contrôleurs coupés.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | ELS - MAN | – |  | L'inverseur ELS passe sur MAN. Le Block II explique le rôle de cette position : en AUTO, la séquence de l'Earth Landing System s'enclenche seule à l'altitude des capteurs barométriques (environ 24 000 pieds) ; en MAN, les fonctions automatisées du séquenceur sont inhibées et seuls les commutateurs de commande directe permettent de larguer le cône d'apex et de déployer les parachutes. On évite ainsi tout déploiement intempestif en orbite. Même réglage dans la procédure SCS d'AS-205. |
|  | CM RCS LOGIC - OFF | – |  | CM RCS LOGIC sur OFF. Le Block II dit que cet inverseur est placé sur CM RCS LOGIC avant T+0, pour que les circuits des propulseurs du module de commande soient prêts en cas d'abandon pendant la montée. En orbite c'est le SM RCS qui pilote : on remet le circuit logique du CM hors service. Même réglage dans AS-205. |
|  | CAB PRESS RELF vlv (LH) - NORM | 325 |  | Les deux leviers du bas et du haut de CABIN PRESSURE RELIEF (panneau 325) sont sur NORMAL. Les checklists d'exploitation connaissent aussi BOOST ENTRY (pour le lancement et pour la rentrée), DUMP et CLOSE (les leviers du bas, à 3 000 puis 800 pieds pendant la descente sous parachutes). Le Block II explique le principe : en montée la cabine reste à la pression du sol, puis la soupape de décharge évacue l'excès pour la tenir à environ 6 psi au-dessus de l'ambiante ; à la descente elle s'ouvre quand l'ambiante dépasse la cabine de 0,9 psi. En orbite, la cabine est régulée par le régulateur de pression de cabine (environ 5 psia). |
|  | CAB PRESS RELF vlv (RH) - NORM | – |  | Même réglage pour la vanne droite. |
|  | PLSS vlv - OFF | – |  | La vanne OXYGEN-PLSS (panneau 326) commande l'oxygène vers et depuis le bloc de repressurisation de cabine : trois réservoirs d'une livre d'oxygène en parallèle, une vanne REPRESS O2 à action rapide (panneau 601) pour vider l'oxygène dans la cabine à très fort débit, et un détendeur pour les masques de secours. Positions : FILL remplit le bloc à partir du réservoir de secours (SURGE TANK), ON ajoute le bloc au réservoir pour la rentrée ou les urgences, OFF isole le bloc. Ici OFF : le bloc est fermé, on ne s'en sert pas encore. Il sert à repressuriser la cabine de 0 à 3 psia en une minute (Block II). |
|  | cb SECS ARM A BAT A - open (verify) | – |  | Le disjoncteur SECS ARM A BAT A est ouvert (on vérifie qu'il l'est). SECS est le système de séquence d'événements, qui commande les charges pyrotechniques. Disjoncteur ouvert, le circuit d'armement du système A n'est pas alimenté ; c'est le Block II qui nomme ces disjoncteurs (SEQ EVENTS CONT SYS ARM A BAT A). |
|  | cb SECS ARM B BAT B - open (verify) | – |  | Même vérification pour le système B (BAT B). |
|  | cb FLOAT BAG 1 - open | – |  | Le disjoncteur FLOAT BAG 1 est ouvert. Les trois flotteurs servent à redresser le module de commande s'il se retrouve à l'envers après l'amerrissage (Block II). Disjoncteur ouvert, ils ne peuvent pas être gonflés par erreur. |
|  | cb FLOAT BAG 2 - open | – |  | Même chose pour le flotteur 2. |
|  | cb FLOAT BAG 3 - open | – |  | Même chose pour le flotteur 3, alimenté par le bus FLT/PL. |
|  | cb ELS BAT A - open | 8 |  | Le disjoncteur ELS BAT A est ouvert : le système d'atterrissage n'est pas alimenté par la batterie A. Il figure dans la liste de la procédure SCS d'AS-205. |
|  | cb ELS BAT B - open | – |  | Même chose pour la batterie B. |
|  | cb PL VENT FLT/PL - open | – |  | Le disjoncteur PL VENT FLT/PL (panneau 8) alimente la commande de la ventilation d'après-amerrissage (vannes de ventilation et ventilateur), depuis le bus FLIGHT & POST LANDING (Block II). Il reste ouvert en vol et n'est armé qu'au moment de l'amerrissage (checklist RETOUR DE MISSION : armé avec la procédure POSTLANDING). Le Block II précise que cette ventilation fonctionne uniquement sur les batteries. Voir PLVC dans le lexique. |
|  | DIRECT O2 vlv - close (CW) | 7 |  | La vanne DIRECT O2 est fermée, en tournant dans le sens horaire. Le Block II précise que, quelque temps après l'insertion en orbite, il faut la fermer pour économiser l'oxygène. Ensuite, l'oxygène d'appoint du circuit des combinaisons vient du régulateur à la demande quand la vanne SUIT CIRCUIT RETURN est fermée, ou de la cabine via le régulateur de pression de cabine quand elle est ouverte. |
|  | THC PWR - OFF | – |  | L'alimentation du contrôleur de translation (THC) est coupée. Le contrôleur n'est pas utilisé en orbite d'attente ; AS-205 coupe les alimentations directes du THC et du RHC. |
|  | RHC PWR DIR 1 - OFF | – |  | L'alimentation directe du contrôleur de rotation (RHC) voie 1 est coupée. Elle avait été mise avant le lancement (procédure d'abandon). Le désarmement évite une commande directe accidentelle des propulseurs. |
|  | RHC PWR DIR 2 - OFF | – |  | Même coupure pour la voie 2. |

### Monitor LV TK PRESS

On surveille les pressions des réservoirs du lanceur (l'étage S-IVB).

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MONITOR LV TK PRESS | 1 |  | On surveille l'indicateur LV TANK PRESS du tableau 1. D'après le manuel Displays and Controls, il montre sur trois échelles la pression du réservoir de carburant du deuxième étage (S-II) et celles des réservoirs de comburant et de carburant du troisième étage (S-IVB), surveillées pendant la montée. Les seuils des trois lignes suivantes viennent de la feuille et ne sont expliqués par aucun manuel. |
|  | dP < 36 psi (oxid > fuel) | – |  | Si l'oxydant a une pression supérieure à celle du carburant, l'écart doit rester inférieur à 36 psi. |
|  | dP < 26 psi (fuel > oxid) | – |  | Si le carburant a une pression supérieure à celle de l'oxydant, l'écart doit rester inférieur à 26 psi. |
|  | LV TK PRESS < 50 psi | – |  | La pression des réservoirs doit rester inférieure à 50 psi. |

### RCS, alarmes et trappe

On met les chauffages du SM RCS, isole le CM RCS, remet les alarmes en mode normal et replace les commandes de la trappe latérale. Cette série n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SM RCS HTRS A - PRIM | – |  | Chauffage du quad A du SM RCS sur PRIM. Le Block II explique que chaque propulseur du SM a deux résistances chauffantes pilotées par thermostat ; PRI les alimente par le circuit principal, et SEC est le circuit de secours. Le manuel précise que ces inverseurs sont normalement mis sur PRI à l'arrivée en orbite terrestre. |
|  | SM RCS HTRS B - PRIM | – |  | Même réglage pour le quad B. |
|  | SM RCS HTRS C - PRIM | – |  | Même réglage pour le quad C. |
|  | SM RCS HTRS D - PRIM | – |  | Même réglage pour le quad D. |
|  | CM RCS PRPLNT 1 - off | – |  | L'inverseur CM RCS PRPLNT 1 commande les deux vannes d'isolement (carburant et comburant) du circuit 1 du CM RCS. D'après le Block II, ON pousse la vanne dans son verrou magnétique (ouverte), OFF la déverrouille et ferme la vanne, et le centre coupe l'alimentation. En OFF, le circuit d'ergols du CM est donc isolé : on ne le rouvre que lorsqu'on aura besoin du CM RCS. |
|  | CM RCS PRPLNT 2 - off | – |  | Même chose pour le circuit 2. |
|  | CM RCS PRPLNT 1 tb - bp | – |  | Le témoin du circuit 1 doit être en « bp » (barber pole, hachuré). D'après le Block II, le témoin est gris quand les vannes sont dans leur position normale (ouverte), et hachuré si l'une des deux au moins est fermée. Ici il doit donc être hachuré : les vannes sont fermées, ce qui confirme l'isolement du circuit. |
|  | CM RCS PRPLNT 2 tb - bp | – |  | Même vérification pour le circuit 2. |
|  | C/W NORM - NORM | – |  | L'inverseur C/W (alarme et avertissement) repasse de BOOST à NORMAL : le mode BOOST avait été choisi avant le lancement (voir la checklist de prélancement). AS-205 fait le même retour de BOOST à NORMAL. |
|  | Gear box sel - LATCH | Side Hatch |  | Le Block II décrit la trappe latérale : elle se verrouille et se déverrouille à la main avec une poignée fixée au boîtier d'engrenages. Avant de l'actionner, on place deux sélecteurs sur LATCH ou UNLATCH, toujours dans la même position, puis on pompe la poignée par environ cinq coups de 60°. Ici, après le lancement, le sélecteur du boîtier est sur LATCH : la trappe est verrouillée. Avant le lancement il avait été mis sur UNLATCH pour fermer la trappe. |
|  | Actr handle sel - N (neutral) | – |  | La poignée d'actionnement est sur N (neutre). Le Block II précise qu'on ne doit jamais fermer la trappe de l'extérieur avec le bouton de commande sur LATCH : NEUTRAL ou UNLATCH sont les positions de repos. |

### Chauffages, télémesure et piles

On ferme les disjoncteurs des réchauffeurs de vidange, on règle le débit de télémesure, on remet les vannes des piles et on met en chauffe la ligne de purge de l'hydrogène. Cette série n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | cb WASTE DUMP HTRS MNA - close | 5 |  | Le disjoncteur WASTE DUMP HTRS MNA est fermé : il alimente le réchauffeur de la buse de vidange des eaux usées et de l'urine. Le tutoriel CSM 2 arme l'un de ces disjoncteurs avant une vidange pour équilibrer la charge sur les bus. |
|  | cb WASTE DUMP HTRS MNB - close | – |  | Même chose pour le disjoncteur MNB. |
|  | PCM BIT RATE - LOW | 3 |  | PCM BIT RATE sur LOW. Le tutoriel CSM 1 explique que le débit HIGH est possible près de la Terre quand la réception est bonne, et que LOW est plus lent mais plus fiable. Le tutoriel rétablit LOW à la fin d'un transfert. |
|  | FC REACS VLVS - NORM | – |  | L'inverseur FC REACS VALVES repasse sur NORMAL. Avant le lancement, il était sur LATCH, ce qui applique une tension de maintien aux électrovannes d'ouverture des réactifs H2 et O2 des trois piles (Block II). |
|  | H2 PURGE LINE HTR - ON | – |  | On met en chauffe la ligne de purge de l'hydrogène. Le classeur précise « 20 min prior to H2 Purge » : on le fait 20 minutes avant la purge H2. SERVITUDES indique de même d'attendre 20 min pour préchauffer le radiateur de sortie. |

### Systems Verification and Monitoring (RCS et alarmes)

Trois sous-checklists de surveillance sont appelées l'une après l'autre.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Perform SM RCS Monitoring Check | – |  | Appel de la checklist « SM RCS Monitoring Check » : un contrôle de surveillance du RCS du module de service. Contenu : [SM RCS Monitoring Check](./checklist-A08_SM_SM-RCS-monitoring-check.md). |
|  | Perform CM RCS Monitoring Check | – |  | Appel de la checklist « CM RCS Monitoring Check » : même chose pour le RCS du module de commande. Contenu : [CM RCS Monitoring Check](./checklist-A08_SM_CM-RCS-monitoring-check.md). |
|  | Perform C/W Operational Check | – |  | Appel de la checklist « C&WS Operational Check » : contrôle du fonctionnement du système d'alarme et d'avertissement (voir la fiche C&WS). Contenu : [C&WS Operational Check](./checklist-A08_SM_CWS-operational-check.md). |

### Main Reg Check

Test du régulateur principal d'oxygène et du système de pression de cabine de secours, une unité à la fois.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MAIN REG B vlv - close | 351 |  | Début du test du régulateur principal d'oxygène. Le Block II décrit un régulateur principal double, normalement en parallèle, avec deux robinets d'entrée qui permettent d'isoler une unité. On ferme ici l'unité B : seule l'unité A reste en service pendant le test. |
|  | EMER CAB PRESS sel - 1 | – |  | Le sélecteur EMER CAB PRESS (pression de cabine de secours) est sur la position 1. Le Block II indique que le système de secours maintient plus de 3,5 psia pendant 5 minutes avec une fuite jusqu'à un demi-pouce. |
|  | PUSH TO TEST pb - push | – |  | On appuie sur PUSH TO TEST. |
|  | O2 FLOW ind - incr | 2 |  | L'indicateur O2 FLOW doit augmenter. Le classeur indique « Test not implemented yet » : le test n'est pas simulé dans NASSP. Attendre 5 s. |
|  | MAIN REG B vlv - open | 351 |  | On rouvre l'unité B. |
|  | MAIN REG A vlv - close | – |  | On ferme l'unité A pour tester l'autre côté, de la même façon. |
|  | EMER CAB PRESS sel - 2 | – |  | Le sélecteur EMER CAB PRESS passe sur 2. |
|  | PUSH TO TEST pb - push | – |  | On appuie sur PUSH TO TEST. |
|  | O2 FLOW ind - incr | 2 |  | L'indicateur O2 FLOW doit augmenter (« Test not implemented yet »). Attendre 5 s. |
|  | MAIN REG A vlv - open | 351 |  | On rouvre l'unité A. |
|  | EMER CAB PRESS sel - BOTH | – |  | Le sélecteur EMER CAB PRESS revient sur BOTH. La fiche ECS indique cette position pendant les périodes de repos. |

### Désarmement des circuits pyrotechniques et de redressement

On ouvre les disjoncteurs pyrotechniques, les logiques SECS, les ullages directs et les compresseurs de redressement. Cette série n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | cb PYRO A SEQ A - open | – |  | Le disjoncteur PYRO A SEQ A est ouvert : on coupe l'alimentation pyrotechnique du système A. AS-205 demande de sécuriser les pyrotechniques. |
|  | cb PYRO B SEQ B - open | – |  | Même chose pour le système B. |
|  | SECS LOGIC 1 - off | – |  | SECS LOGIC 1 sur OFF. Le Block II précise que fermer l'un de ces deux inverseurs arme les relais de logique du SECS ; sur OFF le circuit logique n'est pas armé. |
|  | SECS LOGIC 2 - off | – |  | Même chose pour SECS LOGIC 2. |
|  | SUIT CKT RET vlv - open (pull) | 380 |  | La vanne SUIT CIRCUIT RETURN est ouverte (elle se tire). Le Block II explique que, ouverte, l'oxygène d'appoint du circuit des combinaisons vient de la cabine par le régulateur de pression de cabine. |
|  | cb SCS DIRECT ULL MNA - open | – |  | Le disjoncteur SCS DIRECT ULL MNA est ouvert : le Block II décrit l'ullage direct comme une commande de secours de la poussée en +X avant une manœuvre SPS ; AS-205 ouvre ces disjoncteurs. |
|  | cb SCS DIRECT ULL MNB - open | – |  | Même chose pour MNB. |
|  | cb UPR SYS COMPR 1 - open | – |  | Le disjoncteur UPR SYS COMPR 1 est ouvert. Il alimente un compresseur du système de redressement (gonflage des flotteurs) ; interprétation, le Block II ne donne que le nom du disjoncteur. |
|  | cb UPR SYS COMPR 2 - open | – |  | Même chose pour le compresseur 2. |

### Sec Rad Leak Check

Contrôle de fuite de la boucle secondaire de glycol.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | GLY TO RAD SEC vlv - NORM | 377 |  | Contrôle de fuite de la boucle secondaire de glycol : on met la vanne GLY TO RAD SEC sur NORMAL, ce qui fait circuler le glycol secondaire dans les radiateurs. Le but est une interprétation à partir du nom de la section (Sec Rad Leak Check) ; les manuels consultés n'en parlent pas. |
|  | Monitor SEC ACCUM QTY ind for 30 sec | 2 |  | On observe l'indicateur de quantité de l'accumulateur secondaire pendant 30 s : une baisse trahirait une fuite (interprétation). Attendre 30 s. |
|  | GLY TO RAD SEC vlv - BYP | 377 |  | La vanne revient sur BYPASS : la boucle secondaire ne passe plus par les radiateurs (elle reste en réserve). |

### ECS Postinsertion Config

Configuration du circuit de refroidissement après l'insertion : contrôle de l'évaporateur, isolement du réservoir de glycol, mise en service des radiateurs.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| GET +00:20:00 | PRIM GLY EVAP STM PRESS ind - 0.09-0.14 psi | 2 |  | La pression de vapeur de l'évaporateur de glycol primaire doit être entre 0,09 et 0,14 psi. L'heure vient de la feuille : 20 minutes après le lancement. |
|  | PRIM GLY EVAP TEMP OUT ind - 38-43 deg | – |  | La température de sortie du glycol de l'évaporateur doit être entre 38 et 43 (unité non donnée dans la feuille). Attendre 2 s. |
|  | GLY RSVR BYP vlv - OPEN | 326 |  | La vanne de dérivation du réservoir de glycol (GLY RSVR BYP) est ouverte : le glycol contourne le réservoir. Le réservoir est un puits thermique utilisé pendant la montée ; le Block II dit qu'on l'isole après l'orbite pour le garder en réserve. |
|  | GLY RSVR OUT vlv - CLOSE | – |  | La vanne de sortie du réservoir est fermée. |
|  | GLY RSVR IN vlv - CLOSE | – |  | La vanne d'entrée du réservoir est fermée. Le réservoir est maintenant isolé, en réserve. |
|  | PRIM ACCUM QTY ind - 25-50% | 2 |  | La quantité de l'accumulateur primaire doit être entre 25 et 50 %. Attendre 2 s. |
|  | RAD FLOW CONT PWR - PWR | – |  | L'alimentation de la commande de débit des radiateurs est mise sur PWR. |
|  | PRIM GLY TO RAD - NORM (push) | 325 |  | La vanne PRIM GLY TO RAD est poussée : le glycol primaire passe par les radiateurs. Tirée, elle les contournait (BYPASS) pendant la montée, à cause de l'échauffement aérodynamique. |
|  | RAD PRIM HTR - 1 | 2 |  | Le réchauffeur des radiateurs est sur la voie primaire (1). |
|  | ECS RAD TEMP PRIM OUT ind - below TEMP PRIM IN ind | – |  | La température de sortie du radiateur primaire doit être inférieure à celle de l'entrée : le radiateur refroidit bien le glycol. Attendre 5 s. |
|  | ECS RAD tb - gray | – |  | Le témoin (tb) des radiateurs ECS doit être gris : état en général normal. Le sens exact (vanne, radiateur) n'est pas donné dans les manuels consultés. Attendre 2 s. |
|  | GLY EVAP IN TEMP - AUTO | – |  | La température d'entrée de l'évaporateur est en AUTO : le réglage de température se fait automatiquement. |

### COAS, eau potable et ventilateurs

Pose du viseur COAS, mise en marche du réchauffeur d'eau potable et des ventilateurs de cabine. Cette série n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Install COAS | – | X | Pose du viseur COAS (Crewman Optical Alignment Sight) : ligne manuelle. Le COAS est rangé près du hublot gauche au lancement. On le monte sur le support du hublot de rendez-vous gauche ou droit, on le met sous tension avec le commutateur COAS POWER du panneau 15 (gauche) ou 16 (droite), puis on règle l'intensité de son réticule. Pour un hublot gauche, on place le repère du tube sur LW et on verrouille le tube. En cas de soleil très vif, un filtre se place entre le tube et la vitre de projection du réticule. Il sert de référence d'attitude et de viseur de rendez-vous (voir COAS dans le lexique). |
|  | POT H2O HTR - MNA | – |  | Le réchauffeur d'eau potable est mis sur MNA. Le tutoriel CSM 1 recommande de surveiller l'ampèremètre quand on l'enclenche : il ajoute environ 2 A de consommation. |
|  | CAB FAN 1 - ON | 2 |  | Le ventilateur de cabine 1 est mis en marche. |
|  | CAB FAN 2 - ON | – |  | Le ventilateur de cabine 2 est mis en marche. |

### Systems Verification and Monitoring (suite)

Contrôles de surveillance EPS, ECS et SPS, alignement du GDC, BMAG, montage et initialisation de l'ORDEAL.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Perform EPS Monitoring Check | – |  | Appel de la checklist « EPS Monitoring Check » : contrôle de surveillance du système d'alimentation électrique. Contenu : [EPS Monitoring Check](./checklist-A08_SM_EPS-monitoring-check.md). |
|  | Perform ECS Monitoring Check | – |  | Appel de la checklist « ECS Monitoring Check » : même chose pour le système de contrôle d'environnement. Contenu : [ECS Monitoring Check](./checklist-A08_SM_ECS-monitoring-check.md). |
|  | Perform SPS Monitoring Check | – |  | Appel de la checklist « SPS Monitoring Check » : même chose pour le moteur de service. Contenu : [SPS Monitoring Check](./checklist-A08_SM_SPS-monitoring-check.md). |
|  | Perform GDC Alignment to IMU | – |  | Appel de la checklist « GDC Alignment to IMU » : on aligne le GDC (gyro display coupler) sur la centrale inertielle. Le Block II explique que le GDC fournit l'attitude totale en intégrant les vitesses de rotation, alors que l'IMU la mesure directement : il faut donc recaler le GDC sur l'IMU. Contenu : [GDC Alignment to IMU](./checklist-A08_GC_GDC-alignment-to-imu.md). |
|  | BMAG MODE ROLL - RATE 2 | – |  | Mode du BMAG roulis sur RATE 2, comme dans la procédure d'AS-205. Avant le lancement, les trois axes étaient sur RATE 1. |
|  | BMAG MODE PITCH - RATE 2 | – |  | Même réglage en tangage. |
|  | BMAG MODE YAW - RATE 2 | – |  | Même réglage en lacet. |
|  | Mount ORDEAL | – | X | Montage de l'ORDEAL (Orbital Rate Display Earth And Lunar) : ligne manuelle. L'ORDEAL est un boîtier fourni par la NASA, ajouté près du hublot de gauche : il fait tourner la sphère des FDAI en tangage au rythme de l'orbite pour en faire un horizon artificiel (voir la fiche ORDEAL). Il est monté et alimenté par les disjoncteurs ORDEAL AC2 et ORDEAL MNB du tableau 8. |
|  | Perform ORDEAL Initialization | – |  | Appel de la checklist « ORDEAL Initialization » : mise en service de l'ORDEAL. Les étapes sont dans la fiche ORDEAL : orienter le vaisseau (axe de tangage perpendiculaire au plan orbital, orbite circulaire), armer les disjoncteurs, régler ALT SET, FDAI sur ORB RATE, choisir EARTH ou LUNAR, recaler avec SLEW, puis MODE sur OPR/SLOW. Dans NASSP, seul l'affichage du FDAI semble influencé (tutoriel CSM 2) : le maintien automatique de l'attitude n'est pas émulé. Contenu : [ORDEAL Initialization](./checklist-A08_SM_ORDEAL-initialization.md). |
|  | Perform ECS Redundant Component Check | – |  | Appel de la checklist « ECS TLI LOI Redundant Comp Ck » : contrôle des composants redondants du système ECS. Le contenu est dans une autre feuille du classeur. Contenu : [ECS TLI LOI Redundant Comp Ck](./checklist-A08_SM_ECS-TLI-LOI-redundant-comp-ck.md). |

### FC H2 Purge Check

Purge de l'hydrogène des trois piles à combustible, l'une après l'autre.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FC IND sw - 1 | – |  | L'indicateur des piles à combustible est sur la pile 1. Il permet de lire le débit de la pile 1. |
|  | FC PURGE 1 - H2 | – |  | La purge de la pile 1 est mise sur H2 : la purge s'exécute côté hydrogène (SERVITUDES) ; son but, évacuer les gaz accumulés dans la pile, vient de connaissances générales. |
|  | FC FLOW - H2 Flow incr 0.67 lb/hr | – |  | Le débit d'hydrogène (FLOW H2) doit augmenter, ici à 0,67 lb/h d'après la feuille. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume. On appuie sur un des trois boutons MASTER ALARM (panneaux 1, 3 et 122) pour l'acquitter. SERVITUDES le précise aussi. |
|  | FC 1 PURG - OFF | – |  | On arrête la purge de la pile 1. |
|  | FC IND sw - 2 | – |  | Même démarche pour la pile 2 : l'indicateur passe sur 2. |
|  | FC PURGE 2 - H2 | – |  | La purge de la pile 2 est mise sur H2. |
|  | FC FLOW - H2 Flow incr 0.67 lb/hr | – |  | Le débit d'hydrogène doit augmenter, à 0,67 lb/h. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume ; on l'acquitte. |
|  | FC 2 PURG - OFF | – |  | On arrête la purge de la pile 2. |
|  | FC IND sw - 3 | – |  | L'indicateur passe sur la pile 3. |
|  | FC PURGE 3 - H2 | – |  | La purge de la pile 3 est mise sur H2. |
|  | FC FLOW - H2 Flow incr 0.67 lb/hr | – |  | Le débit d'hydrogène doit augmenter, à 0,67 lb/h. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume ; on l'acquitte. |
|  | FC PURG 3 - OFF | – |  | On arrête la purge de la pile 3. |
|  | FC IND sw - 2 | – |  | L'indicateur des piles revient sur la position 2. |

### FC O2 Purge Check

Purge de l'oxygène des trois piles, puis arrêt du réchauffeur de la ligne de purge.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FC IND sw - 1 | – |  | La purge de l'oxygène commence de la même façon : l'indicateur est sur la pile 1. |
|  | FC PURGE 1 - O2 | – |  | La purge de la pile 1 est mise sur O2. |
|  | FC FLOW - O2 Flow incr 0.6 lb/hr | – |  | Le débit d'oxygène (FLOW O2) doit augmenter, ici à 0,6 lb/h. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume ; on l'acquitte. |
|  | FC 1 PURG - OFF | – |  | On arrête la purge de la pile 1. |
|  | FC IND sw - 2 | – |  | L'indicateur passe sur la pile 2. |
|  | FC PURGE 2 - O2 | – |  | La purge de la pile 2 est mise sur O2. |
|  | FC FLOW - O2 Flow incr 0.6 lb/hr | – |  | Le débit d'oxygène doit augmenter, à 0,6 lb/h. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume ; on l'acquitte. |
|  | FC 2 PURG - OFF | – |  | On arrête la purge de la pile 2. |
|  | FC IND sw - 3 | – |  | L'indicateur passe sur la pile 3. |
|  | FC PURGE 3 - O2 | – |  | La purge de la pile 3 est mise sur O2. |
|  | FC FLOW - O2 Flow incr 0.6 lb/hr | – |  | Le débit d'oxygène doit augmenter, à 0,6 lb/h. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | L'alarme générale s'allume ; on l'acquitte. |
|  | FC PURG 3 - OFF | – |  | On arrête la purge de la pile 3. |
|  | FC IND sw - 2 | – |  | L'indicateur revient sur la position 2. |
|  | H2 PURGE LINE HTR - OFF | – |  | Le réchauffeur de la ligne de purge de l'hydrogène est coupé (panneau 3, en bas à gauche, d'après le classeur). SERVITUDES prévoit d'attendre 10 min après une purge H2 avant de le couper, sauf si une purge O2 suit. |

### EMS

L'indicateur EMS est éteint. Cette ligne n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EMS FUNC - OFF | – |  | L'inverseur EMS FUNC est sur OFF : l'indicateur de manœuvre et de rentrée est éteint (voir la fiche EMS). |

### Optics Dust Cover Jett

On éjecte les couvercles des optiques.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | G/N OPT PWR - on (up) | 100 |  | Début de la procédure « Démasquer les optiques » (Optics Dust Cover Jett). On met sous tension l'alimentation des optiques par l'inverseur G/N OPT PWR du panneau 100. D'après l'Exploite DSKY, les optiques n'utilisent pas de courant alternatif : elles prennent le courant continu par les disjoncteurs OPTICS MNA et MNB. |
|  | OPT ZERO - OFF | – |  | L'inverseur OPT ZERO est sur OFF. |
|  | OPT MODE - MAN | – |  | Le mode des optiques (OPT MODE) est MAN : pilotage manuel. |
|  | OPT COUPLING - DIR | – |  | Le couplage des optiques (OPT COUPLING) est sur DIRECT : le contrôleur commande directement les optiques, sans passer par le calculateur. |
|  | OPT SPEED - HI | – |  | La vitesse du contrôleur des optiques (OPT SPEED) est sur HI. |
|  | OHC - MAX RIGHT | – | X | On pousse la manette OHC (optics hand controller) à fond vers la droite : ligne manuelle. L'Exploite DSKY (page 43) le confirme : pour démasquer les optiques, on maintient le mini-manche d'orientation du sextant ou du télescope incliné à droite jusqu'à l'éjection (environ 8 secondes), avec G/N POWER sur OPTICS, MODE sur MANUAL et SPEED sur HI. Le tutoriel CSM 2 précise que le mécanisme d'éjection est mécanique, pour ne pas salir les objectifs, et qu'on peut le tester dès l'orbite, même si le CSM est encore attaché au S-IVB. |

### Réalignement et contrôle du SCS

Réalignement de la centrale inertielle, nouvel alignement du GDC, contrôle des références d'attitude du SCS. Cette série n'a pas de titre dans le classeur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| GET +00:50:00 | P52 IMU Realign (REFSMMAT) | – |  | Appel de la checklist « P52 IMU Realign (REFSMMAT) » : réalignement de la centrale inertielle avec le programme P52. L'heure vient de la feuille : 50 minutes après le lancement. Contenu : [P52 IMU Realign (REFSMMAT)](./checklist-A08_SM_P52-IMU-realign-REFSMMAT.md). |
|  | Perform GDC Alignment to IMU | – |  | Appel de la checklist « GDC Alignment to IMU » : le GDC est de nouveau aligné sur l'IMU, après le réalignement de la plate-forme. Contenu : [GDC Alignment to IMU](./checklist-A08_GC_GDC-alignment-to-imu.md). |
|  | V37E 00E | – |  | V37 E 00 E : retour au programme d'attente P00. |
|  | V46E | – |  | V46 E : on réactive le DAP. |
|  | G/N OPT PWR - off | – |  | L'alimentation des optiques est coupée (G/N OPT PWR sur OFF). |
| GET +01:20:00 | Perform SCS Att Ref Comp Check | – |  | Appel de la checklist « SCS Attitude Ref Comp Check » : contrôle des comparaisons d'attitude du SCS. L'heure vient de la feuille : 1 h 20 après le lancement. Contenu : [SCS Attitude Ref Comp Check](./checklist-A08_SM_SCS-attitude-ref-comp-check.md). |

### MCC Update

Attente des messages de manœuvre et des mises à jour envoyées par le sol, avant la checklist de TLI.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| GET +01:35:00 | Wait For TLI+90m Maneuver PAD, State Vector Updates | – | X | Ligne manuelle : on attend le message de manœuvre (PAD) de TLI + 90 min et les mises à jour des vecteurs d'état. L'heure vient de la feuille : 1 h 35 après le lancement. |
|  | Uplink | – |  | Appel de la checklist « P27 Update » : mise à jour du CMC par une liaison montante depuis le sol (programme P27). Contenu : [P27 Update](./checklist-A08_GC_P27-update.md). |
|  | Wait For TLI+4h Maneuver PAD | – | X | Ligne manuelle : on attend le message de manœuvre de TLI + 4 h. |
|  | Wait For TLI PAD | – | X | Ligne manuelle : on attend le message de TLI (injection translunaire). |
|  | TLI Checklist No Earlier Than 2h 15m | – | X | Ligne manuelle : la checklist de TLI ne peut pas commencer avant 2 h 15 (« No Earlier Than 2h 15m ») ; le classeur ne dit pas à partir de quel instant, vraisemblablement le GET. |

[&lt; Launch Checklist](./checklist-A08_004_launch.md) | [^ Sommaire](./checklist-A08_000_sommaire.md)

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Les heures viennent uniquement du classeur Apollo 8. La première (« Insertion +00:01:30 ») est comptée à partir de l'insertion en orbite ; les autres sont des heures de mission (GET). Les attentes de quelques secondes citées dans les explications sont des délais internes du classeur, pas des heures de mission.
- Les seuils de l'indicateur LV TK PRESS et le contrôle de fuite de la boucle secondaire ne sont expliqués par aucun manuel consulté. Les autres lignes (COAS, ORDEAL, bloc de repressurisation, circuits PL VENT, trappe latérale, CM RCS PRPLNT, ELS, soupape de cabine, éjection des couvercles des optiques) sont maintenant expliquées d'après le Block II, le manuel Displays and Controls, l'Exploite DSKY et nos fiches.
- Le test de l'alimentation de cabine de secours (EMER CAB PRESS) est indiqué « Test not implemented yet » dans le classeur : il n'a pas d'effet dans NASSP.
- La copie du vecteur d'état par V66 et la valeur nulle de R1 et R2 en V83 sont une déduction : le classeur dit seulement que les valeurs concernent l'étage S-IVB.
- Les purges des piles à combustible suivent la feuille. SERVITUDES ajoute des délais que la feuille ne mentionne pas : environ 1 min 20 s de purge avant de couper, 10 min d'attente avant de couper le réchauffeur après une purge H2 (5 min après une purge O2 suivant une purge H2).
- Sigles du classeur : cb = circuit breaker (disjoncteur), tb = talkback (petit carré gris ou « bp » barber pole), lt = light (voyant lumineux), pb = pushbutton (bouton-poussoir, interprétation), sw = switch, vlv = valve, ind = indicator, sel = selector.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
