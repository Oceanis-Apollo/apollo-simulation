# Launch Checklist

## Ce que contient cette checklist

La *Launch Checklist* est la procédure que l'équipage exécute du moment où la fusée est sur le pas de tir jusqu'à l'insertion en orbite basse. Elle est la suite directe de la checklist de l'équipage principal : elle ne contrôle plus, elle pilote. Elle décrit la mise à feu du lanceur (Saturn V), le décollage, la montée, les séparations d'étages, les points où l'équipage peut décider d'abandonner la mission, et la mise en orbite. La colonne Temps (GET) n'est remplie que lorsque la feuille donne une heure comptée depuis le décollage (T négatif avant, T positif après) ; les lignes sans heure se font à la suite de la précédente, dans l'ordre.

## Les étapes

### Launch Preparation

On prépare les dernières commandes avant la mise à feu : attitude de la fusée, modes de pilotage, direction de tir. C'est la dernière fenêtre pour corriger quelque chose sans conséquence, car tout ce qui suit est irréversible.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| GET −00:20:00 | Change Launch Azimuth (FAIL to change if necessary) | 1 |  | Cette ligne appelle le sous-groupe « Change Launch Azimuth » déjà vu dans la checklist précédente : V78 E (accepté seulement pendant P02, sinon OPR ERR), qui affiche l'azimut courant en V06 N29 (R1, centièmes de degré), chargement du nouvel azimut par V21 E, validation par PRO, puis alignement du GDC sur l'IMU. Après PRO, le CMC réoriente l'IMU vers le nouvel azimut : P02 repasse par un nivellement de 320 secondes avant de reprendre le gyrocompassage. À T-20 minutes, c'est la dernière occasion de modifier la direction de tir ; l'azimut fixe l'orientation de la plate-forme, donc le roulis lu sur les FDAI (voir ligne suivante). Le libellé « FAIL to change if necessary » semble dire qu'on n'exécute ce groupe que si l'azimut doit changer. |
| GET −00:15:00 | FDAI 1 - total att | 1 |  | On regarde la sphère du FDAI 1 en attitude totale : elle montre l'attitude de la plate-forme inertielle, maintenue par le programme P02 jusqu'au décollage. C'est le premier contrôle de la référence de guidage dans cette checklist. |
|  | R 90+AZ deg, P 90 deg, Y 0 deg | – |  | Le roulis attendu est 90° plus l'azimut de tir. Avec les 162° lus dans la checklist précédente, cela correspond à un azimut de 72° (déduction, la feuille ne donne pas l'azimut). Le tangage de 90° signifie que la fusée est verticale, le lacet de 0° que la plate-forme est alignée sur la direction de tir. Si l'azimut vient d'être changé, la valeur de roulis change avec lui. |
|  | BMAG MODE ROLL - RATE 1 | – |  | Chaque axe a un inverseur BMAG MODE qui choisit la source des mesures du SCS. Sur RATE 1, la vitesse de rotation vient du gyroscope BMAG 1 : c'est celle que montrent les aiguilles de vitesse des FDAI. La référence d'attitude pendant la montée est la plate-forme inertielle, pas les BMAG. |
|  | BMAG MODE PITCH - RATE 1 | – |  | Même réglage en tangage. |
|  | BMAG MODE YAW - RATE 1 | – |  | Même réglage en lacet. Les trois axes lisent la même source, ce qui évite qu'un axe soit mesuré par un autre gyroscope et que les trois indications ne soient plus comparables. |
|  | FDAI SCALE - 5/5 | – |  | L'échelle des FDAI passe en 5/5 : les aiguilles d'erreur sont pleine échelle à 5° et les aiguilles de vitesse à 5°/s. C'est une échelle fine, adaptée à la première partie de la montée où les écarts sont petits ; elle passera en 50/10 après l'allumage du S-II. |
|  | RATE - HI | – |  | L'inverseur RATE règle la plage de vitesses de rotation du SCS ; HIGH est le réglage prévu par le manuel pour le lancement. Les manuels fournis ne détaillent pas les valeurs numériques. |
|  | RHC PWR DIR 1 - MNA/MNB | – |  | L'alimentation directe du manche de rotation (RHC) est mise en service sur la voie 1. Dans le manche, les contacts « direct » commandent directement les bobines des vannes des propulseurs quand on l'incline à fond ; cette voie fonctionne sans calculateur. Elle servira après un abandon ou à la séparation du dernier étage, quand l'équipage pilote à la main. |
|  | RHC PWR DIR 2 - MNA/MNB | – |  | Même alimentation pour la voie 2 : les deux voies sont redondantes. |
|  | CMC MODE - FREE | – |  | Le mode CMC FREE laisse l'équipage libre d'orienter le vaisseau : le calculateur ne maintient pas d'attitude. Pendant la montée, c'est la fusée qui est guidée par son unité de navigation (IU). |
|  | THC PWR - on (up) | – |  | On alimente le contrôleur de translation (THC). Il servira à pousser le vaisseau en avant avec les propulseurs RCS lors des séparations : les procédures d'abandon (modes 3 et 4) demandent par exemple une poussée de 24 secondes aux RCS. |
|  | Voice Check With MCCH | – |  | Contrôle de la liaison vocale avec Houston. La feuille ne détaille pas l'échange ; la radio doit fonctionner avant que la salle de contrôle ne suive la montée. |
|  | SPS THRUST - NORM | 1 |  | Le sélecteur SPS THRUST est sur NORMAL : l'allumage du moteur SPS ne peut se faire que par les voies normales (calculateur ou SCS). Sur DIRECT ON, il serait allumé directement, comme dans les procédures d'abandon manuel. On s'assure qu'il n'y a aucun allumage possible par ce chemin. |
|  | dV THRUST A - OFF | – |  | Les deux inverseurs ∆V THRUST A et B arment la chaîne normale d'allumage du SPS. Sur OFF, aucune commande d'allumage ne peut passer : le SPS reste éteint pendant la montée. |
|  | dV THRUST B - OFF | – |  | Même position pour l'inverseur B ; les deux voies sont indépendantes, on les contrôle séparément. |
|  | a/Pc IND sw - a | – |  | L'indicateur double LV α / SPS Pc est sur α : il montre l'angle d'attaque de la fusée dans l'écoulement, qui renseigne sur la charge aérodynamique, surtout autour de la pression dynamique maximale. Il passera sur Pc après la phase critique. |
|  | EDS AUTO - on (up) | 2 |  | EDS AUTO sur ON : le système de détection d'urgences peut déclencher seul l'abandon si la fusée sort de ses limites. Rappel propre à NASSP, donné par la documentation : une fois au décollage, avec l'EDS validé, la touche - du pavé numérique, qui coupe le moteur, provoque aussi un abandon. |
|  | LV RATES sw - AUTO | – |  | LV RATES sur AUTO : un abandon automatique est déclenché si les vitesses de rotation de la fusée dépassent les limites. Ce circuit n'est actif que parce que l'EDS est alimenté et validé. |
|  | 2 ENG OUT sw - AUTO | – |  | 2 ENG OUT sur AUTO : un abandon automatique est déclenché si deux moteurs de l'étage s'arrêtent. Même remarque que pour la ligne précédente. |
|  | Verify CM RCS PROP tb(both)-gray | – |  | Les deux témoins des vannes d'ergols du module de commande doivent être gris : les vannes sont ouvertes, les propulseurs du CM sont alimentés. Ils seront indispensables après un abandon, pour orienter la capsule pendant la descente. |
|  | RCS CMD - OFF | – |  | Le commutateur RCS CMD est au centre (OFF) : aucun ordre n'est transmis aux propulseurs pendant la montée. Il sera mis sur ON après l'éjection de la tour, quand le vaisseau peut avoir besoin de ses propulseurs. |
| GET −00:10:00 | FC REACS VALVES - LATCH | 3 |  | Les vannes de réactifs des piles à combustible sont verrouillées sur LATCH. Les piles alimentent le vaisseau pendant toute la mission ; sur LATCH, les vannes d'hydrogène et d'oxygène ne peuvent pas être refermées par une commande accidentelle. La checklist précédente laisse déjà coupés les disjoncteurs REACS des piles, qui interdisent les manœuvres individuelles de ces vannes. |
| GET −00:06:00 | TVC SERVO PWR 1 - AC1/MNA | 7 |  | On alimente le servomoteur de poussée vectorielle de la voie 1, qui commande la tuyère du moteur SPS (la Saturn V a ses propres systèmes de pilotage). La checklist précédente les avait coupés après le test des cardans. Ils sont remis sous tension avant le décollage pour que les moteurs de cardan, démarrés en vol, trouvent la chaîne prête. |
|  | TVC SERVO PWR 2 - AC2/MNB | – |  | Même alimentation pour la voie 2 : les deux voies sont redondantes. |
| GET −00:04:00 | Astro Launch Operations Voice Check | – |  | Contrôle de la liaison vocale avec les opérations de lancement, c'est-à-dire l'équipe au sol qui conduit le compte à rebours. |
| GET −00:03:00 | Verify P02 | – |  | On vérifie que le CMC exécute P02, le programme de pré-lancement qui maintient la plate-forme alignée jusqu'au décollage. Au décollage, il laissera la place à P11, le programme de suivi de la montée. |
|  | V75 (NO ENTR) | DSKY |  | On entre le verbe 75 sur le DSKY sans appuyer sur ENTR. V75 est le signal de décollage de secours (fiche P02) : tapé pendant P02 sans ENTR, il est prêt. Si le matériel ne signale pas le décollage (P11 ne s'affiche pas), ENTR lance P11 (fiche P11). |
|  | TAPE RCDR FWD - FWD | 3 |  | L'enregistreur de bande est le DSE (Data Storage Equipment), situé dans la baie inférieure. Le Block II explique qu'il enregistre les données pendant les phases de vol propulsé, puis qu'on les rejoue (dump) au-dessus de stations en bande S quand le vaisseau est hors de portée radio. Le commutateur FORWARD / REWIND (REWIND rembobine à 120 ips) est ici sur FWD : la bande avance et enregistre, à 15 ips pour le débit élevé et 3,75 ips pour le débit bas. |
|  | TAPE MOTION tb - bp | – |  | Le témoin TAPE MOTION doit être rayé (barber pole) d'après la feuille. Le manuel Displays and Controls le confirme : il est rayé quand la bande de l'enregistreur défile, ce qui est le cas avec le commutateur sur FWD. |
| GET −00:02:00 | PRIM GLY TO RAD - BYP (pull) | 325 |  | La vanne qui envoie le glycol primaire vers les radiateurs est tirée sur BYPASS, deux minutes avant le décollage. Pendant la montée, les radiateurs sont chauffés par le frottement aérodynamique : en les contournant, le glycol ne circule plus que dans la partie module de commande de la boucle et cette chaleur ne s'ajoute pas à sa charge thermique (manuel Block II, qui cite environ 75 secondes avant le lancement ; la feuille d'Apollo 8 donne T-00:02:00). Jusqu'à l'évaporation, la chaleur du module est absorbée par le glycol prérefroidi et la structure froide de la cabine. |
| GET −00:01:15 | MN BUS TIE BAT A/C - on (up) | 5 |  | La liaison des batteries A et C au bus principal A est mise sur ON. La checklist précédente l'avait laissée sur AUTO. Sur ON, les batteries soutiennent en permanence le bus pendant la phase la plus brutale du vol, au cas où une pile à combustible faiblirait. |
|  | MN BUS TIE BAT B/C - on (up) | – |  | Même liaison pour le bus B, avec les batteries B et C. |
| GET −00:01:00 | PAD COM - OFF | 9 |  | La liaison filaire avec le pas de tir est coupée sur le panneau du commandant : le câble disparaît au décollage. |
|  | PAD COM - OFF | 6 |  | Même coupure sur le panneau du pilote du module lunaire. Le panneau 10 était déjà resté coupé à la checklist précédente. |
| GET −00:00:45 | FLT RCDR - FWD | – |  | L'enregistreur de vol est mis sur FWD pour enregistrer les données de la montée, comme l'enregistreur de bande. Le Block II ne décrit pas cet enregistreur sous ce nom ; NASSP ne le simule pas non plus (la ligne FLT RCDR de la checklist d'insertion porte la mention « Not Implemented Yet »). |
|  | GDC ALIGN pb - push, hold | 1 |  | On appuie sur GDC ALIGN et on le maintient. Le manuel de pré-lancement d'Apollo 7 précise l'attendu : aucune rotation de la sphère du FDAI 1 pendant l'appui. Si la sphère bougeait, le GDC et la plate-forme ne seraient pas alignés. |
|  | R 90+AZ deg, P 90 deg, Y 0 deg | – |  | Les angles lus doivent rester ceux du pas de tir : roulis 90° plus l'azimut, tangage 90°, lacet 0°, comme à la vérification précédente. |
|  | FDAI 2 total att - no motion | 2 |  | La sphère du FDAI 2 doit rester immobile : les deux horizons restent cohérents entre eux et la plate-forme ne dérive pas. |
|  | GDC ALIGN pb - rel | 1 |  | On relâche GDC ALIGN : l'alignement est terminé. |
| GET −00:00:09 | Ignition | – |  | Début de la phase BOOST de la feuille. C'est l'ordre d'allumage des moteurs F-1 du premier étage, donné environ neuf secondes avant le décollage : la poussée monte pendant ce temps, sans que la fusée ne soit libérée. |
| GET −00:00:01 | LV ENG lts - out | 1 |  | Les voyants LV ENGINES du tableau 1 sont éteints : le manuel d'Apollo 7 précise qu'ils confirment une poussée supérieure à 90 % de la poussée nominale. C'est la condition pour que le décollage ait lieu. |
| GET +00:00:00 | LIFT OFF lt - on & NO AUTO ABORT lt - out | – |  | Le voyant LIFT OFF s'allume : le décollage est signalé. Le voyant NO AUTO ABORT s'éteint, ce qui, d'après la feuille, signale que l'abandon automatique est opérationnel. À partir de cet instant, un abandon se fait en mode 1A. |

### Ascent

La montée dure environ dix minutes. Pendant cette phase, l'ordinateur et les gyroscopes orientent la fusée selon un profil préprogrammé (virage, puis inclinaison progressive). L'équipage surveille les instruments et annonce ce qu'il observe au sol, mais la conduite est automatique. Les abandons possibles se répartissent en plusieurs modes (1A, 1B, 1C, 2), selon l'altitude et le temps écoulé depuis le décollage.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EVNT TMR & MSN TMR ind resets & starts counting up | – |  | Les chronomètres d'événement et de mission sont remis à zéro et se mettent à compter : on le vérifie. S'ils ne démarrent pas, c'est que le signal de décollage n'est pas passé, ce qui est le cas où V75 prend son sens. |
|  | Verify P11 | DSKY |  | On vérifie que l'ordinateur est passé en P11, le programme de suivi de la montée, et que l'affichage donne la vitesse inertielle (R1, ft/s), la vitesse de variation de l'altitude (R2, ft/s) et l'altitude (R3, milles marins), en V06 N62 mis à jour toutes les 2 s. P11 remet aussi à zéro l'horloge du CMC au décollage (V16 N65 le montre). L'équipage compare ces valeurs à celles attendues pour juger de la trajectoire. |
| GET +00:00:02 | Yaw Maneuver - report | – |  | Manœuvre de lacet de dégagement de la tour : peu après le décollage, la fusée s'écarte légèrement de la tour de lancement. L'équipage annonce qu'elle est en cours ; c'est la même chose que la fusée fait normalement, il ne la pilote pas. |
| GET +00:00:11 | Roll & Pitch prog - report | – |  | Le programme de roulis et de tangage commence : la fusée tourne sur elle-même pour s'aligner sur la direction de tir, puis s'incline progressivement vers l'horizontale. L'équipage l'annonce au sol. |
| GET +00:00:28 | Roll prog - complete | – |  | Le programme de roulis est terminé : la fusée est dans le plan de sa trajectoire ; il reste le tangage. |
| GET +00:00:42 | Mode IB - report | – |  | L'équipage annonce le mode d'abandon 1B. Selon la fiche Urgences, le mode 1B va de 14 secondes à 1 minute 50 d'après les temps d'Apollo 7 ; si le temps écoulé est inférieur à 1 minute, la procédure demande de passer immédiatement au mode 1A. |
|  | PRPLNT DUMP - RCS CMD | 2 |  | L'inverseur PRPLNT de l'ABORT SYSTEM passe de DUMP AUTO à RCS CMD. Les manuels ne l'expliquent pas. Le sens probable : après les premières secondes, une vidange automatique des ergols n'est plus souhaitable, car les propulseurs du module de commande servent à orienter la capsule dans les abandons de haute altitude (mode 1C par exemple). |
|  | Mon a/Pc ind to T +02:00 | 1 |  | On surveille l'indicateur α / Pc, toujours sur α, jusqu'à T+02:00 : c'est la période où la charge aérodynamique est la plus forte, autour de la pression dynamique maximale. |
|  | CAB PRESS ind - starts decr (14k) | 2 |  | La pression de la cabine commence à baisser vers 14 000 pieds d'altitude. Le Block II explique le principe : pendant la montée la cabine reste à la pression du sol jusqu'à ce que la pression ambiante ait baissé d'environ 6 psi ; à ce moment la soupape CABIN PRESSURE RELIEF évacue l'excès et maintient la cabine à environ 6 psi au-dessus de l'ambiante. Les 14 000 pieds correspondent à une baisse de 6 psi environ (calcul approximatif de ma part ; le manuel ne cite pas l'altitude). L'équipage vérifie donc que la soupape fonctionne. |
| GET +00:01:17 | MAX Q | – |  | Pression dynamique maximale (max Q) : l'air résiste le plus à la fusée, et les efforts sur la structure sont maximaux. L'équipage l'annonce. |
| GET +00:01:50 | Mode IC - report (R3 = 16.5NM) | – |  | L'équipage annonce le mode 1C et relève R3 = 16,5 NM. R3 est ici l'altitude de l'affichage V06 N62 de P11 (en milles marins, fiche P11) : ce n'est donc pas une distance parcourue mais la hauteur atteinte (déduction). |
| GET +00:02:00 | EDS AUTO - OFF | 2 |  | EDS AUTO sur OFF, à T+02:00. À partir de là, l'abandon n'est plus déclenché automatiquement par l'EDS. D'après le profil d'Apollo 7, cette coupure précède la séparation des deux premiers étages et l'éjection de la tour ; la raison exacte n'est pas donnée. |
|  | 2 ENG OUT sw - OFF | – |  | 2 ENG OUT est coupé : la coupure de deux moteurs ne déclenche plus d'abandon. |
|  | LV RATES sw - OFF | – |  | LV RATES est coupé pour la même raison. |
|  | a/Pc IND sw - Pc | 1 |  | L'indicateur double passe sur Pc : il montre la pression de la chambre de combustion du SPS, utile pour surveiller le moteur si l'équipage doit l'utiliser. |
| GET +00:02:05 | IECO (LV ENG 5 lt - on) | – |  | IECO : extinction du moteur central du premier étage. Il s'arrête avant les autres pour limiter l'accélération ; le voyant du moteur n° 5 s'allume pour le confirmer. |
|  | LIFT OFF lt - out | – |  | Le voyant LIFT OFF s'éteint. D'après la feuille, ce n'est qu'un repère lié à la phase de décollage. |
|  | OECO (LV ENG 1-5 lts - on) | – |  | OECO : extinction des quatre moteurs extérieurs du premier étage. Tous les voyants de moteurs s'allument, ce qui confirme que l'étage ne pousse plus. |
|  | SIC/SII STAGING | – |  | Séparation du premier étage et du deuxième : on largue l'étage vide. |
| GET +00:02:33 | SII SEP lt - on | – |  | Le voyant SII SEP s'allume : la séparation est commandée. Il doit s'éteindre une trentaine de secondes plus tard. |
| GET +00:02:36 | SII IGNITION (LV ENG lts - out) | – |  | Le moteur du deuxième étage s'allume ; les voyants de moteurs s'éteignent, ce qui confirme la poussée. |
|  | FDAI SCALE - 50/10 | – |  | Échelle des FDAI en 50/10 : pleine échelle à 50° pour les erreurs et à 10°/s pour les vitesses, pour que les aiguilles ne sortent pas de l'échelle pendant les mouvements importants. |
|  | GMBL MOT P1 - START | – |  | Les moteurs de cardan du SPS sont démarrés. Après l'éjection de la tour, l'abandon se fait par le SPS (modes 3 et 4 de la fiche Urgences), donc la tuyère doit être commandable. Moteur de tangage 1. |
|  | GMBL MOT Y1 - START | – |  | Moteur de lacet 1. |
|  | GMBL MOT P2 - START | – |  | Moteur de tangage 2, voie redondante. |
|  | GMBL MOT Y2 - START | – |  | Moteur de lacet 2. Les quatre moteurs sont en service. |
|  | LV IND/GPI sw - GPI | 1 |  | L'indicateur du lanceur passe sur GPI : les huit jauges montrent les positions des cardans du SPS. |
|  | Check GPI | – |  | On vérifie que les indicateurs de cardan répondent, c'est-à-dire que les moteurs tournent et que la tuyère est contrôlée. |
|  | LV IND/GPI sw - SII/SIVB | – |  | L'indicateur revient sur SII/SIVB : il montre à nouveau les pressions des réservoirs du lanceur. |
| GET +00:03:00 | SII SEP lt - out | – |  | Le voyant SII SEP s'éteint : la séparation est confirmée. |
| GET +00:03:07 | TWR JETT 1 - on (up) | 1 |  | On commande l'éjection de la tour de sauvegarde avec l'inverseur 1. Elle n'est plus utile : la fusée est assez haute pour que l'abandon ne passe plus par elle. L'éjection allège aussi la fusée. |
|  | TWR JETT 2 - on (up) | – |  | Même commande avec l'inverseur 2, qui redonde le premier. |
|  | TWR JETT 1 - off (guarded) | – |  | L'inverseur 1 est remis sur OFF et protégé par son cache : la commande ne doit plus rien déclencher. |
|  | TWR JETT 2 - off (guarded) | – |  | Même remise à OFF pour l'inverseur 2. |
|  | MAN ATT ROLL - ACCEL CMD | – |  | Les trois commandes de rotation manuelle passent sur ACCEL CMD : le manuel de pilotage prescrit ce réglage pour pousser à la main avec le SPS. Les manuels n'expliquent pas pourquoi il commence ici, mais il prépare l'équipage à un éventuel abandon par SPS. |
|  | MAN ATT PITCH - ACCEL CMD | – |  | Même réglage en tangage. |
|  | MAN ATT YAW - ACCEL CMD | – |  | Même réglage en lacet. |
|  | RCS CMD - ON | – |  | Le commutateur RCS CMD passe sur ON : les propulseurs du module de service peuvent être commandés, ce qui sera nécessaire pour les séparations et pour une éventuelle poussée de dégagement. |
|  | cb SECS ARM A BAT A - open | – |  | On coupe le disjoncteur d'armement pyrotechnique de la voie A : après l'éjection de la tour, les charges du pas de tir n'ont plus d'usage, et on retire la tension des initiateurs. Les mêmes disjoncteurs seront réarmés avant la séparation du vaisseau. |
|  | cb SECS ARM B BAT B - open | – |  | Même coupure pour la voie B. |
|  | Mode II - report | – |  | L'équipage annonce le mode II, celui qui suit l'éjection de la tour. Selon la fiche Urgences, un abandon en mode II commence par une poussée de 24 secondes aux RCS puis, au besoin, par une courte poussée du SPS. |
|  | GLY EVAP STM AUTO - AUTO | 2 |  | La pression de vapeur de l'évaporateur de glycol passe en AUTO. L'évaporateur refroidit le glycol en évaporant de l'eau. Le manuel Block II indique qu'il ne peut évacuer la chaleur excédentaire qu'au-dessus d'environ 110 000 pieds ; en AUTO, il se mettra à travailler quand l'altitude le permettra. |
|  | GLY EVAP H2O FLOW - AUTO | – |  | L'arrivée d'eau vers l'évaporateur est mise en AUTO également. |
| GET +00:05:53 | SIVB to Orbit | – |  | Le troisième étage (S-IVB) prend le relais du deuxième et mène le vaisseau vers l'orbite. L'équipage annonce le repère. |
|  | S BD ANT OMNI - D | 3 |  | L'antenne omnidirectionnelle de la bande S est sélectionnée sur D. La documentation d'Apollo 7 donne la règle : D si l'azimut est inférieur à 96°, C sinon. |
| GET +00:07:20 | PU Shift | – |  | Étape « PU Shift ». D'après son ordre dans la séquence, elle précède la coupure ECO du deuxième étage : c'est donc un événement du S-II et non du S-IVB. Le manuel de vol du Saturn V pour AS-503 (Apollo 8) dit que le système PU, qui suit normalement les sondes capacitives de niveau, a été modifié pour cette mission : la boucle est ouverte et des relais commandés par le calculateur du lanceur (LVDC) envoient des signaux par paliers à la vanne PU, pour réduire les ergols résiduels à la fin de la poussée. Le PU Shift serait donc un changement de palier de la vanne PU, donc du rapport de mélange (déduction). L'heure et les valeurs ne sont pas dans les documents consultés. |
| GET +00:08:05 | Level Sense Arm | – |  | Étape « Level Sense Arm ». Elle précède aussi la coupure ECO du S-II. Le manuel de vol du Saturn V (AS-503) indique que cinq capteurs de niveau par réservoir déclenchent l'arrêt du moteur quand les ergols sont épuisés, par un signal au calculateur du lanceur pour obtenir une coupure en douceur. « Level Sense Arm » arme donc ces capteurs (déduction à partir du nom ; le manuel ne décrit pas l'armement). |

