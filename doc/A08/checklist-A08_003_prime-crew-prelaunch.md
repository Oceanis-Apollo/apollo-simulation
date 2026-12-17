# Prime Crew Prelaunch Checklist

## Ce que contient cette checklist

La *Prime Crew Prelaunch Checklist* est la procédure que l'équipage principal exécute dans le vaisseau peu avant le lancement, après avoir pris la suite de l'équipage de secours. Elle reprend ce que la checklist de secours a préparé et le vérifie une dernière fois : elle contrôle l'embarquement, les commandes de vol (rotations manuelles, poussée du moteur principal SPS), les plates-formes de navigation et de guidage, l'armement des systèmes de sécurité, puis la configuration des propulseurs et des radios pour le décollage. Elle se termine par un repère de calendrier : la phase de lancement commence vingt minutes avant le décollage.

## Les étapes

### Ingress & Status Checks

La checklist se déroule en blocs qui s'enchaînent. On règle d'abord les trois panneaux audio, la ventilation, les commandes manuelles de pilotage et les circuits de télécommunications, puis on met en place le système de sécurité EDS, la fermeture de l'écoutille et l'éventuel changement d'azimut. Vient ensuite la mise en route des gyroscopes et la vérification des deux horizons artificiels FDAI : on aligne le GDC sur l'attitude du pas de tir, on décale volontairement les consignes pour voir les aiguilles réagir dans les deux sens, puis on revient à 162°, 90°, 0°. On contrôle ensuite que les chaînes pyrotechniques sont bien désarmées, on reconfigure les piles à combustible et on teste les cardans du moteur SPS (moteurs, trim, commande manuelle MTVC), puis on règle l'indicateur RSI et l'EMS. Enfin, le dernier tiers prépare le lancement : EDS réalimenté, armement des pyrotechniques (Pad Abort Enable), activation des propulseurs du module de service et configuration de leurs inverseurs automatiques.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|   | SUIT PWR - on (up) | 9 |  | Le tableau 9 est le panneau audio du commandant : l'inverseur SUIT sur POWER alimente la chaîne audio côté combinaison (micro et écouteurs du casque), sans quoi le commandant ne pourrait ni entendre ni parler une fois scaphandré. La checklist commence par les trois panneaux audio, parce que tout ce qui suit se fait en liaison avec la salle de contrôle et entre les trois sièges. |
|   | PWR - AUDIO/TONE | – |  | POWER sur AUDIO/TONE met le panneau sous tension dans sa position la plus complète : l'audio, plus les tonalités d'alarme, qui sont ainsi audibles dans le casque. Les manuels de pré-lancement règlent chaque panneau audio de la même manière. |
|   | CAB FAN 1 - on (up) | 2 |  | Le premier ventilateur de cabine (tableau 2) est mis en marche. Il brasse l'air de la cabine et, avec le refroidissement maximal de la cabine, il refroidit la structure intérieure du module de commande : le manuel Block II s'en sert comme puits de chaleur pendant la montée ; le manuel demande de s'assurer qu'on l'entend tourner. |
|   | CAB FAN 2 - on (up) | – |  | Le second ventilateur double le premier, par redondance. Les deux fonctionnent sur le courant alternatif et seront arrêtés un peu plus loin dans cette checklist. |
|   | FLOAT BAG 1 - VENT | 8 |  | Les trois ballons de flottaison servent à redresser la capsule après l'amerrissage si elle se retourne. Leurs inverseurs sont sur VENT et leurs disjoncteurs coupés, comme l'exige la procédure de sécurisation des pyrotechniques : aucun gonflage ne doit être possible avant la fin de la mission. On s'assure donc ici que le ballon 1 est dans son état de repos. |
|   | FLOAT BAG 2 - VENT | – |  | Même état de repos pour le ballon 2 : chaque ballon a son propre inverseur, on les contrôle un par un. |
|   | FLOAT BAG 3 - VENT | – |  | Même état de repos pour le ballon 3. |
|   | THC - neutral | 1 |  | Le contrôleur de translation (THC) possède un levier rotatif. En position neutre (verticale), il ne demande aucun transfert de commande et le CMC garde la conduite normale du vecteur de poussée du SPS. On part de cet état connu avant de configurer les commandes manuelles ; le levier sera tourné dans le sens horaire plus loin, pour tester la commande manuelle de la poussée vectorielle. |
|   | MAN ATT ROLL - RATE CMD | – |  | Les trois inverseurs MANUAL ATTITUDE définissent comment le manche de rotation (RHC) pilote chaque axe en mode SCS. En RATE CMD, l'inclinaison du manche fixe une vitesse de rotation : dès qu'on le lâche, les gyroscopes BMAG ramènent la vitesse à zéro, c'est le mode doux qui s'arrête tout seul. Le manuel de pré-lancement prescrit le roulis en RATE CMD pour le lancement. |
|   | MAN ATT PITCH - ACCEL CMD | – |  | En tangage, l'inverseur est sur ACCEL CMD : le manche commande directement une accélération angulaire, sans amortissement de vitesse, et la rotation continue après le lâcher si on ne la contre pas. C'est le réglage prescrit par le manuel de pré-lancement pour le tangage ; les manuels fournis n'expliquent pas pourquoi cet axe diffère des deux autres. |
|   | MAN ATT YAW - RATE CMD | – |  | Le lacet est en RATE CMD, comme le roulis : le vaisseau cesse de tourner dès que le manche est relâché. |
|   | SCS TVC PITCH - RATE CMD | – |  | Les inverseurs SCS TVC décident comment le SCS oriente la tuyère du moteur SPS : en AUTO, il maintient l'attitude mesurée par le gyroscope BMAG 1 ; en RATE CMD, la tuyère est pilotée par le manche de rotation à une vitesse proportionnelle à son inclinaison (MTVC). Ils sont placés sur RATE CMD au départ, comme dans le manuel de pré-lancement, et reviendront sur AUTO après le test des cardans qui utilise justement le mode manuel. |
|   | SCS TVC YAW - RATE CMD | – |  | Même réglage pour le lacet : la tuyère a deux axes de mouvement indépendants, chacun avec son inverseur. |
|   | dV CG - LM/CSM | – |  | L'inverseur ∆V CG ajuste les gains de la boucle de commande de poussée pour la masse et la position du centre de gravité du vaisseau : CSM seul, ou CSM avec LM. Apollo 8 n'emporte pas de véritable module lunaire mais un lest qui en simule la masse ; la position LM/CSM correspond donc bien au vaisseau tel qu'il décolle. |
|   | ELS AUTO - AUTO | – |  | L'ELS (Earth Landing System) gère la séquence de rentrée : largage du bouclier avant, parachutes. En AUTO, la séquence se déroulerait automatiquement d'après les capteurs ; MAN laisserait la main à l'équipage. L'inverseur LOGIC voisin reste sur OFF et protégé, comme dans la checklist de secours : tant que la logique n'est pas alimentée, rien ne se déclenche. |
|   | SUIT PWR - on (up) | 6 |  | Même mise sous tension audio sur le panneau 6, celui du pilote du module lunaire. |
|   | PWR - AUDIO/TONE | – |  | Le panneau 6 passe lui aussi en AUDIO/TONE : les tonalités d'alarme sont audibles dans son casque. |
|   | SPS GAUGING - AC1 | 4 |  | L'inverseur SPS GAUGING (tableau 4) alimente en alternatif la jauge de quantité d'ergols du moteur SPS : c'est elle qui permet de lire ce qui reste de carburant et d'oxydant. La feuille d'Apollo 8 le place sur AC1, comme la checklist de secours ; le manuel de pré-lancement d'Apollo 7 écrivait AC2. |
|   | GLY PUMPS - 1/AC1 (verify) | – |  | Le sélecteur ECS GLYCOL PUMPS choisit la pompe qui fait circuler le glycol du circuit de refroidissement primaire. Ce liquide emporte la chaleur de l'électronique et des combinaisons vers les radiateurs ou l'évaporateur, et il refroidit aussi la centrale inertielle (IMU). La position 1-AC1 fait tourner la pompe 1 sur le courant alternatif AC1 ; on vérifie qu'elle est bien dans cet état, car sans circulation l'électronique chauffe rapidement dans un vaisseau fermé. |
|   | VHF ANT - SM LEFT | 3 |  | Le sélecteur VHF ANT choisit l'antenne VHF du module de service ; la position SM LEFT, donnée par le manuel de pré-lancement, sélectionne l'antenne du côté gauche. C'est la liaison vocale VHF avec le sol qui l'utilise. |
|   | OXID FLOW VLV INCR - NORM | – |  | Dans le SPS, carburant et oxydant doivent se vider à la même vitesse. La vanne de débit d'oxydant permet de corriger un déséquilibre en augmentant (INCR) ou en diminuant (DECR) le débit d'oxydant. NORM signifie aucune correction : c'est l'état de départ, le déséquilibre éventuel se corrigera plus tard en vol. |
|   | MNA RSET - ctr | – |  | Les inverseurs RSET du tableau 3 servent à réarmer les protections d'un bus principal après une anomalie et à éteindre le voyant correspondant. Au centre, ils ne font rien : on vérifie que celui du bus A est au repos. |
|   | MNB RSET - ctr | – |  | Même vérification pour le bus principal B. |
|   | SPS He VLV A - AUTO | – |  | Les deux vannes d'hélium du SPS pressurisent les réservoirs d'ergols au moment de l'allumage. En AUTO, elles s'ouvriront d'elles-mêmes à ce moment ; en attendant, les deux témoins à bandes diagonales (barber pole) restent affichés. |
|   | SPS He VLV B - AUTO | – |  | Même réglage pour la seconde vanne : la pressurisation est assurée par deux vannes redondantes. |
|   | S BD ANT OMNI A - B | – |  | Le sélecteur OMNI choisit l'une des quatre antennes omnidirectionnelles de la bande S (A à D). Sur le pas de tir, on prend celle qui voit le mieux le sol ; la feuille d'Apollo 8 indique B. En vol, on passera sur C ou D selon l'azimut de lancement (profil d'Apollo 7 : D si l'azimut est inférieur à 96°, C sinon). |
|   | S BD ANT - OMNI | – |  | Le second inverseur d'antenne bande S est sur OMNI : on utilise une antenne omnidirectionnelle, qui émet dans toutes les directions et n'a pas à être pointée. L'autre position, HI GAIN, utilise la grande antenne directive, qu'il faudrait orienter vers la Terre. |
|   | VHF BCN - OFF | – |  | La balise radio VHF de récupération sert après l'amerrissage à guider les hélicoptères vers la capsule. Elle est éteinte, comme le demande la configuration de pré-lancement. |
|   | SCE PWR - NORM | – |  | SCE (Signal Conditioning Equipment) transforme les mesures des capteurs en signaux normalisés pour la télémétrie et les instruments. NORM est son alimentation normale, comme l'indique le manuel de pré-lancement. |
|   | AC1 RSET - ctr | – |  | Comme pour les bus principaux, l'inverseur AC1 RSET réarme la protection de la ligne alternative AC1 et éteint son voyant. Au centre, il est au repos. |
|   | AC2 RSET - ctr | – |  | Même vérification pour la ligne alternative AC2. |
|   | SUIT PWR - on (up) | 10 |  | Même mise sous tension audio sur le panneau 10, celui du pilote du module de commande. |
|   | PWR - AUDIO/TONE | – |  | Le panneau 10 est à son tour en AUDIO/TONE : les trois panneaux audio sont maintenant dans la même configuration. |
|   | PRPLNT DUMP - AUTO | 2 |  | Le commutateur PRPLNT de l'ABORT SYSTEM règle la vidange des ergols du module de commande lors d'un abandon : en DUMP AUTO, elle est automatique, de façon que le module ne se pose pas avec des réservoirs pleins de carburant et d'oxydant. On l'arme dès maintenant pour qu'il soit prêt dès les premiers instants du lancement. |
|   | C/W NORM - BOOST | – |  | Le premier inverseur du système d'alarmes (C/W) passe de NORM à BOOST, qui est la configuration du lancement. En BOOST, le bouton d'alarme générale de gauche est désactivé pour éviter de le confondre avec le voyant ABORT, qui s'allume tout près de lui. |
|   | MSN TIMER - START | – |  | On démarre le chronomètre de mission (MSN TIMER) du tableau 2. L'équipage de secours l'avait remis à zéro puis lancé (il compte vers le haut) ; ici, la ligne s'assure qu'il tourne. Il se vérifie ensuite par l'heure du CMC (V16 N65). |
|   | SUIT H2O ACCUM AUTO - 1 | – |  | Le commutateur H2O ACCUM du circuit des combinaisons gère l'accumulateur d'eau de ce circuit. Le manuel de pré-lancement le règle en deux temps, AUTO 1 puis ON 1 ; en AUTO sur le circuit 1, sa gestion est automatique et l'équipage n'a pas à surveiller le niveau. |
|   | SUIT COMPR dP ind - 0.7-0.9 psi | – |  | L'indicateur SUIT COMPR ∆P donne la différence de pression de part et d'autre du compresseur des combinaisons, donc le débit d'air qui circule dans les scaphandres. Une valeur de 0,7 à 0,9 psi (le manuel d'Apollo 7 citait 0,5 à 0,9 psi) confirme que le compresseur tourne et que l'air est renouvelé. |
|   | UP TLM CMD - NORM | 3 |  | Le décodeur de commandes montantes (UP TLM CMD) est mis en NORM, alimenté normalement. Il pourrait recevoir des ordres du sol, mais la liaison vers le CMC est bloquée à la ligne suivante. |
|   | UP TLM CM - BLOCK | 2 |  | UP TLM CM sur BLOCK empêche toute donnée venant du sol d'atteindre l'ordinateur de bord. Pendant le lancement, personne ne doit pouvoir modifier la mémoire du CMC depuis la Terre ; on débloque une fois en orbite. C'est la liaison de mise à jour de P27 (V70 à V73) ; sur ACCEPT, le voyant UPLINK ACTY s'allume quand des données arrivent. |
|   | PAD COM - OFF | 10 |  | Le panneau 10 porte, comme les autres, un interrupteur PAD COM, la liaison filaire avec le pas de tir. Elle est coupée ici. Aucune ligne ne la rétablit sur ce panneau dans la suite de la checklist ; seul le panneau 6 repasse en émission-réception. |
|   | cb EDS 1 - close (verify) | 8 |  | Trois disjoncteurs du tableau 8 alimentent l'EDS (Emergency Detection System), le système qui surveille le lanceur et peut déclencher un abandon. On vérifie que le premier est armé : un EDS sans alimentation ne pourrait pas protéger l'équipage. |
|   | cb EDS 2 - close (verify) | – |  | Même vérification pour le deuxième disjoncteur ; l'EDS est conçu en redondance. |
|   | cb EDS 3 - close (verify) | – |  | Même vérification pour le troisième disjoncteur : les trois doivent être armés pour que l'EDS dispose de toute sa redondance pendant le lancement. |
|   | EDS PWR - on (up) | 7 |  | Le sélecteur EDS POWER (tableau 7) alimente l'EDS ; sans lui, aucune des fonctions de détection n'opère. Le manuel de pré-lancement en fait le premier geste de la mise en route des gyroscopes. |
|   | EDS AUTO - on (up) | 2 |  | EDS AUTO valide la possibilité d'un abandon automatique : sans lui, l'EDS signalerait seulement les anomalies, en laissant à l'équipage le soin de décider. Ici, on le met pour contrôler le voyant d'abandon à la ligne suivante. |
|  GET −01:55:00 | ABORT lt oper - verify | 1 | X | Le voyant ABORT (tableau 1) est celui qui avertit l'équipage qu'un abandon est demandé. Le SC012 explique qu'il s'agit d'un voyant rouge à quatre ampoules, deux sur le système A et deux sur le système B pour la redondance. Il s'allume quand le centre de contrôle du lancement demande un abandon (sur le pas de tir ou pendant la montée) par radio, ou quand l'officier de sécurité envoie la commande d'armement de destruction. La commande de test est donc envoyée par le sol : le relais du système A est mis à 1 puis à 0 par commande montante. On vérifie que le voyant s'allume et s'éteint. |
|   | UP TLM CMD - OFF | – |  | Le décodeur de commandes montantes est coupé pour la suite ; les manuels fournis n'en donnent pas la raison. Il sera remis en NORM plus tard, à T-00:55:00. |
|   | S BD - OFF | 9 |  | À partir de cette ligne et jusqu'au retour en émission-réception, les liaisons radio du commandant sont coupées : la bande S d'abord, sur le panneau 9. |
|   | INTERCOM - OFF | – |  | L'interphone du commandant est coupé : il ne peut plus parler aux deux autres membres de l'équipage, ni les entendre. |
|   | VHF AM - OFF | – |  | La VHF est coupée sur le même panneau, ce qui achève d'isoler le poste du commandant. |
|   | PAD COM - OFF | 6 |  | La liaison avec le pas de tir est coupée sur le panneau 6, celui du pilote du module lunaire. Les trois lignes de communication sont donc muettes sur les panneaux 9 et 6 pendant l'intervalle qui suit. |
|  GET −01:40:00 | Actr handle - opr (click to close) | – |  | Les trois lignes qui suivent concernent le mécanisme de l'écoutille latérale. La première actionne la poignée (actuator handle) jusqu'au clic : c'est la fermeture. Le manuel de pré-lancement décrit la fermeture ainsi : verrou en position 1, puis clic sur le grand levier. La feuille donne un instant précis, T-01:40:00. |
|   | Gear box sel - UNLATCH | – |  | Le sélecteur de la boîte d'engrenages (gear box) est placé sur UNLATCH. Les manuels fournis ne documentent pas ce sélecteur ; l'interprétation la plus plausible est qu'il règle le sens dans lequel la poignée agit, ici déverrouillage, pour que l'écoutille puisse être rouverte au besoin. |
|   | Actr handle sel - U (unlatch) | – |  | Le sélecteur de la poignée est mis sur U (unlatch). Comme la ligne précédente, il n'est pas documenté dans les manuels ; la feuille répète à la fin du bloc de sécurité du lancement qu'il doit rester sur U (voir plus loin). |
|  GET −01:35:00 | Change Launch Azimuth (FAIL to change if necessary) | DSKY |  | Cette ligne appelle un sous-groupe de la feuille « Change Launch Azimuth » : V78 E (accepté seulement pendant P02, sinon OPR ERR) affiche l'azimut de lancement enregistré (V06 N29, en centièmes de degré), V21 E permet de charger la nouvelle valeur, PRO la valide, puis on fait un alignement du GDC sur l'IMU. Après PRO, le CMC réoriente l'IMU vers le nouvel azimut : P02 repasse par un nivellement de 320 secondes avant de reprendre le gyrocompassage. L'azimut détermine l'orientation de la plate-forme sur le pas de tir, donc les angles qu'affichent ensuite les FDAI. Le libellé « FAIL to change if necessary » semble signifier qu'on n'exécute ce groupe que si l'azimut doit changer ; la feuille ne le détaille pas. |
|   | CAB FAN 1 - OFF | 2 |  | Le ventilateur 1 est arrêté. Les manuels fournis n'expliquent pas pourquoi on arrête les ventilateurs après les avoir utilisés pour refroidir la structure de la cabine ; la cabine reste ventilée par les circuits des combinaisons. |
|   | CAB FAN 2 - OFF | – |  | Le ventilateur 2 est arrêté lui aussi : la cabine n'est plus ventilée que par le circuit des combinaisons. |
|  GET −01:21:00 | INTERCOM - T/R | 9 |  | Les liaisons du commandant repassent en émission-réception (T/R) : l'interphone d'abord, qui permet de parler aux deux autres membres d'équipage. Les positions possibles de ces inverseurs sont OFF, réception seule, ou émission-réception ; en T/R, le commandant peut parler et entendre sur la liaison. |
|   | VHF AM - T/R | – |  | La VHF est remise en T/R : c'est le canal vocal VHF avec le sol et avec les moyens de récupération. |
|   | S BD - T/R | – |  | La bande S est remise en T/R : c'est la liaison principale avec le centre de contrôle pendant le vol. |
|   | PAD COM - T/R | 6 |  | Le pad com du panneau 6 repasse en émission-réception, ce qui rétablit la liaison filaire avec la tour de lancement pour les dernières vérifications. |
|   | EDS PWR - OFF | 7 |  | L'EDS est mis hors tension (tableau 7). La checklist le remettra sous tension plus loin, à T-00:44:00. Les manuels ne donnent pas la raison de cette coupure ; une explication plausible est que les essais gyroscopiques et d'attitude qui suivent ne doivent pas risquer de produire un signal d'abandon parasite. |
|   | EDS AUTO - OFF (verify) | 2 |  | EDS AUTO est vérifié sur OFF : aucun abandon automatique ne peut se déclencher pendant les vérifications de guidage qui suivent. |
|   | 2 ENG OUT sw - AUTO (verify) | – |  | L'inverseur 2 ENG OUT concerne l'abandon sur perte de deux moteurs : placé sur AUTO, il est prêt à déclencher l'abandon automatique quand l'EDS sera réalimenté. On vérifie seulement la position, car l'EDS n'est pas sous tension à cet instant. |
|   | LV RATES sw - AUTO (verify) | – |  | LV RATES sur AUTO prépare l'abandon automatique sur vitesses de rotation excessives du lanceur, détectées par les gyroscopes de la fusée. Comme les deux lignes précédentes, c'est une vérification de position : le circuit n'est actif que lorsque l'EDS est alimenté. |
|   | a/Pc ind - 0 | 1 |  | L'indicateur double LV α / SPS Pc affiche l'angle d'attaque du lanceur (α) quand l'inverseur est sur α. Le zéro attendu au sol confirme que la mesure est à l'origine et que la chaîne de mesure ne dérive pas. En vol, l'aiguille s'écartera si la fusée prend de l'incidence, ce qui aide à juger de la charge aérodynamique. |
|  GET −01:13:00 | UP TLM IU - BLOCK | 2 |  | Le commutateur UP TLM IU est sur BLOCK : aucune donnée du sol ne doit être relayée au lanceur. Dans NASSP, ce commutateur n'a pas d'effet sur le vol, mais la configuration reste celle du vol réel. |
|   | C/W NORM - NORM | – |  | Le système d'alarmes (C/W) repasse de BOOST à NORM. En BOOST, le bouton d'alarme de gauche est désactivé ; pour les essais de guidage qui suivent, on retrouve le fonctionnement complet, de sorte qu'une anomalie soit signalée normalement. |
|   | BMAG TEMP lt (both) - out | – |  | Les deux témoins BMAG TEMP s'allument quand la température d'un gyroscope est hors plage. Éteints, ils montrent que le chauffage (WARM UP) fait plus tôt a fini son travail : les gyroscopes sont à leur température de fonctionnement et on peut les mettre en rotation. |
|   | FDAI/GPI POWER - OFF | 7 |  | Le sélecteur FDAI/GPI POWER (tableau 7) alimente les deux horizons artificiels FDAI et les indicateurs de position des cardans du SPS. On le coupe pour repartir d'un état propre : les FDAI seront remis sous tension après le démarrage des gyroscopes, comme dans le manuel de pré-lancement. |
|   | SCS ELEC PWR - GDC/ECA | – |  | Le sélecteur SCS ELECTRONICS POWER sur GDC/ECA alimente le coupleur de données de gyroscopes (GDC), qui fournit les attitudes au SCS, ainsi que l'électronique ECA qui traduit les ordres du manche en commandes de propulseurs. Sans elle, le SCS est muet. |
|   | BMAG PWR 1 - ON | – |  | Le premier BMAG est mis en marche. Les BMAG sont des gyroscopes d'amortissement de vitesse : ils mesurent les vitesses de rotation et servent de référence au SCS. Le manuel demande d'attendre vingt secondes après cette mise en marche, le temps que les rotors atteignent leur vitesse. |
|   | BMAG PWR 2 - ON | – |  | Le second BMAG est mis en marche. Le manuel de pré-lancement les met en rotation ensemble, puis demande d'attendre vingt secondes avant de remettre le FDAI sous tension. |
|   | FDAI/GPI POWER - BOTH | 7 |  | Le FDAI/GPI POWER passe sur BOTH : les deux sources d'alimentation sont connectées et les deux horizons artificiels, ainsi que les indicateurs de cardans, s'allument. Le manuel de pré-lancement place cette ligne après l'attente de vingt secondes des gyroscopes. |
|   | C/W NORM - ACK | 2 |  | Le premier inverseur du C/W passe en ACK. Comme le dit le manuel de pré-lancement, ce réglage inhibe les voyants d'état afin d'éviter l'éblouissement dans la cabine pendant les essais. |
|   | FDAI SEL - 1 | 1 |  | Début de la vérification des deux horizons artificiels FDAI. L'enchaînement est le suivant : on aligne le gyroscope du GDC sur des angles donnés (162°, 90°, 0°) avec la touche GDC ALIGN, on contrôle que les aiguilles d'erreur sont à zéro, puis on décale les molettes de consigne de quelques degrés pour vérifier que les aiguilles se déplacent dans le bon sens. La même série est faite sur le FDAI 2, puis de nouveau sur le FDAI 1. La ligne présente choisit d'abord le FDAI 1 (SELECT sur 1). |
|   | FDAI SOURCE - ATT SET | – |  | Le sélecteur FDAI SOURCE choisit ce que montrent les aiguilles d'erreur. Sur ATT SET, elles indiquent l'écart entre l'attitude de référence et les valeurs réglées à la main sur les molettes ; sur CMC, ce sont les erreurs calculées par l'ordinateur de guidage. On commence par ATT SET, car c'est le seul mode où l'on contrôle les consignes à la main. |
|   | ATT SET ROLL tw - 162 deg | – |  | Les trois molettes ATT SET (tableau 1) contiennent l'attitude de référence. Le roulis est réglé à 162° ; cette valeur dépend de l'azimut de lancement (le manuel de pré-lancement renvoie à une table) et c'est celle que donne la feuille d'Apollo 8. |
|   | ATT SET PITCH tw - 90 deg | – |  | Le tangage est réglé à 90° : au pas de tir, la fusée est verticale. |
|   | ATT SET YAW tw - 0 deg | – |  | Le lacet est réglé à 0°, en cohérence avec l'orientation de la plate-forme sur le pas de tir. |
|   | GDC ALIGN pb - push | – |  | Le bouton GDC ALIGN fait coïncider l'attitude du GDC (donc les sphères des FDAI qu'il alimente) avec les valeurs des trois molettes. On vient de régler les molettes sur l'attitude du pas de tir : le GDC prend cette attitude. |
|   | FDAI 1 - err null | – |  | Les aiguilles d'erreur doivent être au centre : puisque la consigne et l'attitude du GDC sont les mêmes, l'écart est nul. C'est la première preuve que l'alignement et l'affichage fonctionnent. |
|   | ATT SET ROLL tw - 168 deg | – |  | On décale volontairement la consigne de roulis à 168°, soit 6° d'écart, pour vérifier que l'aiguille de roulis réagit. |
|   | ATT SET PITCH tw - 81 deg | – |  | Le tangage passe à 81°, soit 9° d'écart. |
|   | ATT SET YAW tw - 355 deg | – |  | Le lacet passe à 355°, soit 5° d'écart. Les trois décalages (6°, 9° et 5°) sont choisis pour dépasser l'échelle des aiguilles, qui est de l'ordre de 5° à pleine échelle avec les réglages d'échelle du manuel : les aiguilles doivent donc être en butée. |
|   | FDAI 1 - full scale err (verify) | – |  | Les trois aiguilles d'erreur du FDAI 1 doivent être en butée : un décalage supérieur à l'échelle les fait saturer. Cela prouve que les aiguilles répondent bien à un écart important. |
|   | R right, P up, Y right | – |  | Le sens de déviation est vérifié : roulis à droite, tangage vers le haut, lacet à droite. Une aiguille inversée serait un défaut de câblage ou d'affichage, qu'on ne veut pas découvrir en vol. |
|   | FDAI SEL - 2 | – |  | On bascule le sélecteur sur le FDAI 2 pour répéter la vérification sur le second instrument. |
|   | FDAI 2 - ind same as FDAI 1 (verify) | – |  | Le FDAI 2 doit montrer la même chose que le FDAI 1 : les deux instruments doivent être cohérents entre eux. |
|   | GDC ALIGN pb - push | – |  | Impulsion sur GDC ALIGN : cette fois, le calage porte sur le FDAI 2, qui se cale sur les molettes, toujours à 168°, 81° et 355°. |
|   | FDAI 2 - err null | – |  | Les aiguilles d'erreur du FDAI 2 doivent être à zéro : la consigne et le GDC sont maintenant identiques. |
|   | ATT SET ROLL tw - 162 deg | – |  | On remet le roulis à 162°, la valeur de référence du pas de tir. |
|   | ATT SET PITCH tw - 90 deg | – |  | Le tangage est remis à 90°. |
|   | ATT SET YAW tw - 0 deg | – |  | Le lacet est remis à 0°. L'écart avec le GDC, qui reste calé à 168°, 81°, 355°, est maintenant de signe opposé à celui de la première série. |
|   | FDAI 2 - full scale err (verify) | – |  | Les aiguilles du FDAI 2 doivent être en butée, comme pour le FDAI 1 : les écarts de 6°, 9° et 5° dépassent l'échelle. |
|   | R left, P down, Y left | – |  | Les sens de déviation sont à l'opposé de la première série : roulis à gauche, tangage vers le bas, lacet à gauche. C'est normal puisque l'écart est de signe opposé ; on vérifie ainsi les deux sens de chaque aiguille du FDAI 2. |
|   | FDAI SEL - 1 | – |  | On revient au FDAI 1 pour la vérification finale. |
|   | FDAI 1 - ind same as FDAI 2 (verify) | – |  | Le FDAI 1 doit maintenant montrer la même indication que le FDAI 2, puisque les deux sont commandés par le GDC. |
|   | GDC ALIGN pb - push | – |  | Dernière impulsion sur GDC ALIGN, avec les molettes revenues sur 162°, 90° et 0° : le GDC reprend l'attitude de référence du pas de tir et les deux sphères la montrent. |
|   | FDAI 1 - total att (verify) | – |  | Le FDAI 1 doit indiquer l'attitude totale de la plate-forme (la sphère elle-même) et non plus un écart : c'est la fin de la vérification des aiguilles et le retour à la configuration normale. |
|   | R 162 deg, P 90 deg, Y 0 deg | – |  | La sphère doit lire 162° de roulis, 90° de tangage et 0° de lacet : l'attitude du pas de tir, celle que le vaisseau a au décollage. |
|   | SECS PYRO ARM A - SAFE (verify) | 8 |  | Les vérifications qui suivent portent sur les chaînes pyrotechniques du SECS (Sequential Events Control System). Chaque charge a deux barrières en série : un inverseur LOGIC, qui alimente le séquenceur, et un inverseur PYRO ARM, qui envoie la tension aux initiateurs. Tant que les deux ne sont pas actifs, rien ne peut partir. Ici, PYRO ARM A doit être sur SAFE : aucun courant n'arrive aux charges de la voie A. |
|   | SECS PYRO ARM B - SAFE (verify) | – |  | Même vérification pour la voie B : les deux voies de redondance sont sur SAFE. |
|   | SECS LOGIC 1 - OFF (verify) | – |  | La logique 1 est sur OFF : c'est la deuxième barrière. Avec les inverseurs ARM déjà sur SAFE, il y a deux protections indépendantes contre un départ accidentel. |
|   | SECS LOGIC 2 - OFF (verify) | – |  | Même vérification pour la logique 2. Ces quatre inverseurs ne seront armés que beaucoup plus loin, au moment de l'activation de l'abandon sur le pas de tir. |
|   | FC MNA 1 - 1 | 3 |  | Début du test des cardans du SPS. On configure d'abord l'alimentation. Chacune des trois piles à combustible peut alimenter l'un ou l'autre des deux bus principaux. La pile 1 est connectée au bus A ; les bus seront ainsi alimentés par plusieurs piles, de façon que les moteurs de cardans, gros consommateurs, ne fassent pas chuter la tension (interprétation). |
|   | FC MNA 2 - 2 | – |  | La pile 2 est également connectée au bus A. |
|   | FC MNA 3 - OFF | – |  | La pile 3 est déconnectée du bus A. |
|   | FC MNA 1 & 2 tb - gray, 3 tb - bp | – |  | Les témoins confirment la configuration : les piles 1 et 2 sont connectées (gris), la pile 3 est déconnectée (bande diagonale). |
|   | FC MNB 1 - OFF | – |  | Côté bus B, la pile 1 n'est pas connectée. |
|   | FC MNB 2 - 2 | – |  | La pile 2 est connectée au bus B : elle alimente donc les deux bus, c'est le pont entre eux. |
|   | FC MNB 3 - 3 | – |  | La pile 3 est connectée au bus B. Chaque bus est maintenant alimenté par deux piles, dont la pile 2 commune aux deux. |
|   | FC MNB 1 tb - bp, 2 & 3 tb - gray | – |  | Les témoins confirment : la pile 1 est déconnectée du bus B, les piles 2 et 3 y sont connectées. |
|   | MN BUS TIE BAT A/C - on (up) | 5 |  | L'inverseur MAIN BUS TIE BAT A/C (tableau 5) relie les batteries d'entrée A et C au bus principal A. Le Block II explique le principe : avant le lancement les inverseurs sont sur AUTO, ce qui connecte automatiquement les batteries aux bus principaux en cas d'abandon sur le pas de tir ; juste avant le décollage, on les place à la main sur BAT A/C et BAT B/C pour que les batteries soient reliées aux bus. Elles prennent alors le relais sans coupure si une pile faiblit pendant la montée ou un abandon. Elles seront remises sur OFF après la purge du RCS, sous les parachutes. Voir EPS.md pour la gestion des batteries. |
|   | MN BUS TIE BAT B/C - on (up) | – |  | Même liaison pour le bus B avec les batteries B et C. |
|   | SCS TVC PITCH - RATE CMD | 1 |  | Les inverseurs SCS TVC sont sur RATE CMD : la tuyère du SPS va être pilotée par le manche de rotation pendant le test. C'est la configuration de départ du manuel, répétée ici avant de commencer. |
|   | SCS TVC YAW - RATE CMD | – |  | Même réglage pour le lacet. |
|   | TVC SERVO PWR 1 - AC1/MNA | 7 |  | Les servomoteurs de poussée vectorielle (TVC SERVO POWER) sont alimentés ; la voie 1 sur AC1 et le bus A. Ils reçoivent les ordres du SCS et pilotent les actionneurs de cardan : sans eux, la tuyère ne peut pas bouger. |
|   | TVC SERVO PWR 2 - AC2/MNB | – |  | Même mise sous tension pour la voie 2, par AC2 et le bus B. |
|   | LV IND/GPI sw - GPI (verify) | 1 |  | L'inverseur de l'indicateur du lanceur est sur GPI : les huit jauges du tableau 1 montrent alors les positions de cardan du SPS, en tangage et en lacet, au lieu des pressions des réservoirs du lanceur. On vérifie qu'il est dans ce mode pour pouvoir lire le test. |
|   | GMBL MOT P1 - START | – |  | Chaque axe du SPS a deux moteurs électriques redondants, qui entraînent l'actionneur de cardan. P1 est le moteur de tangage n° 1 ; on le démarre pour que la tuyère puisse bouger quand on la commande dans les lignes qui suivent. En vol, les moteurs seront démarrés vers T+05:00 (profil d'Apollo 7). |
|   | GMBL MOT Y1 - START | – |  | Même démarrage pour le moteur de lacet n° 1. |
|   | Confirm trim cont on GPI inds | – |  | Les molettes de trim SPS GMBL (tangage et lacet) commandent un angle de cardan. On vérifie que les indicateurs GPI réagissent à la rotation de la molette : c'est la preuve que la chaîne commande, moteur, actionneur et capteur de position fonctionne. |
|   | SPS GMBL PITCH tw - - | – |  | La molette de tangage est tournée vers le négatif : l'indicateur de tangage doit se déplacer dans le même sens. |
|   | SPS GMBL PITCH tw - + | – |  | Puis vers le positif : l'indicateur doit aller dans le sens opposé, ce qui contrôle les deux sens de débattement. |
|   | SPS GMBL PITCH tw - 0 | – |  | Retour au zéro : la tuyère revient dans l'axe et l'indicateur au centre. |
|   | SPS GMBL YAW tw - - | – |  | Même test en lacet, côté négatif. |
|   | SPS GMBL YAW tw - + | – |  | Côté positif. |
|   | SPS GMBL YAW tw - 0 | – |  | Retour au zéro en lacet. |
|   | RHC - perform MTVC check | – | X | On contrôle la commande manuelle de la poussée vectorielle (MTVC) : le manche de rotation (RHC) incline la tuyère à une vitesse proportionnelle à sa déviation, avec SCS TVC sur RATE CMD. Les indicateurs de cardan doivent bouger quand on déplace le manche et s'arrêter quand on le relâche. C'est la capacité de l'équipage à corriger à la main la direction de poussée si l'automatisme est défaillant. |
|   | SCS TVC PITCH - AUTO | – |  | Après l'essai manuel, le tangage du SCS TVC repasse en AUTO : en vol, la tuyère sera pilotée automatiquement à partir de l'attitude mesurée par le gyroscope BMAG 1. |
|   | SCS TVC YAW - AUTO | – |  | Même retour en AUTO pour le lacet. |
|   | GMBL MOT P2 - START | – |  | On démarre à présent les moteurs de cardan de la deuxième voie (tangage 2). La feuille ne coupe pas la première voie auparavant : les deux voies tournent donc ensemble, ce qui est la configuration de vol. |
|   | GMBL MOT Y2 - START | – |  | Même démarrage pour le moteur de lacet 2. |
|   | THC - CW | – |  | Le levier rotatif du THC est tourné dans le sens horaire (CW). D'après la documentation technique, c'est la seconde manière d'engager la commande manuelle de poussée vectorielle ; elle fait passer automatiquement le SCS TVC de AUTO à RATE CMD. Cela explique sans doute que les deux inverseurs aient été remis sur AUTO juste avant. |
|   | Confirm trim cont on GPI inds | – |  | Comme pour la première voie, on vérifie que les indicateurs GPI réagissent à la molette de trim. |
|   | SPS GMBL PITCH tw - - | – |  | Test du tangage côté négatif, cette fois avec les deux voies de moteurs en service. |
|   | SPS GMBL PITCH tw - + | – |  | Test du tangage côté positif. |
|   | SPS GMBL PITCH tw - 0 | – |  | Retour au zéro. |
|   | SPS GMBL YAW tw - - | – |  | Test du lacet côté négatif. |
|   | SPS GMBL YAW tw - + | – |  | Test du lacet côté positif. |
|   | SPS GMBL YAW tw - 0 | – |  | Retour au zéro en lacet. |
|   | RHC - perform MTVC check | – |  | Nouveau contrôle MTVC avec le manche de rotation : d'après la documentation, il est cette fois engagé par le levier THC et non par le réglage des inverseurs. Les indicateurs de cardan doivent bouger quand on déplace le manche, et s'arrêter quand on le relâche. |
|   | GMBL MOT P2 - OFF | – |  | Le moteur de tangage de la voie 2 est arrêté ; la voie 1 continue de tourner. |
|   | GMBL MOT Y2 - OFF | – |  | Le moteur de lacet de la voie 2 est arrêté. |
|   | Verify no MTVC | – | X | On vérifie qu'aucune commande MTVC n'est plus engagée ; la feuille ne précise pas comment (voir remarques en fin de page). |
|   | THC - Neutral | – |  | Le levier THC revient au neutre : la commande manuelle de poussée vectorielle est désengagée, le CMC reprend la main sur la tuyère. |
|   | SPS GMBL PITCH tw - -1.61 deg | – |  | On règle la molette de trim de tangage du SPS à -1,61°. Le Block II explique le rôle de ces molettes : elles préréglent la position des cardans du moteur SPS avant une poussée, pour que la poussée passe par le centre de gravité et pour réduire le transitoire (accélérations en quadrature). C'est utile avant une poussée SCS, ou avant une poussée CMC si le SCS doit servir de secours après l'allumage. La valeur de -1,61° correspond à la configuration d'Apollo 8 ; sa source n'est pas donnée. |
|   | SPS GMBL YAW tw - +1.33 deg | – |  | Le trim de lacet est réglé à +1,33°, pour la même raison : amener la tuyère dans la direction qui passe par le centre de gravité. |
|   | GMBL MOT P1 - OFF | – |  | Le moteur de tangage de la voie 1 est arrêté : la tuyère reste à la position de trim qu'on vient de régler. |
|   | GMBL MOT Y1 - OFF | – |  | Le moteur de lacet de la voie 1 est arrêté. Les quatre moteurs sont à l'arrêt ; ils seront redémarrés en vol, vers T+05:00 d'après le profil d'Apollo 7. |
|   | RHC PWR NORM 2 - AC/DC | – |  | L'inverseur NORMAL 2 de ROT CONTR PWR est mis sur AC/DC : cette voie alimente le manche de rotation en fonctionnement normal. La checklist de secours avait réglé les deux voies ; la feuille ne cite ici que la voie 2, et les manuels ne disent pas pourquoi. |
|   | MN BUS TIE BAT A/C - OFF | 5 |  | On remet l'inverseur batteries/bus A sur OFF : les batteries ne soutiennent plus le bus pendant le test, qui est terminé. |
|   | MN BUS TIE BAT A/C - AUTO (ctr) | – |  | Puis AUTO : les batteries se connecteront automatiquement au bus si l'alimentation par les piles à combustible faiblit, ce qui est utile pendant la montée, quand toute chute de tension est critique. |
|   | MN BUS TIE BAT B/C - OFF | – |  | Même remise à OFF pour la liaison du bus B. |
|   | MN BUS TIE BAT B/C - AUTO (ctr) | – |  | Même passage en AUTO pour le bus B. |
|   | TVC SERVO PWR 1 - OFF | 7 |  | Le servomoteur de poussée vectorielle de la voie 1 est coupé : il n'est pas nécessaire pendant la montée et sera réalimenté avant l'utilisation du SPS. |
|   | TVC SERVO PWR 2 - OFF | – |  | Même coupure pour la voie 2. |
|   | LV IND/GPI sw - SII/SIVB | 1 |  | Les huit jauges du tableau 1 repassent sur les pressions des réservoirs du lanceur (S-II et S-IVB), que l'équipage surveille en montée. L'état des cardans n'est plus l'information utile maintenant que le test est fini. |
|   | FDAI SEL - 1/2 | – |  | Le sélecteur FDAI SELECT passe sur 1/2 : les deux horizons sont actifs, ce qui est le réglage de vol. |
|   | FDAI SOURCE - CMC | – |  | Les aiguilles d'erreur sont de nouveau pilotées par le CMC. C'est la configuration normale du lancement : en montée, P11 fait calculer par le CMC les erreurs d'attitude et les affiche sur les aiguilles du FDAI. |
|   | FDAI 1 - total att (verify) | – |  | Le FDAI 1 montre maintenant l'attitude totale, telle que la donne la plate-forme inertielle. |
|   | R 162 deg, P 90 deg, Y 0 deg | – |  | La sphère doit encore lire 162°, 90° et 0° : la plate-forme inertielle du CMC et le GDC sont d'accord, ce qui confirme que tout est aligné sur l'attitude du pas de tir. |
|   | EMS ROLL - on (up) | – |  | Début du réglage de l'indicateur de stabilité en roulis (RSI) de l'EMS. À la rentrée, cette aiguille sert à orienter le roulis pour allonger ou raccourcir le vol plané. Comme tout instrument gyroscopique, il n'est fiable que s'il est correctement initialisé. L'enchaînement est : on allume le RSI, on cale son aiguille avec la molette de lacet, puis on valide avec GDC ALIGN. Ici, EMS ROLL est mis sur ON. |
|   | GDC ALIGN pb - push & hold | – |  | On maintient le bouton GDC ALIGN enfoncé. D'après la documentation, c'est la molette de lacet qui permet de régler la position initiale de l'aiguille du RSI : tant que le bouton est maintenu, la molette agit sur l'aiguille. |
|   | ATT SET YAW tw - adj thru 45 deg angle | – |  | On tourne la molette de lacet en passant par 45° : l'aiguille du RSI doit suivre ce mouvement. |
|   | observe RSI tracks 45 deg | – |  | On vérifie que l'aiguille suit bien le réglage de 45° : le RSI est en bon état. |
|   | then adj until RSI points up | – |  | On continue jusqu'à ce que l'aiguille pointe vers le haut : c'est le réglage de référence de la feuille, qui correspond sans doute au réglage nominal décrit dans la documentation (l'aiguille y désigne le sol quand la capsule rentre tête en bas). Rappel : les voyants du RSI ne sont valables que pour une rentrée de retour lunaire, ce qui est le cas d'Apollo 8. |
|   | GDC ALIGN pb - rel | – |  | On relâche GDC ALIGN : le GDC garde la position réglée, donc le RSI aussi. |
|   | EMS ROLL - OFF | – |  | L'interrupteur EMS ROLL est coupé : le RSI n'est pas nécessaire pendant le lancement et le réglage est terminé. |
|   | FDAI SEL - 1 | – |  | On rétablit maintenant l'alignement du GDC sur l'IMU, déréglé par les manipulations du RSI. L'enchaînement est le même que pour le changement d'azimut : on prend l'attitude de l'IMU comme consigne, on l'applique aux molettes, on repasse sur le GDC et on valide. On choisit d'abord le FDAI 1. |
|   | FDAI SOURCE - ATT SET | – |  | Les aiguilles d'erreur sont de nouveau pilotées par les molettes (ATT SET). |
|   | ATT SET - IMU | – |  | L'inverseur ATT SET passe sur IMU : l'écart affiché est maintenant la différence entre les molettes et l'attitude de la plate-forme inertielle. |
|   | ATT SET tw (3) null FDAI errors | – |  | On règle les trois molettes pour ramener les trois aiguilles d'erreur à zéro : les molettes lisent alors exactement les angles de l'IMU. |
|   | ATT SET - GDC | – |  | L'inverseur ATT SET repasse sur GDC : la consigne est maintenant comparée au GDC. |
|   | GDC ALIGN pb - push | – |  | Impulsion sur GDC ALIGN : le GDC prend les angles de l'IMU, qui sont ceux des molettes. |
|   | FDAI SOURCE - CMC | – |  | Les aiguilles reviennent sous le contrôle du CMC, pour le lancement. |
|   | FDAI SEL - 1/2 | – |  | Les deux horizons sont de nouveau sélectionnés (1/2). |
|   | EMS MODE - STBY (verify) | – |  | Début de la préparation de l'EMS (Entry Monitor System) pour le lancement. C'est un instrument de contrôle de la rentrée et des poussées du SPS, dont le compteur ∆V affiche la vitesse restante à gagner en pieds par seconde. L'enchaînement : on vérifie le mode STBY, on choisit la fonction de réglage, on charge la valeur de départ, puis on repasse sur la fonction de mesure. |
|   | EMS FUNC - dV SET | – |  | La fonction de l'EMS est placée sur dV SET, qui permet de charger une valeur initiale dans le compteur. |
|   | Set dV ind - 6999.9 fps | – |  | On règle le compteur sur 6999,9 pieds par seconde. Les manuels fournis ne donnent pas la raison de ce chiffre. |
|   | EMS FUNC - dV | – |  | La fonction repasse sur dV : le compteur est prêt à suivre l'accélération mesurée. |
|  GET −00:55:00 | C/W NORM - BOOST | 2 |  | Le C/W repasse en BOOST, la configuration du lancement, à T-00:55:00. Le bouton d'alarme de gauche est ainsi désactivé pour qu'on ne le confonde pas avec le voyant d'abandon. |
|   | UP TLM CMD - NORM | 3 |  | Le décodeur de commandes montantes repasse en NORM, mais le CM reste sur BLOCK : il est prêt à recevoir des ordres dès que l'équipage débloquera la liaison en orbite. |
|  GET −00:44:00 | EDS PWR - on (up) | 7 |  | À T-00:44:00, l'EDS est remis sous tension. C'est le début du bloc Pad Abort Enable, qui prépare l'abandon depuis le pas de tir : si la fusée présente un danger avant le décollage ou dans les tout premiers instants, l'EDS et la tour de sauvetage doivent pouvoir éloigner le module de commande. Il faut pour cela l'EDS alimenté, la logique des propulseurs du module de commande, puis les chaînes pyrotechniques armées. |
|   | Gear box sel - LATCH | Side Hatch |  | Le sélecteur de la boîte d'engrenages de l'écoutille latérale est placé sur LATCH, le verrouillage : lors d'un abandon, l'écoutille doit rester fermée. Comme les lignes d'écoutille précédentes, ce sélecteur n'est pas documenté dans les manuels fournis ; c'est une interprétation. |
|   | Actr handle sel - U (unlatch) (verify) | – |  | On vérifie que le sélecteur de la poignée reste sur U ; la feuille ne précise pas le rôle de cette position dans le dispositif de verrouillage. |
|   | CM RCS LOGIC - on (up) | 1 |  | La logique des propulseurs du module de commande (CM RCS LOGIC) est alimentée. Elle est nécessaire dès qu'un abandon sépare le module de commande du module de service, pour que le CM puisse se stabiliser et s'orienter à la descente. |
|   | cb SECS ARM A BAT A - close | 8 |  | On arme le disjoncteur d'armement pyrotechnique de la voie A, alimenté par la batterie A. L'armement des charges est une opération en deux temps : d'abord les disjoncteurs, puis les inverseurs, qui sont les dernières barrières. |
|   | cb SECS ARM B BAT B - close | – |  | Même armement pour la voie B, alimenté par la batterie B. |
|   | cb SECS LOGIC A BAT A - close | – |  | On arme le disjoncteur de logique du séquenceur voie A : c'est elle qui permet au séquenceur de commander les charges. |
|   | cb SECS LOGIC B BAT B - close | – |  | Même armement de la logique pour la voie B. |
|   | SECS LOGIC 1 - on (up) | – |  | L'inverseur SECS LOGIC 1 passe sur ON : le séquenceur de la voie 1 est alimenté et capable de commander des événements pyrotechniques lors d'un abandon. |
|   | SECS LOGIC 2 - on (up) | – |  | Même mise sous tension pour la logique 2. |
|   | SECS PYRO ARM A - on (up) | – |  | L'inverseur PYRO ARM A passe sur ON : la tension est appliquée aux initiateurs de la voie A. Les charges ne partent pas pour autant ; il faut encore que le séquenceur les commande. Une charge est désormais à un ordre de partir. |
|   | SECS PYRO ARM B - on (up) | – |  | Même armement pour la voie B. Les deux voies sont prêtes, ce qui conclut le bloc Pad Abort Enable. |
|  GET −00:28:00 | H2 FANS 1 - off (ctr) | 2 |  | Les ventilateurs de brassage des réservoirs cryogéniques d'hydrogène sont arrêtés (position centrale) à T-00:28:00. Le manuel de pré-lancement les met en AUTO ; ici, la feuille les coupe. Les manuels ne donnent pas la raison ; les ventilateurs apportent de la chaleur aux réservoirs, ce qui en élève la pression. |
|   | H2 FANS 2 - off (ctr) | – |  | Même arrêt pour le second ventilateur d'hydrogène. |
|   | O2 FANS 1 - off (ctr) | – |  | Les ventilateurs d'oxygène sont arrêtés pour la même raison. |
|   | O2 FANS 2 - off (ctr) | – |  | Même arrêt pour le second ventilateur d'oxygène. |
|  GET −00:25:00 | SM RCS HELIUM 1 A - OPEN | – |  | À T-00:25:00, on active les propulseurs du module de service (SM RCS), qui ne fonctionnent qu'une fois la séparation faite avec le dernier étage de la fusée, et qui serviront ensuite à manœuvrer. Les quatre groupes de propulseurs (A à D) ont chacun un réservoir d'hélium qui pousse les ergols vers les moteurs ; on commence par ouvrir les vannes d'hélium. Ici, la vanne d'hélium n° 1 du groupe A. |
|   | SM RCS HELIUM 1 B - OPEN | – |  | Vanne d'hélium n° 1 du groupe B. |
|   | SM RCS HELIUM 1 C - OPEN | – |  | Vanne d'hélium n° 1 du groupe C. |
|   | SM RCS HELIUM 1 D - OPEN | – |  | Vanne d'hélium n° 1 du groupe D. |
|   | SM RCS He 1 tb (4) - gray | – |  | Les quatre témoins correspondants doivent être gris, signe que les vannes sont ouvertes. |
|   | SM RCS HELIUM 2 A - OPEN | – |  | On ouvre maintenant les vannes d'hélium n° 2 : chaque groupe a deux vannes, redondantes l'une de l'autre. Groupe A. |
|   | SM RCS HELIUM 2 B - OPEN | – |  | Vanne d'hélium n° 2 du groupe B. |
|   | SM RCS HELIUM 2 C - OPEN | – |  | Vanne d'hélium n° 2 du groupe C. |
|   | SM RCS HELIUM 2 D - OPEN | – |  | Vanne d'hélium n° 2 du groupe D. |
|   | SM RCS He 2 tb (4) - gray | – |  | Les quatre témoins de la vanne n° 2 doivent être gris : les huit vannes d'hélium sont ouvertes. |
|   | RCS IND sel - SM A, B, C, D | – |  | Le sélecteur RCS INDICATORS (tableau 2) est placé sur le module de service. Ses positions A à D choisissent le groupe dont les quatre jauges affichent l'état : on va les lire une par une. |
|   | SM RCS SEC FUEL PRESS ind - 192-207 psi | – |  | La pression de l'hélium qui pousse le carburant secondaire doit être de 192 à 207 psi : la pression régulée est établie dans le circuit. |
|   | SM RCS SEC FUEL PRESS A - CLOSE | – |  | L'inverseur SEC FUEL PRESS du groupe A est placé sur CLOSE. Ces inverseurs commandent l'arrivée d'hélium au réservoir secondaire ; les manuels de retour les mettent sur OPEN à certains moments, et la feuille les ferme ici après la lecture. |
|   | SM RCS SEC FUEL PRESS B - CLOSE | – |  | Même fermeture pour le groupe B. |
|   | SM RCS SEC FUEL PRESS C - CLOSE | – |  | Même fermeture pour le groupe C. |
|   | SM RCS SEC FUEL PRESS D - CLOSE | – |  | Même fermeture pour le groupe D. |
|   | SM RCS PRPLNT A - OPEN | – |  | On ouvre les vannes d'ergols du groupe A. D'après le manuel (huit témoins pour quatre inverseurs), un seul inverseur commande à la fois la vanne primaire et la vanne secondaire. Dès cet instant, le carburant peut atteindre les propulseurs. |
|   | SM RCS PRPLNT B - OPEN | – |  | Même ouverture pour le groupe B. |
|   | SM RCS PRPLNT C - OPEN | – |  | Même ouverture pour le groupe C. |
|   | SM RCS PRPLNT D - OPEN | – |  | Même ouverture pour le groupe D. |
|   | SM RCS PRIM PRPLNT tb (4) - gray | – |  | Les quatre témoins de l'ergol primaire doivent être gris : les vannes sont ouvertes. |
|   | SM RCS SEC PRPLNT tb (4) - gray | – |  | Les quatre témoins de l'ergol secondaire doivent également être gris : les huit vannes d'ergols sont ouvertes. |
|   | RCS IND sel - SM A, B, C, D | – |  | Deuxième lecture des jauges, cette fois pour vérifier l'état de chaque groupe. Le sélecteur parcourt les positions A à D, et pour chacune on lit les quatre jauges. |
|   | SM RCS PKG TEMP ind - ambient | – |  | La température de l'ensemble de propulseurs doit être proche de l'ambiante, ce qui est attendu sur le pas de tir. |
|   | SM RCS He PRESS ind - 4000-4350 psi | – |  | La pression d'hélium doit être de 4000 à 4350 psi : c'est la plage attendue pour un réservoir plein. |
|   | SM RCS SEC FUEL PRESS ind - 192-207 psi | – |  | La pression du carburant secondaire est vérifiée une nouvelle fois, à 192-207 psi, après la fermeture des vannes SEC FUEL PRESS. |
|   | SM RCS IND sw - He TK TEMP | – |  | Le sélecteur de l'indicateur passe sur la température du réservoir d'hélium. |
|   | SM RCS He TK TEMP ind - 60 deg-80 deg | – |  | Elle doit être de 60 à 80 °F : une température hors plage fausserait la lecture de pression, car la pression de l'hélium dépend directement de sa température. |
|   | SM RCS IND sw - PRPLNT QTY | – |  | Le sélecteur passe sur la quantité d'ergols. |
|   | SM RCS PRPLNT QTY ind - 100% | – |  | La quantité doit être de 100 % : les réservoirs sont pleins. C'est la dernière lecture de ce bloc de vérification des SM RCS. |
|   | RCS IND sel - CM 2 | – |  | Le sélecteur RCS INDICATORS passe sur le circuit 2 du module de commande : c'est la position de surveillance pour la suite. Les manuels ne précisent pas pourquoi cette position est choisie. |
|   | AUTO RCS A/C ROLL A1 - OFF | 8 |  | Dernier bloc : la configuration des seize inverseurs AUTO RCS SELECT (tableau 8), un par propulseur du module de service. Chaque inverseur choisit le bus qui alimente la commande automatique du propulseur : MNA, MNB, ou OFF au centre. Les propulseurs sont regroupés par fonction : roulis, tangage, lacet. Ici, le propulseur A1 de roulis, du groupe de roulis A/C, est mis à OFF. |
|   | AUTO RCS A/C ROLL C1 - OFF | – |  | Propulseur C1 de roulis : OFF. |
|   | AUTO RCS A/C ROLL A2 - OFF | – |  | Propulseur A2 de roulis : OFF. |
|   | AUTO RCS A/C ROLL C2 - OFF | – |  | Propulseur C2 de roulis : OFF. Les quatre propulseurs du groupe de roulis A/C sont coupés ; la feuille garde donc un seul groupe de roulis, B/D, en service. Les manuels ne donnent pas la raison. |
|   | AUTO RCS B/D ROLL B1 - MNA | – |  | Le propulseur B1 de roulis, du groupe B/D, est alimenté par le bus principal A : il pourra être commandé automatiquement. |
|   | AUTO RCS B/D ROLL D1 - MNA | – |  | Propulseur D1 de roulis, sur MNA. |
|   | AUTO RCS B/D ROLL B2 - MNA | – |  | Propulseur B2 de roulis, sur MNA. |
|   | AUTO RCS B/D ROLL D2 - MNA | – |  | Propulseur D2 de roulis, sur MNA. |
|   | AUTO RCS PITCH A3 - MNA | – |  | Les propulseurs de tangage sont alimentés par le bus A, en commençant par A3. |
|   | AUTO RCS PITCH C3 - MNA | – |  | Propulseur C3 de tangage, sur MNA. |
|   | AUTO RCS PITCH A4 - MNA | – |  | Propulseur A4 de tangage, sur MNA. |
|   | AUTO RCS PITCH C4 - MNA | – |  | Propulseur C4 de tangage, sur MNA. |
|   | AUTO RCS YAW B3 - MNA | – |  | Les propulseurs de lacet sont alimentés par le bus A, en commençant par B3. |
|   | AUTO RCS YAW D3 - MNA | – |  | Propulseur D3 de lacet, sur MNA. |
|   | AUTO RCS YAW B4 - MNA | – |  | Propulseur B4 de lacet, sur MNA. |
|   | AUTO RCS YAW D4 - MNA | – |  | Propulseur D4 de lacet, sur MNA. Au total, douze propulseurs sont alimentés par le bus A (roulis B/D, tangage et lacet) et quatre sont coupés (roulis A/C). |
|   | Launch Checklist No Earlier Than T-20m | – | X | Simple repère de calendrier : la checklist de lancement ne doit pas commencer avant T-00:20:00. Elle prend le relais de celle-ci. |