### Staging & Orbit

Le troisième étage (S-IVB) est responsable de l'insertion finale. On le coupe, on le rallume si nécessaire, puis on vérifie que la trajectoire obtenue est correcte. Chaque étape est confirmée par un voyant, un instrument ou une réponse du calculateur : l'équipage ne se fie pas au seul déroulement du programme.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | ECO (LV ENG lts - on) | – |  | ECO : arrêt du moteur du deuxième étage. Les voyants de moteurs s'allument pour le confirmer. |
|  | SII STAGING | – |  | Séparation du deuxième étage : on largue l'étage vide. |
|  | SIVB IGNITION (LV ENG lts - out) | – |  | Le moteur du troisième étage (S-IVB) s'allume ; les voyants s'éteignent, ce qui confirme la poussée de l'étage qui insère le vaisseau en orbite. |
| GET +00:09:50 | Mode IV - report | – |  | L'équipage annonce le mode IV. La fiche Urgences décrit ce mode comme l'abandon par le SPS en orbite. |
|  | V82E N50E | DSKY |  | V82 E demande l'affichage des paramètres orbitaux. V82 E lance la routine R30 ; pendant la poussée, elle n'a aucune saisie à demander. N44 donne l'apogée, le périgée et le temps de chute libre jusqu'à l'interface atmosphérique ; N50 E (accessible en P00 ou P11) donne l'erreur de point d'amerrissage, le périgée et le temps de chute libre. Le manuel d'Apollo 7 utilise N44, la feuille d'Apollo 8 N50. On compare les valeurs aux valeurs attendues ; PRO termine R30. |
| GET +00:10:00 | Go For Orbit | – |  | Après vérification, l'équipage annonce « Go for orbit ». |
|  | ECO (LV ENG lt 1 - on) | – |  | ECO du S-IVB : le moteur s'arrête et le voyant de la voie 1 s'allume. Le vaisseau est en orbite basse d'attente. |

[&lt; Prime Crew Prelaunch Checklist](./checklist-A08_003_prime-crew-prelaunch.md) | [^ Sommaire](./checklist-A08_000_sommaire.md) | [Insertion Checklist &gt;](./checklist-A08_005_insertion.md)

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Les heures viennent uniquement du classeur Apollo 8. Les manuels fournis (AS-205, fiche Urgences) décrivent Apollo 7 : ils ne servent qu'à expliquer les commandes, et leurs fenêtres d'abandon (1A, 1B, 1C, 2) peuvent différer de celles d'Apollo 8.
- Les lignes « PU Shift » et « Level Sense Arm » sont expliquées d'après le manuel de vol du Saturn V pour AS-503 (nasa.gov) : ce sont des événements du deuxième étage. La pression de cabine à 14 000 pieds est expliquée par le Block II, l'altitude exacte étant un calcul approximatif.
- Le rôle de l'inverseur PRPLNT sur RCS CMD, de l'EDS coupé à T+02:00, du TAPE MOTION et des enregistreurs est une interprétation.
- Dans le classeur, « BOOST » est un titre de section placé sur la ligne Ignition, pas un état du système d'alarmes : je l'avais pris pour tel dans la version précédente, et je l'ai corrigé.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