[&lt; Backup Crew Prelaunch Checklist](./checklist-A08_002_backup-crew-prelaunch.md) | [^ Sommaire](./checklist-A08_000_sommaire.md) | [Launch Checklist &gt;](./checklist-A08_004_launch.md)

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Les explications s'appuient sur les manuels de référence fournis (pré-lancement, servitudes, technologie, profil de vol d'Apollo 7). Les sélecteurs de la boîte d'engrenages et de la poignée de l'écoutille latérale (trois lignes vers T-01:40:00 et deux lignes dans le bloc Pad Abort Enable) ne sont pas décrits dans ces documents : leur rôle reste une interprétation.
- Plusieurs valeurs de la feuille ne sont pas expliquées par les manuels et sont indiquées comme telles : le réglage de tangage en ACCEL CMD, le compteur ∆V à 6999,9 ft/s, les trims du SPS (-1,61° et +1,33°), la coupure des ventilateurs de brassage cryogéniques, la coupure temporaire des radios et de l'EDS, ou encore le pad com laissé coupé sur le panneau 10.
- Les lignes « ABORT lt oper » et « Verify no MTVC » n'indiquent pas la manière de réaliser la vérification : l'explication donne le sens probable.
- Le manuel d'Apollo 7 écrit AC2 pour SPS GAUGING alors que la feuille d'Apollo 8 indique AC1, et propose A ou D pour l'antenne omni alors que la feuille demande B ; on suit la feuille.
- Dans le bloc des cardans, la feuille ne coupe pas la voie 1 avant de démarrer la voie 2 : les deux voies tournent donc ensemble pendant le second test.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
