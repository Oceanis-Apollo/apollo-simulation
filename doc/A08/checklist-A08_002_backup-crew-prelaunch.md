# Backup Crew Prelaunch Checklist

## Ce que contient cette checklist

La *Backup Crew Prelaunch Checklist* est la procédure que l'équipage de secours exécute dans le vaisseau avant le lancement. Son but est double : mettre chaque système dans la configuration exacte attendue au décollage, et vérifier au passage que chacun fonctionne. Elle contrôle les alarmes, le système de mesure des variations de vitesse (EMS), le refroidissement, les onduleurs, les batteries, les piles à combustible, les propulseurs, l'oxygène, l'eau et les communications. Elle se termine par la remise du vaisseau à l'équipage principal.

## Les étapes

### C&WS Status Check

Le système d'alarmes (*Caution and Warning*, C/W) passe en premier parce qu'il prévient l'équipage de toutes les autres pannes : tant qu'on ne sait pas qu'il fonctionne, rien de ce qui suit n'est vraiment sûr. La séquence vérifie d'abord que les deux alimentations internes du système et le bouton d'alarme principale réagissent, puis que chaque lampe est bonne en testant la moitié gauche du tableau, puis la moitié droite. Au passage, on essaie les différents modes du système, dont le mode BOOST propre au lancement.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | C/W NORM - NORM | 2 |  | Le premier commutateur du système d'alarmes a trois positions : NORM, BOOST et ACK. On le met sur NORM, le fonctionnement normal : les trois boutons d'alarme principale s'allument lors d'une alarme et tous les voyants d'état sont actifs. C'est l'état de départ connu avant d'essayer les autres modes. |
|  | C/W CSM - CSM | – |  | Le deuxième commutateur choisit les capteurs surveillés : CM (module de commande seul) ou CSM (module de commande et module de service). Les deux modules sont encore attachés, donc CSM. La position CM ne servira qu'après la séparation, pour éviter les fausses alarmes d'un module de service qui n'est plus là. |
|  | C/W PWR - 2 (down) | – |  | Le troisième commutateur choisit l'alimentation du système d'alarmes : source 1, source 2, ou centre pour tout couper. On passe sur la source 2 pour la tester en premier ; la source 1 sera testée juste après. Le manuel ne désigne aucune des deux alimentations comme principale : cet ordre est une procédure de test. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | Le classeur attend que les trois boutons d'alarme principale (panneaux 1, 3 et 122) s'allument après ce changement de source. On vérifie qu'ils le font, ce qui montre que la source 2 alimente le système, puis on appuie dessus pour acquitter. |
|  | C/W PWR - 1 (up) | 2 |  | On revient sur la source 1, qui reste en service pour la suite. Comme au changement précédent, le classeur attend une alarme : c'est ainsi qu'on vérifie que la source 1 fonctionne aussi. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | Même contrôle qu'avec la source 2 : les trois boutons s'allument, on les acquitte. Ces quatre étapes testent les deux alimentations et le bouton d'acquittement : si une source était morte, l'alarme n'apparaîtrait pas. |
|  | C/W LAMP TEST - 1 (hold) | 2 |  | Le commutateur LAMP TEST est à rappel : il faut le maintenir (SHIFT). En position 1 il allume les voyants de la moitié gauche du tableau d'alarmes. Une ampoule grillée ne préviendrait personne le jour d'une vraie panne ; ce test sert à la découvrir avant le vol. |
|  | MASTER ALARM pb/lt - on | 1 |  | Le test en position 1 allume aussi le bouton d'alarme principale du panneau 1. On vérifie qu'il s'allume : le test atteint donc bien ce bouton. |
|  | lh C/W lt (14) - on | 2 |  | On compte les 14 voyants de la moitié gauche : tous doivent être allumés. Un voyant éteint serait une ampoule grillée ou un voyant non alimenté, donc une future panne qui passerait inaperçue. |
|  | C/W NORM - BOOST | – |  | Sans relâcher le test, on passe le premier commutateur sur BOOST, le mode du lancement. Dans ce mode le bouton d'alarme principale de gauche (panneau 1) est désactivé : il est tout près du voyant ABORT et on évite qu'un équipage secoué par la poussée les confonde. |
|  | MASTER ALARM pb/lt - out | 1 |  | Le bouton du panneau 1 doit s'éteindre : cela prouve que le mode BOOST le désactive bien. Les boutons des panneaux 3 et 122 restent actifs. |
|  | C/W NORM - NORM | 2 |  | On revient en mode NORM, toujours en maintenant le test. |
|  | MASTER ALARM pb/lt - on | 1 |  | Le bouton du panneau 1 se rallume : son extinction venait donc bien du mode BOOST et pas d'une panne du bouton. |
|  | C/W LAMP TEST - 2 (hold) | 2 |  | On passe le test en position 2, toujours maintenue. Cette position allume la moitié droite du tableau : avec la position 1, toutes les lampes ont été contrôlées, moitié par moitié. |
|  | MASTER ALARM pb/lt - out | 1 |  | Le bouton du panneau 1 s'éteint : la position 2 est réservée au côté droit et ne sollicite plus le bouton de gauche. |
|  | lh C/W lt (14) - out | 2 |  | Les 14 voyants de gauche doivent être éteints. S'ils restaient allumés, le test 2 ne ferait pas la distinction avec le test 1, ou une vraie alarme serait présente. |
|  | MASTER ALARM pb/lt - on | 3 |  | C'est cette fois le bouton du panneau 3 qui s'allume, pendant du bouton de gauche pour le test de droite. On contrôle ainsi le second bouton séparément : l'alarme doit pouvoir être acquittée depuis les deux côtés. |
|  | rh C/W lt (20) - on | 2 |  | On compte les 20 voyants de la moitié droite : tous doivent être allumés, pour la même raison que les 14 de gauche. |
|  | C/W LAMP TEST - rel | – |  | On relâche le commutateur de test, qui revient seul en position neutre. |
|  | MASTER ALARM pb/lt - out | 3 |  | Le bouton du panneau 3 s'éteint : le test est terminé. |
|  | rh C/W lt (20) - out | 2 |  | Les 20 voyants de droite s'éteignent. L'un d'eux resté allumé ne serait plus un voyant de test mais une vraie alarme à analyser. |
|  | C/W NORM - ACK | – |  | On passe le premier commutateur sur ACK, où les voyants d'état sont inhibés pour ne pas éblouir l'équipage dans une cabine sombre. C'est l'état dans lequel on laisse le système pour la suite. |

### EMS Prelaunch Test

L'EMS (*Entry Monitor System*) est l'instrument qui mesure l'accélération du vaisseau. Il sert à deux choses : en phase de poussée du moteur principal (SPS), il affiche la variation de vitesse (∆V) obtenue, et à la rentrée atmosphérique il trace la décélération sur une bande défilante et indique si l'on plonge trop ou pas assez. Décoller sans pouvoir se fier à lui serait impensable, d'où ce test complet : d'abord la partie ∆V, puis cinq étapes qui simulent une rentrée, puis la remise à l'arrêt.

#### Initial EMS Prep

On met l'EMS sous tension par ses deux sources et on le place dans un état de départ connu avant les essais.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EMS FUNC - OFF | 1 |  | On commence avec le sélecteur de fonction de l'EMS sur OFF, pour qu'aucun essai ne soit engagé pendant qu'on alimente l'instrument. L'EMS (Entry Monitor System) mesure l'accélération du vaisseau : il sert à contrôler les poussées du SPS et la rentrée. |
|  | cb EMS MNA - close | 8 |  | On arme le disjoncteur qui alimente l'EMS depuis le bus principal A. |
|  | cb EMS MNB - close | – |  | On arme celui du bus principal B : l'EMS est alimenté par les deux bus, et l'un peut suppléer l'autre en cas de panne. |
|  | GTA sw - on (up) | 1 |  | On relève l'inverseur GTA (Ground Test Accelerometer), protégé par un cache. Dans le programme Apollo, le commutateur GTA sert uniquement aux tests au sol avant le lancement pour simuler un état d'apesanteur (0 g) afin de vérifier les fonctions de variation de vitesse (Δ V). |
|  | EMS MODE - STBY | – |  | Le mode STBY (attente) alimente l'instrument sans le laisser calculer : on peut régler les fonctions avant de passer en mode actif. |

#### EMS ΔV Test

Cette partie vérifie la fonction de mesure de vitesse utilisée pour les poussées du SPS. On contrôle d'abord que l'instrument ne dérive pas tout seul, puis on lui injecte une accélération de test connue et on regarde si l'affichage arrive à la valeur attendue.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EMS FUNC - dV | – |  | On sélectionne la fonction ΔV, celle qui affiche la vitesse gagnée pendant une poussée du SPS. C'est cette fonction que le test d'accélération va vérifier. |
|  | EMS MODE - NORM | – |  | On passe en mode NORM : l'instrument mesure et intègre maintenant l'accélération. |
|  | dV ind changes <0.1 per 10sec | – |  | Le vaisseau est immobile : le compteur ne doit presque pas bouger (moins de 0,1 en 10 secondes). C'est un contrôle de dérive : un instrument qui dérive tout seul fausserait la mesure d'une poussée. |
|  | EMS FUNC - dV SET | – |  | On passe sur dV SET, la fonction qui permet d'imposer une valeur de départ au compteur. |
|  | Slew dV ind to +1586.8 | – |  | On fait avancer le compteur à la main jusqu'à +1586,8. D'après la suite du test, cette valeur est celle que le signal d'essai va retirer en 10 secondes : si tout est correct, le compteur finira très près de zéro. |
|  | EMS FUNC - dV TEST | – |  | On lance le test : l'EMS reçoit une accélération simulée et calibrée, qui fait décroître le compteur pendant 10 secondes. |
|  | SPS THRUST lt - on | – |  | Le voyant SPS THRUST s'allume : l'instrument croit à une poussée en cours. Cela vérifie le seuil de détection d'accélération et la lampe. |
|  | dV ind - decr (10 sec) | – |  | Le compteur décroît pendant les 10 secondes du test : l'intégration de l'accélération fonctionne. |
|  | SPS THRUST lt - out (at dV -0.1 fps) | – |  | Le voyant s'éteint à la fin du test, quand le compteur atteint environ −0,1. Il suit donc la détection d'accélération et non une simple temporisation. |
|  | dV ind - stops at -0.1 to -41.5 fps | – |  | Le compteur doit s'arrêter entre −0,1 et −41,5. Cette plage correspond à la tolérance indiquée par la feuille ; en dehors, les mesures de poussée ne seraient pas fiables. |
|  | EMS MODE - STBY | – |  | On remet l'instrument en attente avant la suite. |

#### EMS Entry Test

Cinq essais successifs simulent chacun une phase de rentrée. À chaque fois, un sélecteur EMS TEST (de 1 à 5) force un scénario, on attend les 10 secondes d'un cycle d'essai, et on observe quels voyants s'allument, comment le compteur de distance (RNG) évolue et ce que trace le stylet sur la bande. Les voyants contrôlés sont : « .05 G » (détection de l'entrée dans l'atmosphère), « lift vector down » (portance à orienter vers le bas, rentrée trop plate) et « lift vector up » (portance à orienter vers le haut, rentrée trop dure).

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EMS FUNC - EMS TEST 1 | – |  | Début des essais de rentrée. Le sélecteur EMS TEST sur 1 place l'instrument au repos, sans accélération simulée : c'est l'état de référence. |
|  | EMS MODE - NORM | – |  | On remet l'instrument en mode actif pour observer son état au repos. |
|  | .05 G lt - out | – |  | Le voyant .05 G est éteint : aucune décélération ne doit être détectée au repos. |
|  | SPS THRUST lt - out | – |  | Le voyant SPS THRUST est éteint, pour la même raison. |
|  | Lift vctr dn lt - out | – |  | Le voyant de portance vers le bas est éteint. |
|  | Lift vctr up lt - out | – |  | Le voyant de portance vers le haut est éteint. Les quatre voyants sont donc éteints au départ : sinon, les allumages à venir ne prouveraient rien. |
|  | RNG ind - 0.0 NM | – |  | Le compteur de distance (RNG) doit être à zéro avant les essais. |
|  | Slew scroll until disp index superimposed upon notch at start of next self-test pattern | – |  | On fait défiler la bande jusqu'à ce que son repère coïncide avec l'encoche de début du prochain motif d'autotest. Le motif imprimé sert de gabarit : la trace du test doit s'y inscrire, il faut donc placer la bande au bon endroit. |
|  | EMS FUNC - EMS TEST 2 | – |  | Essai 2 : l'instrument simule le début de la rentrée, avec une décélération d'environ 0,05 g. |
|  | Wait 10 sec | – |  | On attend 10 secondes, la durée d'un cycle d'essai. |
|  | .05 G lt - on (all others out) | – |  | Seul le voyant .05 G doit être allumé. La détection de l'entrée dans l'atmosphère fonctionne ; en vol réel, c'est elle qui déclenche le stylet et le défilement de la bande. |
|  | EMS FUNC - EMS TEST 3 | – |  | Essai 3 : l'instrument simule une rentrée trop plate, avec une décélération faible. |
|  | .05 G lt - on | – |  | Le voyant .05 G est allumé. |
|  | Lift vctr dn lt - on (10 sec after .05 G lt) | – |  | Dix secondes après l'allumage du .05 G, la décélération est jugée trop faible : le voyant de portance vers le bas doit s'allumer. En vol, il dirait d'orienter la portance vers le bas pour plonger plus fort. |
|  | Set RNG ind to 58.0 NM | – |  | On règle le compteur de distance sur 58,0 miles nautiques ; il servira à l'essai suivant. |
|  | EMS FUNC - EMS TEST 4 | – |  | Essai 4 : une rentrée simulée avec décélération, pendant laquelle on contrôle à la fois la trace sur la bande et le compteur de distance. |
|  | .05 G lt - on (all others out) | – |  | Seul le voyant .05 G est allumé. |
|  | G-V trace (during 10-sec period) within test pattern | – |  | Pendant les 10 secondes, le stylet trace la décélération en fonction de la vitesse (courbe G-V) et doit rester à l'intérieur du motif imprimé : c'est le contrôle de l'enregistreur graphique. |
|  | After 10 sec, G-V trace stops at lower right corner of test pattern | – |  | À la fin des 10 secondes, la trace doit s'arrêter dans le coin inférieur droit du motif : elle arrive donc à l'endroit prévu. |
|  | RNG ind (during 10-sec period) counts toward zero | – |  | Le compteur de distance décroît pendant les 10 secondes, comme le ferait un vaisseau qui se rapproche du point d'amerrissage. |
|  | After 10 sec, stops at 0.0 ± 0.2 NM | – |  | Il doit s'arrêter à zéro, à 0,2 mille nautique près. Parti de 58 NM, il n'y arrive que si l'intégration de la vitesse est correcte. |
|  | EMS FUNC - EMS TEST 5 | – |  | Essai 5 : l'instrument simule une décélération forte, celle d'une rentrée trop dure. |
|  | .05 G lt - on | – |  | Le voyant .05 G est allumé. |
|  | Lift vctr up lt - on (10 sec after .05 G lt) | – |  | Dix secondes plus tard, la décélération est jugée excessive : le voyant de portance vers le haut doit s'allumer. En vol, il dirait d'orienter la portance vers le haut pour pénétrer moins vite dans l'air dense. Avec l'essai 3, les deux sens de correction sont ainsi contrôlés. |
|  | RNG ind - resets to 0.0 NM | – |  | Le compteur de distance revient à zéro à ce stade de l'essai. |
|  | Scribe traces vert line = 9 G to 0.28 G & stops (trace within test pattern) | – |  | Le stylet trace une ligne verticale de 9 g à 0,28 g, puis s'arrête, à l'intérieur du motif. 9 g est le haut de l'échelle de l'enregistreur : on contrôle que le stylet couvre bien toute sa course. |
|  | EMS FUNC - RNG SET | – |  | On passe sur RNG SET. La feuille ne dit pas pourquoi à cet endroit ; c'est la fonction de réglage du compteur de distance, et elle prépare la suite de l'essai du stylet (interprétation). |
|  | EMS MODE - STBY | – |  | On met l'instrument en attente pour arrêter l'essai. |
|  | Scribe traces vert line from 0.28 G to 0.0 ± 0.1 G & stops | – |  | Le stylet redescend de 0,28 g à zéro, à 0,1 g près, puis s'arrête : son retour à zéro est juste. |
|  | All lt - out | – |  | Tous les voyants doivent être éteints : plus aucune simulation n'est en cours, l'instrument est revenu au repos. |

#### EMS off

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | EMS FUNC - OFF | – |  | Les essais sont finis : le sélecteur de fonction revient sur OFF. |
|  | GTA sw - OFF | – |  | On coupe l'enregistrement dans un fichier, qui n'a plus à tourner. |
|  | Close GTA cover | – |  | On rabat le cache de l'inverseur GTA pour qu'il ne soit pas manipulé par erreur. |

### Glycol Loop Checks

Pour que l'électronique et l'équipage ne surchauffent pas dans le vide, le vaisseau dispose de deux circuits de refroidissement à eau glycolée : le circuit primaire, utilisé en permanence, et le circuit secondaire, qui ne sert, d'après le manuel Block II, que si les performances du primaire se dégradent (l'évaporateur secondaire est pourtant utilisé volontairement à la rentrée). Les tests s'enchaînent dans cet ordre : on vérifie d'abord que le circuit de secours démarre bien, puis on le remet au repos, puis on active le circuit primaire. Un système de secours qu'on n'a jamais essayé n'a aucune valeur le jour où on en a besoin.

#### Sec Gly Loop Check

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | GLY TO RAD SEC vlv - NORM | 377 |  | Début du contrôle du circuit de refroidissement de secours. La vanne GLY TO RAD SEC est sur NORM : le glycol secondaire passe dans les radiateurs secondaires, configuration normale du circuit, pour que l'essai soit représentatif. |
|  | ECS IND sel - SEC | 2 |  | L'indicateur de l'ECS (système de contrôle de l'environnement) est mis sur SEC : les instruments affichent les mesures du circuit secondaire. |
|  | SEC COOL PUMP - AC1 | – |  | On démarre la pompe du circuit secondaire sur le courant alternatif AC1. Pour contrôler un circuit, on commence par le faire circuler. |
|  | ECS RAD TEMP SEC IN ind - 60 deg-97 deg | – |  | La température du fluide à l'entrée du radiateur secondaire doit être de 60 à 97 °F : le fluide circule et échange de la chaleur. |
|  | ECS RAD TEMP SEC OUT ind - 60 deg-70 deg (pegged) | – |  | À la sortie du radiateur, le fluide doit être entre 60 et 70 °F (l'aiguille peut être en butée basse). Une sortie plus chaude que l'entrée indiquerait un radiateur inactif. |
|  | SEC GLY EVAP TEMP OUT ind - 60 deg-75 deg (pegged) | – |  | À la sortie de l'évaporateur du circuit secondaire, le fluide doit être entre 60 et 75 °F (aiguille éventuellement en butée). L'évaporateur refroidit le fluide en laissant s'évaporer de l'eau dans le vide. |
|  | SEC GLY EVAP STM PRESS ind - 0.25 psi | – |  | La pression de vapeur de l'évaporateur doit être très basse, environ 0,25 psi : il ne travaille pas encore, ce qui est normal à ce stade. |
|  | SEC GLY DISCH PRESS ind - 39-51 psi | – |  | La pression de refoulement de la pompe doit être de 39 à 51 psi : la pompe pousse bien le fluide dans le circuit. |
|  | SEC ACCUM QTY - 30-50% | – |  | Le niveau de l'accumulateur du circuit secondaire doit être de 30 à 50 %. Cet accumulateur absorbe les variations de volume du fluide liées aux changements de température. |
|  | SEC COOL PUMP - AC2 | – |  | On bascule la pompe sur le courant alternatif AC2. Elle peut être alimentée par l'une ou l'autre ligne alternative, et il faut s'assurer que les deux marchent. |
|  | SEC GLY DISCH PRESS ind - 39-51 psi | – |  | On relit la pression de refoulement : si elle est dans la plage, la pompe tourne aussi sur AC2. |
|  | SEC COOL PUMP - OFF | – |  | On arrête la pompe secondaire : le circuit de secours n'a pas à tourner tant que le primaire fonctionne. |
|  | ECS IND sel - PRIM | – |  | L'indicateur de l'ECS revient sur le circuit primaire, que l'on va activer. |
|  | GLY TO RAD SEC vlv - BYP | 377 |  | La vanne GLY TO RAD SEC est mise sur BYPASS : le glycol secondaire contourne les radiateurs. C'est la position conservée pour le lancement ; les manuels fournis n'en donnent pas la raison. |

#### Prim Gly Loop Activation

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | GLY PUMPS - 2/AC1 | 4 |  | Le circuit primaire a deux pompes. On démarre la pompe 2 sur AC1 pour la tester seule. |
|  | PRI GLY DISCH PRESS ind - 37-50 psi | 2 |  | La pression de refoulement doit être de 37 à 50 psi : la pompe 2 pousse le fluide. |
|  | PRI ACCUM QTY - 25-50% | – |  | L'accumulateur du circuit primaire doit contenir 25 à 50 % de liquide : avec un niveau trop bas, le circuit pourrait manquer de fluide en vol. |
|  | GLY PUMPS - 1/AC1 | 4 |  | On passe sur la pompe 1, toujours sur AC1, pour la tester à son tour. |
|  | PRI GLY DISCH PRESS ind - 37-50 psi | 2 |  | La pression doit être de nouveau dans la plage : la pompe 1 est elle aussi opérationnelle, et les deux sont validées. |
|  | RAD FLOW CONT PWR - PWR | – |  | On alimente la commande du débit vers les radiateurs. Cette commande règle la quantité de fluide qui passe dans les radiateurs externes. |
|  | RAD FLOW CONT AUTO - 2 | – |  | On sélectionne la voie de régulation automatique n° 2, pour tester séparément chaque voie d'un dispositif doublé. |
|  | ECS RAD tb - 2 | – |  | Le témoin ECS RAD doit afficher « 2 » : la vanne a bien suivi la consigne et la voie 2 est en service. |
|  | RAD FLOW CONT AUTO - AUTO | – |  | On rétablit la position AUTO normale. |
|  | ECS RAD tb - gray | – |  | Le témoin repasse au gris : la régulation est de nouveau en mode automatique, sans position forcée. |
|  | RAD FLOW CONT PWR - off (ctr) | – |  | On coupe l'alimentation de la commande (centre) : plus rien ne peut modifier la vanne par erreur. |
|  | DIRECT O2 - just past half open | 7 |  | On ouvre la commande DIRECT O2 un peu au-delà de la moitié de sa course. Elle règle à la main le débit d'oxygène envoyé vers les combinaisons ; la ligne suivante donne le débit à obtenir. |
|  | O2 FLOW ind 0.4±0.1lb/h | 2 |  | Le débitmètre d'oxygène doit afficher 0,4 lb/h à 0,1 près : l'oxygène circule dans les circuits des combinaisons et la vanne est correctement réglée. |

### Standby inverter check

Les instruments à induction, les gyroscopes et les FDAI fonctionnent en courant alternatif, produit à partir du courant continu des batteries par des onduleurs. Il y en a trois pour deux lignes alternatives (AC1 et AC2). Un seul onduleur peut alimenter une ligne à la fois, pour ne pas avoir de conflit de phase. Cette séquence vérifie que l'onduleur de réserve peut remplacer celui de la ligne alternative 2, puis que l'on revient à la configuration normale : on place le remplaçant, on mesure la tension sur les trois phases, puis on rend la ligne à son onduleur d'origine et on mesure encore.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | C/W NORM - BOOST | 2 |  | On passe le système d'alarmes en BOOST, la configuration du lancement. Le bouton de gauche étant désactivé, l'alarme de ce test doit apparaître sur les boutons restants (panneaux 3 et 122). La feuille ne dit pas pourquoi ce test se fait en BOOST ; c'est probablement pour vérifier la configuration de lancement. |
|  | AC2 RSET - OFF | 3 |  | Début de l'essai de l'onduleur de réserve. L'inverseur AC2 RSET sur OFF désactive la surveillance de défaut du bus AC2, ce qui évite de déclencher la protection pendant les manipulations suivantes. |
|  | INV 3 - MNB | – |  | L'onduleur 3, la réserve, est alimenté par le bus principal B, qui alimente aussi l'onduleur 2. Il est prêt à le remplacer. |
|  | INV 2 AC2 - OFF | – |  | On déconnecte l'onduleur 2 de la ligne AC2. Une seule source doit alimenter une ligne à la fois : il faut retirer l'une avant de brancher l'autre. |
|  | INV 3 AC2 - on (up) | – |  | On connecte l'onduleur 3 à la ligne AC2 : il la prend en charge. |
|  | AC2 RSET - RSET | – |  | La position instable RSET réarme la surveillance de la ligne et acquitte les défauts que le changement a pu provoquer. |
|  | MASTER ALARM pb/lt (2) - on, push | 3.122 |  | Le changement d'onduleur déclenche l'alarme principale : les deux boutons actifs (panneaux 3 et 122) s'allument, on les acquitte en appuyant dessus. |
|  | C/W lts (34) - out | 2 |  | On vérifie qu'aucun des 34 voyants (14 à gauche, 20 à droite) ne reste allumé : l'alarme ne venait que de la commutation, sans panne réelle. |
|  | AC IND sel - BUS 2, ØA, B, C | 3 |  | On règle le voltmètre alternatif sur la ligne 2 et on lit les trois phases A, B et C. |
|  | AC VOLTS ind - 113-117 vac | – |  | Chaque phase doit être entre 113 et 117 V : c'est la plage de la feuille, autour de 115 V nominaux. Hors plage, les équipements alimentés risqueraient de mal fonctionner. |
|  | AC2 RSET - OFF | – |  | On remet la surveillance de la ligne AC2 sur OFF pour effectuer le changement inverse. |
|  | INV 3 AC2 - OFF | – |  | On déconnecte l'onduleur 3 de la ligne AC2 : son rôle de remplaçant est fini. |
|  | INV 2 AC2 - on (up) | – |  | On reconnecte l'onduleur 2 à la ligne AC2, sa configuration normale pour le vol. |
|  | AC2 RSET - RSET | – |  | On réarme la surveillance de la ligne. |
|  | MASTER ALARM pb/lt (2) - on, push | 3.122 |  | Ce nouveau changement déclenche une alarme, acquittée comme la précédente. |
|  | C/W lts (34) - out | 2 |  | On vérifie encore que tous les voyants sont éteints : la ligne est de nouveau saine. |
|  | INV 3 - OFF | 3 |  | On arrête l'onduleur 3, laissé en réserve et sans consommation. |
|  | AC IND sel - BUS 1 & 2, ØA, B, C | – |  | On lit maintenant les trois phases des deux lignes AC1 et AC2 : le voltmètre est réglé pour contrôler toute l'installation. |
|  | AC VOLTS ind - 113-117 vac | – |  | Chaque phase doit encore être entre 113 et 117 V : les deux lignes sont revenues à leur état normal. |
|  | C/W NORM - ACK | 2 |  | On replace le système d'alarmes sur ACK, comme à la fin du premier test. |

### FC Radiator & Float Bag Checks

Ces deux petits contrôles portent sur des circuits qui ne servent pas pendant le lancement mais dont le câblage doit être bon : la commande des radiateurs des piles à combustible, puis celle des ballons de flottaison qui redressent le module de commande après l'amerrissage. Dans les deux cas, on arme les disjoncteurs, on vérifie ce qu'il y a à vérifier, puis on remet les disjoncteurs en position ouverte pour que rien ne puisse se déclencher en vol par accident.

#### FC Rad Check

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | cb FC 1 RAD - close | 226 |  | Début du contrôle des radiateurs des piles à combustible. On arme le disjoncteur de la commande du radiateur de la pile 1. Les piles dégagent de la chaleur évacuée par des radiateurs passifs ; ce qui a besoin de courant, ce sont les vannes qui contournent une partie de leur surface (disjoncteur RAD/REACS de la pile, panneau 226). Sans courant, le commutateur FUEL CELL RADIATORS n'agit plus sur la vanne. |
|  | cb FC 2 RAD - close | – |  | Même disjoncteur pour la pile 2. |
|  | cb FC 3 RAD - close | – |  | Même disjoncteur pour la pile 3. |
|  | FC Rad tb (all) - grey | 3 |  | Chaque pile a son témoin, au-dessus de son commutateur FUEL CELL RADIATORS. Gris veut dire que la pile utilise son radiateur en entier, rayé qu'une partie (3/8) est contournée, ce qui correspond à la position EMER BYPASS. Les trois doivent être gris ici. Un témoin rayé n'est pas forcément une panne : il indique que le contournement est en service, et c'est au commutateur qu'on regarde pour savoir si c'est voulu. Ce que le manuel ne dit pas, c'est ce que le témoin montre quand le disjoncteur est ouvert ou si la commande n'est pas alimentée. |
|  | cb FC 1 RAD - open | 226 |  | Le contrôle fait, on rouvre le disjoncteur de la pile 1 : la configuration de départ est rétablie. |
|  | cb FC 2 RAD - open | – |  | On rouvre celui de la pile 2. |
|  | cb FC 3 RAD - open | – |  | On rouvre celui de la pile 3. |

#### Float Bag Check

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FLOAT BAG 1 - OFF | 8 |  | Contrôle de la commande des ballons de flottaison, qui redressent le module de commande après l'amerrissage. On met d'abord le commutateur du ballon 1 sur OFF, pour éviter tout gonflage involontaire quand on armera le disjoncteur. |
|  | FLOAT BAG 2 - OFF | – |  | Même précaution pour le ballon 2. |
|  | FLOAT BAG 3 - OFF | – |  | Même précaution pour le ballon 3. |
|  | cb FLOAT BAG 1 - close | – |  | On arme le disjoncteur du ballon 1 : son circuit de commande est alimenté. |
|  | cb FLOAT BAG 2 - close | – |  | Même chose pour le ballon 2. |
|  | cb FLOAT BAG 3 - close | – |  | Même chose pour le ballon 3. |
|  | FLOAT BAG 1 - VENT | – |  | On met le commutateur du ballon 1 sur VENT (mise à l'air), sa position de sécurité. La feuille ne demande aucune lecture ici : on vérifie surtout que le circuit répond à la commande. |
|  | FLOAT BAG 2 - VENT | – |  | Même chose pour le ballon 2. |
|  | FLOAT BAG 3 - VENT | – |  | Même chose pour le ballon 3. |
|  | cb FLOAT BAG 1 - open | – |  | On rouvre le disjoncteur du ballon 1 : sans alimentation, aucun gonflage n'est possible pendant le vol. |
|  | cb FLOAT BAG 2 - open | – |  | Même chose pour le ballon 2. |
|  | cb FLOAT BAG 3 - open | – |  | Même chose pour le ballon 3. Les ballons ne seront alimentés qu'après la rentrée. |

### LHEB ECS Valve Status

On entre dans la partie « configuration » de la checklist : au lieu de tester, on parcourt les panneaux de l'équipement de gauche (*Lower Equipment Bay*) pour placer chaque vanne du système de contrôle de l'environnement (ECS) dans sa position de départ. L'ordre suit l'organisation physique des tableaux et non une logique de fonctionnement : d'abord les circuits d'eau glycolée, puis l'oxygène et la pression, puis le tunnel, le débit des combinaisons et la température de la cabine.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | GLY TO RAD SEC vlv - BYP (verify) | 377 |  | On vérifie que la vanne GLY TO RAD SEC est toujours sur BYPASS, comme à la fin du test du circuit secondaire : le circuit de secours reste isolé des radiateurs pour le lancement. |
|  | PRIM ACCUM FILL - OFF | 379 |  | La vanne de remplissage de l'accumulateur primaire est fermée : elle sert au remplissage au sol, et ouverte elle pourrait modifier la quantité de fluide. |
|  | PRIM GLY ACCUM vlv - open (CCW) | 378 |  | La vanne de l'accumulateur du circuit primaire est ouverte (sens anti-horaire) : l'accumulateur est raccordé au circuit, maintient la pression et absorbe les variations de volume dues à la température. On ne le ferme qu'en cas de défaillance. |
|  | Open cool cont atten pnl | – |  | On ouvre le petit volet du panneau de commande du refroidissement pour accéder aux commandes qu'il protège. |
|  | SUIT HT EXCH PRIM GLY - FLOW | 382 |  | Le glycol primaire alimente l'échangeur de chaleur des combinaisons (position FLOW) : c'est lui qui refroidit l'air respiré par l'équipage. |
|  | SUIT FLOW RELF vlv - OFF | – |  | La vanne de décharge du débit des combinaisons est fermée (OFF) : tout le débit va vers l'équipage. |
|  | GLY EVAP IN TEMP vlv - MIN (CCW) | – |  | La vanne qui règle la température du glycol à l'entrée de l'évaporateur est tournée au minimum. Cette vanne est pilotée par un moteur en mode automatique, donc ce réglage n'est qu'une position de départ. |
|  | SUIT HT EXCH SEC GLY - FLOW | – |  | Le glycol secondaire est lui aussi relié à l'échangeur des combinaisons : si le primaire tombe en panne, le refroidissement des combinaisons continue. |
|  | EVAP H2O CONT PRIM - AUTO | – |  | L'arrivée d'eau à l'évaporateur du circuit primaire est en automatique : l'évaporateur ajuste son fonctionnement à la chaleur à évacuer. |
|  | EVAP H2O CONT SEC - AUTO | – |  | Même réglage pour l'évaporateur du circuit secondaire, prêt à prendre le relais. |
|  | H2O ACCUM 1 - RMTE | – |  | L'accumulateur d'eau 1 est sur RMTE (commande à distance), c'est-à-dire pilotée par le système et non à la main. |
|  | H2O ACCUM 2 - RMTE | – |  | Même réglage pour l'accumulateur d'eau 2. |
|  | Close cool cont atten pnl | – |  | On referme le volet pour protéger ces commandes de tout contact accidentel. |
|  | MAIN REG A vlv - open | 351 |  | On ouvre la section A du régulateur principal d'oxygène (panneau 351). Le Block II dit qu'il réduit la pression d'alimentation à 85-110 psig pour les composants du sous-système, et que le régulateur est double, normalement utilisé en parallèle : deux vannes à l'entrée permettent d'isoler l'une des deux sections en cas de panne. |
|  | MAIN REG B vlv - open | – |  | On ouvre la section B : les deux sections sont en parallèle et chacune peut prendre le relais de l'autre. |
|  | H2O/GLY TK REG sel - BOTH | – |  | Le sélecteur du régulateur qui pressurise les réservoirs d'eau et de glycol est sur BOTH : les deux voies sont utilisées. Cette pression pousse les liquides dans les canalisations, car la pesanteur ne le fait pas en orbite. |
|  | H2O/GLY TK RELF sel - BOTH | – |  | Même principe pour les soupapes de sécurité de ces réservoirs : les deux voies sont actives, ce qui protège contre une surpression. |
|  | EMER CAB PRESS sel - OFF | – |  | Le régulateur de pression d'urgence de la cabine est mis hors service. D'après mes connaissances générales, il ne sert qu'en cas de fuite de la cabine : il envoie alors un fort débit d'oxygène pour maintenir une pression minimale. |
|  | CAB REPRESS vlv - OFF (CCW) | – |  | La vanne de repressurisation de la cabine est fermée : elle ne sert qu'après une dépressurisation. |
|  | WASTE TK SERV vlv - CLOSE | 352 |  | La vanne d'entretien du réservoir d'eaux usées est fermée ; elle ne sert qu'aux opérations au sol. |
|  | PRESS RELF sel - 2 | – |  | On choisit la voie 2 du dispositif de décharge de pression, comme le demande la feuille pour le départ. |
|  | POT TK IN vlv - CLOSE | – |  | L'entrée du réservoir d'eau potable est fermée. Elle sera ouverte plus loin, pour la chloration de l'eau potable avant l'arrivée de l'équipage principal. |
|  | WASTE TK IN vlv - AUTO | – |  | L'entrée du réservoir d'eaux usées est en automatique : le réservoir collecte sans intervention. |
|  | PRESS EQUAL vlv - CLOSE | Fwd Hatch |  | La vanne d'égalisation de pression de l'écoutille avant est fermée : elle ne sert qu'à équilibrer la pression pour ouvrir l'écoutille. |
|  | TUNL VENT vlv - LM/CM dP | 12 |  | La vanne de ventilation du tunnel est placée sur la mesure de différence de pression entre le module lunaire et le module de commande. |
|  | LM/CM dP ind - 0.0 psi | – |  | L'indicateur doit afficher 0,0 psi : le tunnel est à la même pression que la cabine, sans fuite ni surpression. |
|  | RH SUIT FLOW vlv - FULL FLOW | 300 |  | La vanne de débit de la combinaison du siège de droite est ouverte à fond, pour ventiler et refroidir au maximum. |
|  | LH SUIT FLOW vlv - FULL FLOW | 301 |  | Même réglage pour le siège de gauche. |
|  | CTR SUIT FLOW vlv - FULL FLOW | 302 |  | Même réglage pour le siège central : les trois astronautes ont le même débit. |
|  | SEC CAB TEMP vlv - MAX COOL (CW) | 303 |  | La vanne de température cabine du circuit secondaire est tournée sur le refroidissement maximal. |

### LEB & Timer Panel 306

On passe à la baie d'équipements inférieure (*Lower Equipment Bay*, LEB) et au panneau des chronomètres. Le premier bloc met l'alimentation et l'éclairage dans leur état de départ, en commençant par la centrale inertielle qui doit chauffer longtemps avant le lancement. Le deuxième vérifie que le chronomètre de mission fonctionne. Le troisième règle les mesures de test et les réchauffeurs, et le dernier amène les commandes des optiques et de la télémesure en configuration de départ.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | UTIL PWR - OFF | 100 |  | La prise d'alimentation utilitaire est coupée : on ne branche rien de superflu sur les bus. |
|  | FLOOD DIM - 1 | – |  | On règle l'éclairage d'ambiance au niveau faible. |
|  | FLOOD FIXED - OFF | – |  | L'éclairage fixe est éteint. |
|  | G/N OPT PWR - OFF | – |  | Les optiques du guidage et de la navigation ne sont pas alimentées : on n'en a pas besoin avant la mise en orbite. |
|  | G/N IMU PWR - on (up) (guarded) | – |  | On alimente la centrale inertielle (IMU) avec l'inverseur protégé du panneau 100. Elle doit chauffer longtemps avant que ses gyroscopes soient stables, d'où une mise en route très tôt. D'après le manuel Block II, cet inverseur envoie le courant continu à la PSA pour l'ISS, les optiques et les alimentations des CDU ; le disjoncteur IMU HTR alimente le réglage de température de l'ISS et le disjoncteur COMPUTER les alimentations du CMC. La Startup Checklist décrit aussi cette mise sous tension, suivie de l'alignement. L'IMU doit avoir fonctionné au moins une heure avant que ses données inertielles soient valables, et le CMC doit être sous tension avant l'enclenchement de ses disjoncteurs. |
|  | RNDZ XPNDR PWR - HTR | – |  | Le transpondeur de rendez-vous est sur HTR : d'après le libellé, il est chauffé sans émettre. |
|  | NUMERICS LTS - as desired | – |  | L'éclairage des chiffres est laissé au gré de l'équipage : réglage de confort. |
|  | INTGL LTS - as desired | – |  | Même chose pour l'éclairage intégral des panneaux. |
|  | FLOOD LTS - OFF (CCW) | – |  | L'éclairage d'ambiance est éteint. |
|  | MSN TMR - RSET | 306 |  | On remet à zéro le chronomètre de mission pour tester son cycle de remise à zéro, démarrage et comptage. |
|  | MSN TMR ind - zero | – |  | L'affichage doit indiquer zéro : la remise à zéro a fonctionné. |
|  | MSN TMR - START | – |  | On démarre le chronomètre. |
|  | MSN TMR ind - counting up (verify) | – |  | L'affichage doit compter vers le haut : le chronomètre mesure bien le temps écoulé. |
|  | EVNT TMR START - STOP | – |  | On arrête le chronomètre d'événement, qui sert à chronométrer les phases du vol. |
|  | EVNT TMR START - ctr | – |  | Le commutateur de démarrage revient au centre, position neutre. |
|  | EVNT TMR RSET - RSET | – |  | On remet le chronomètre d'événement à zéro, pour qu'il parte de zéro le moment venu. |
|  | SYS TEST (LH) - 5 | 101 |  | Le panneau 101 permet de lire des mesures internes sur un voltmètre unique. Le sélecteur de gauche est mis sur 5 pour préparer une mesure. |
|  | SYS TEST (RH) - A | – |  | Le sélecteur de droite sur A complète le choix de la mesure. |
|  | SYS TEST ind - 1.1-1.9 vdc (SPS Oxid Feed 45F-75F) | – |  | La mesure choisie est la température de la ligne d'alimentation en oxydant du SPS : 1,1 à 1,9 V correspondent à 45-75 °F, d'après la feuille. Les ergols ne doivent ni geler ni surchauffer pour que le moteur s'allume à coup sûr. |
|  | SYS TEST (LH) - 4 | 101 |  | Le sélecteur de gauche passe sur 4. |
|  | SYS TEST (RH) - B | – |  | Celui de droite passe sur B. Aucune lecture n'est demandée ici : la feuille laisse simplement le sélecteur dans cette position. |
|  | RNDZ XPNDR TEST - OPR | – |  | Le sélecteur de test du transpondeur de rendez-vous est sur OPR, sa position de fonctionnement normal. |
|  | CM RCS HTRS - OFF | – |  | Les réchauffeurs des propulseurs du module de commande sont éteints : on n'en a pas besoin avant la rentrée. |
|  | WASTE H2O DUMP - HTR A | – |  | Le réchauffeur A est branché sur la buse de vidange des eaux usées, pour qu'elle ne gèle pas. |
|  | URINE DUMP - HTR A | – |  | Même réglage pour la buse de vidange de l'urine. |
|  | OPT ZERO - ZERO | 122 |  | Le sélecteur ZERO remet les axes des optiques à zéro, sur leur position de départ. |
|  | OPT TELTRUN - SLAVE TO SXT | – |  | L'axe de hauteur du télescope est asservi à celui du sextant : les deux optiques regardent dans la même direction. |
|  | OPT MODE - MAN | – |  | Le mode des optiques est manuel : elles ne bougent que sur ordre de l'équipage. |
|  | OPT COUPLING - DIR | – |  | Le couplage est direct : la commande agit directement sur les moteurs d'optique. |
|  | OPT SPEED - LO | – |  | La vitesse des moteurs est lente, ce qui permet des pointages fins. |
|  | COND LAMPS - ON | – |  | Les lampes de condition sont allumées. |
|  | UP TLM - ACCEPT | – |  | La télémesure montante est en position ACCEPT : le sol peut envoyer des données à l'ordinateur de bord avant le lancement, par exemple des mises à jour. C'est la liaison que P27 utilise (V70 à V73 : heure de décollage, blocs de mémoire, horloge). |
|  | SCI/UTIL PWR - OFF | 163 |  | L'alimentation des instruments scientifiques est coupée. |

### RHEB & Panel 601

Ici on s'occupe de la baie d'équipements de droite (*Right-Hand Equipment Bay*, RHEB) : les rangées de disjoncteurs. La règle posée par la checklist est « tout fermé sauf » une liste d'exceptions. On commence donc par armer l'ensemble du panneau, puis on rouvre les quelques disjoncteurs qui doivent rester ouverts. Ces exceptions sont les circuits dangereux ou inutiles avant le vol, en particulier les connexions de secours entre batteries, la pyrotechnie et la commande d'arrêt des piles à combustible, qu'on ne veut surtout pas pouvoir déclencher par erreur.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | cb pnl 225 - all closed except | 225 |  | Début de la configuration des disjoncteurs de la baie de droite. La règle est « tout armé sauf » une liste : on arme tous ceux du panneau 225 sauf ceux qui suivent. |
|  | cb HI GAIN ANT FLT BUS - open | – |  | Le bus de vol de l'antenne à grand gain reste coupé : l'antenne ne servira qu'une fois en orbite. |
|  | cb HI GAIN ANT GRP 2 - open | – |  | Le groupe 2 de l'antenne à grand gain reste coupé pour la même raison. |
|  | cb pnl 226 - all closed except | 226 |  | On arme tous les disjoncteurs du panneau 226 sauf ceux qui suivent. |
|  | cb FC 1 RAD - open | – |  | La commande de radiateur de la pile 1 est rouverte : on l'a testée plus haut et on la laisse hors circuit. |
|  | cb FC 2 RAD - open | – |  | Même chose pour la pile 2. |
|  | cb FC 3 RAD - open | – |  | Même chose pour la pile 3. |
|  | cb FC 1 REACS - open | – |  | Le disjoncteur des vannes de réactifs de la pile 1 (panneau 226) reste ouvert. Le Block II explique le montage : avant le lancement, l'inverseur FC REACS VALVES est sur LATCH, ce qui maintient les vannes de réactifs ouvertes pendant la montée, et les trois disjoncteurs REACS sont ouverts pendant la préparation. Ainsi les inverseurs REACTANTS ne peuvent pas fermer ces vannes par erreur, ce qui couperait la pile en hydrogène et en oxygène. Voir EPS.md. |
|  | cb FC 2 REACS - open | – |  | Même précaution pour la pile 2. |
|  | cb FC 3 REACS - open | – |  | Même précaution pour la pile 3. |
|  | cb COAS/TUNL LTG MNB - open | – |  | Le disjoncteur de l'éclairage du collimateur de visée (COAS) et du tunnel reste ouvert : on n'en a pas besoin pour l'instant. |
|  | cb pnl 229 - all closed except | 229 |  | On arme tous les disjoncteurs du panneau 229 sauf ceux qui suivent. |
|  | cb MN REL PYRO A - open | – |  | Le disjoncteur de la voie A de l'alimentation pyrotechnique de la libération principale (MN REL, comme l'interrupteur MN Rel du tableau 2) reste ouvert. Interprétation du libellé : les charges pyrotechniques sont les circuits les plus dangereux, leur alimentation reste coupée tant qu'on ne s'en sert pas. |
|  | cb MN REL PYRO B - open | – |  | Même précaution pour la voie B. |
|  | cb O2 VAC ION PUMPS MNA - open | – |  | La pompe ionique à vide de l'oxygène (voie MNA) reste hors tension. Elle sert, d'après mes connaissances générales, à maintenir le vide d'isolation d'un réservoir. |
|  | cb O2 VAC ION PUMPS MNB - open | – |  | Même chose pour la voie MNB. |
|  | cb pnl 250 - all closed except | 250 |  | On arme tous les disjoncteurs du panneau 250 sauf ceux qui suivent. Ce panneau regroupe des liaisons entre les batteries et les bus. |
|  | cb BAT BUS A TO PYRO BUS TIE - open | – |  | La liaison de secours entre le bus batterie A et le bus pyrotechnique A reste ouverte : on ne s'en servirait que si la batterie pyrotechnique était défaillante. |
|  | cb BAT BUS B TO PYRO BUS TIE - open | – |  | Même précaution côté B. |
|  | cb BAT C TO BAT BUS A - open | – |  | La batterie C est la batterie de secours : on la garde isolée du bus batterie A, donc pleinement chargée. Elle ne sera connectée qu'en cas de besoin. |
|  | cb BAT C TO BAT BUS B - open | – |  | Même précaution côté bus B. |
|  | OVBD DRAIN vlv - OFF | 251 |  | La vanne de vidange par-dessus bord est fermée. |
|  | BAT VENT vlv - CLOSE | 252 |  | La vanne d'évent des batteries est fermée : on ne l'ouvre que si la pression monte dans leur compartiment. |
|  | WASTE STOWAGE VENT vlv - VENT | – |  | L'évent du compartiment de stockage des déchets est ouvert, pour évacuer les gaz de ce volume vers l'extérieur. |
|  | (Display panel 600-602) | Side Hatch |  | On fait apparaître le sous-tableau 600-602 à l'écran pour accéder à sa vanne (opération propre à NASSP). |
|  | REPRESS O2 - CLOSE | 601 |  | La vanne d'oxygène de repressurisation est fermée. |
|  | (Hide panel 600-602) | – |  | On masque de nouveau le sous-tableau. |

### ORDEAL switch position check

L'ORDEAL (*Orbital Rate Display – Earth And Lunar*) est un système qui pilote le FDAI, la boule d'attitude du tableau de bord, de façon à afficher l'attitude par rapport à la Terre ou à la Lune en orbite. Pendant le lancement, on n'en a pas besoin : les deux FDAI doivent rester en mode inertiel et l'ORDEAL doit être éteint. Cette courte séquence contrôle que les interrupteurs sont dans cette position.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FDAI 1 sw - INRTL | 13 |  | L'ORDEAL (Orbital Rate Display – Earth And Lunar) sert à afficher sur le FDAI l'attitude par rapport à la Terre ou à la Lune en orbite. Pour le lancement, le FDAI 1 doit rester en mode inertiel : il affiche l'attitude par rapport à la plate-forme de référence. |
|  | FDAI 2 sw - INRTL | – |  | Même position pour le FDAI 2. |
|  | EARTH/LUNAR - PWR OFF | – |  | Le sélecteur Terre/Lune est sur PWR OFF : l'ORDEAL est hors tension. |
|  | ALT SET cont - as desired | – |  | Le réglage d'altitude de l'ORDEAL est laissé à volonté, puisque le système est éteint. |
|  | LTG - OFF | – |  | L'éclairage de l'ORDEAL est éteint. |
|  | MODE - HOLD/FAST | – |  | Le mode est HOLD/FAST, sa position de repos. |
|  | SLEW - ctr | – |  | Le commutateur d'avance est au centre, donc sans effet. |

### LH Couch Checks

On quitte les baies d'équipement pour les tableaux situés autour du siège de gauche. Cette partie est la plus longue de la checklist : valves de l'ECS, panneaux latéraux, tableau principal (MDC) de gauche et propulseurs de contrôle d'attitude (RCS).

#### LH ECS Vlv Stat

Retour aux vannes de l'ECS, cette fois côté gauche, pour l'oxygène, la pression de cabine et le circuit de glycol.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SRG TK RELF vlv - open (CW) | 375 |  | La soupape de décharge du réservoir tampon d'oxygène est ouverte, donc active. D'après mes connaissances générales, ce réservoir sert à la rentrée et la soupape le protège d'une surpression. |
|  | PLVC sw - NORM | 376 |  | Le commutateur PLVC est sur NORM, son fonctionnement normal. Les manuels fournis n'expliquent pas ce sigle. |
|  | DEMAND REG sel - BOTH | 380 |  | Le détendeur de demande qui alimente les combinaisons en oxygène a deux sections ; on utilise les deux, pour la redondance. |
|  | SUIT TEST vlv - OFF | – |  | La vanne SUIT TEST est sur OFF. Le Block II explique qu'elle sert à pressuriser ou dépressuriser le circuit des combinaisons à débit contrôlé pour tester leur étanchéité : PRESS monte à environ 4 psi au-dessus de la cabine en au moins 75 secondes, DEPRESS les dépressurise en au moins 75 secondes, et OFF fait retomber la pression immédiatement. |
|  | SUIT RETURN vlv - close (push) | – |  | La vanne de retour des combinaisons est fermée en poussant le levier. Les manuels fournis ne détaillent pas cette vanne. |
|  | PRIM GLY TO RAD - NORM | 325 |  | La vanne qui envoie le glycol primaire vers les radiateurs est sur NORM : le glycol passe dans les radiateurs. La vanne poussée laisse passer le glycol dans les radiateurs, tirée elle les contourne. La checklist de lancement la tirera sur BYPASS à T-00:02:00 : pendant la montée, les radiateurs sont chauffés par le frottement aérodynamique, et le contournement évite que cette chaleur s'ajoute à la charge thermique du module de commande (le manuel Block II cite environ 75 secondes avant le lancement ; la feuille d'Apollo 8 donne T-00:02:00). |
|  | CAB PRESS RELF vlv (LH) - BOOST/ENTRY | – |  | La soupape de décharge de la cabine (côté gauche) est mise sur BOOST/ENTRY, sa position pour la montée et la rentrée. D'après mes connaissances générales, elle ne laisse alors sortir l'air que si la cabine dépasse nettement la pression extérieure : au sol rien ne sort, et la cabine se vide progressivement pendant la montée. La procédure d'Apollo 7 la remet sur NORMAL après le lancement. |
|  | CAB PRESS RELF vlv (RH) - BOOST/ENTRY | – |  | Même réglage pour la soupape de droite : les deux sont redondantes. |
|  | GLY RSVR IN vlv - OPEN | 326 |  | L'entrée du réservoir de glycol est ouverte. Le glycol refroidi par le matériel au sol traverse ce réservoir, qui augmente la quantité de liquide froid disponible comme puits de chaleur pendant la montée (manuel Block II). Après la mise en orbite, le réservoir est isolé de la boucle pour garder une réserve en cas de fuite. |
|  | GLY RSVR OUT vlv - OPEN | – |  | La sortie du réservoir est ouverte aussi, pour que le fluide puisse le traverser. |
|  | GLY RSVR BYP vlv - CLOSE | – |  | La vanne de contournement du réservoir est fermée : le fluide est forcé de passer par lui. En vol normal, c'est l'inverse. |
|  | SM O2 SUP vlv - ON | – |  | L'arrivée d'oxygène du module de service vers le module de commande est ouverte : elle alimente la cabine et les combinaisons. |
|  | SRG TK O2 vlv - ON | – |  | Le réservoir tampon d'oxygène est raccordé au circuit : il fournira la réserve pour la rentrée. |
|  | REPRESS PKG vlv - ON | – |  | La vanne du paquet d'oxygène de repressurisation est ouverte : cette réserve de secours est disponible pour remettre la cabine en pression en cas de besoin. |

#### LH Side Pnls

Tableaux latéraux gauches. On y éteint tout ce qui ne sert pas au lancement (viseur, prises, balises d'après amerrissage), on met les 16 commandes de propulseurs automatiques à zéro, on sécurise les circuits pyrotechniques, on ouvre les disjoncteurs dangereux du panneau 8 et enfin on met sous tension et on configure le système de stabilisation et de contrôle (SCS) du panneau 7, qui chauffera ses gyroscopes pendant l'attente.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | COAS PWR - OFF | 15 |  | Le viseur optique COAS, qui sert à pointer lors des rendez-vous, est éteint : il ne sert qu'en orbite. |
|  | UTIL PWR - OFF | – |  | La prise utilitaire de ce panneau est coupée, pour ne pas charger les bus sans nécessité. |
|  | PL BCN LT - off (ctr) | – |  | Le feu à éclats utilisé après l'amerrissage reste éteint (position centrale) : il servira à la récupération. |
|  | DYE MARKER - off (down) (guarded) | – |  | Le marqueur colorant, qui teint l'eau pour repérer la capsule après l'amerrissage, est désactivé. Le cache de protection évite qu'on le déclenche par erreur. |
|  | PL VENT - OFF | – |  | La ventilation d'après-amerrissage est arrêtée : elle ne sert qu'une fois la capsule dans l'eau. |
|  | AUTO RCS A/C ROLL A1 - OFF | 8 |  | Les 16 inverseurs AUTO RCS SELECT choisissent, pour chacun des 16 propulseurs du module de service, le bus qui alimente sa commande automatique : MNA vers le haut, MNB vers le bas, centre pour OFF. Ils sont d'abord tous mis à OFF ; l'équipage principal en réactivera douze sur le bus A avant le lancement, les quatre propulseurs de roulis A/C restant coupés. On commence par les propulseurs de roulis des groupes A et C, ici A1. |
|  | AUTO RCS A/C ROLL C1 - OFF | – |  | Même chose pour le propulseur C1. |
|  | AUTO RCS A/C ROLL A2 - OFF | – |  | Même chose pour le propulseur A2. |
|  | AUTO RCS A/C ROLL C2 - OFF | – |  | Même chose pour le propulseur C2. |
|  | AUTO RCS B/D ROLL B1 - OFF | – |  | On passe aux propulseurs de roulis des groupes B et D, en commençant par B1. |
|  | AUTO RCS B/D ROLL D1 - OFF | – |  | Même chose pour D1. |
|  | AUTO RCS B/D ROLL B2 - OFF | – |  | Même chose pour B2. |
|  | AUTO RCS B/D ROLL D2 - OFF | – |  | Même chose pour D2. |
|  | AUTO RCS PITCH A3 - OFF | – |  | Les propulseurs de tangage (groupes A et C) sont désactivés, en commençant par A3. |
|  | AUTO RCS PITCH C3 - OFF | – |  | Même chose pour C3. |
|  | AUTO RCS PITCH A4 - OFF | – |  | Même chose pour A4. |
|  | AUTO RCS PITCH C4 - OFF | – |  | Même chose pour C4. |
|  | AUTO RCS YAW B3 - OFF | – |  | Les propulseurs de lacet (groupes B et D) sont désactivés, en commençant par B3. |
|  | AUTO RCS YAW D3 - OFF | – |  | Même chose pour D3. |
|  | AUTO RCS YAW B4 - OFF | – |  | Même chose pour B4. |
|  | AUTO RCS YAW D4 - OFF | – |  | Même chose pour D4. Les 16 inverseurs sont à OFF : aucun propulseur ne peut être commandé automatiquement, par erreur, avant la réactivation par l'équipage principal. |
|  | FLOOD DIM - 1 | – |  | On règle l'éclairage d'ambiance au niveau faible. |
|  | FLOOD FIXED - OFF | – |  | L'éclairage fixe est éteint. |
|  | NUMERICS LTS - as desired | – |  | L'éclairage des affichages numériques est laissé au gré de l'équipage. |
|  | FLOOD LTS - as desired | – |  | Même chose pour l'éclairage d'ambiance. |
|  | INTGL LTS - as desired | – |  | Même chose pour l'éclairage intégré des panneaux. |
|  | SECS LOGIC 1 - OFF | – |  | Le SECS (Sequential Events Control System) déclenche les événements pyrotechniques, comme les séparations et les parachutes. On coupe d'abord sa logique de commande, voie 1. |
|  | SECS LOGIC 2 - OFF | – |  | Même chose pour la voie 2. |
|  | SECS PYRO ARM A - SAFE | – |  | La ligne d'armement A des charges pyrotechniques est sur SAFE : aucune charge ne peut partir. |
|  | SECS PYRO ARM B - SAFE | – |  | Même chose pour la ligne B. Pour déclencher une charge il faut deux barrières successives, la logique puis l'armement : on les ouvre donc toutes les deux. |
|  | cb SPS PITCH 1 BAT A - close | – |  | On arme le disjoncteur qui alimente, depuis la batterie A, le circuit du moteur de cardan de tangage 1 du SPS. Les moteurs eux-mêmes restent arrêtés plus loin ; le disjoncteur ne fait que préparer leur alimentation. |
|  | cb SPS YAW 1 BAT A - close | – |  | Même chose pour le circuit du moteur de cardan de lacet 1. |
|  | cb pnl 8 - all closed except | – |  | On arme tous les disjoncteurs du panneau 8 sauf la liste qui suit. |
|  | cb CM RCS HTRS MNA - open | – |  | Les réchauffeurs des propulseurs du module de commande (voie MNA) restent hors circuit : ils ne servent qu'avant la rentrée. |
|  | cb CM RCS HTRS MNB - open | – |  | Même chose pour la voie MNB. |
|  | cb FLOAT BAG 1 - open | – |  | Les disjoncteurs des trois ballons de flottaison sont rouverts, comme à la fin du test des ballons : aucun gonflage n'est possible avant la fin de la mission. |
|  | cb FLOAT BAG 2 - open | – |  | Même chose pour le ballon 2. |
|  | cb FLOAT BAG 3 - open | – |  | Même chose pour le ballon 3. |
|  | cb SECS LOGIC A BAT A - open | – |  | La logique pyrotechnique voie A est privée de courant : aucun déclenchement n'est possible. L'équipage principal l'armera plus tard, dans le bloc d'abandon sur le pas de tir. |
|  | cb SECS LOGIC B BAT B - open | – |  | Même chose pour la voie B. |
|  | cb SECS ARM A BAT A - open | – |  | L'armement de la voie A est coupé lui aussi : c'est la deuxième barrière. |
|  | cb SECS ARM B BAT B - open | – |  | Même chose pour la voie B. |
|  | cb DOCK PROBE MNA - open | – |  | L'alimentation de la sonde d'amarrage est coupée : on ne s'amarrera qu'en orbite. |
|  | cb DOCK PROBE MNB - open | – |  | Même chose pour la deuxième voie. |
|  | EDS PWR - OFF | 7 |  | Le système de détection d'urgence du lanceur (EDS) n'est pas alimenté : l'équipage de secours n'a pas à le mettre en service, ce sera fait plus tard. |
|  | TVC SERVO PWR 1 - OFF | – |  | Les servomoteurs de poussée vectorielle (TVC) qui orientent la tuyère du SPS sont coupés (voie 1) : le SPS ne tire pas avant l'orbite. |
|  | TVC SERVO PWR 2 - OFF | – |  | Même chose pour la voie 2. |
|  | FDAI/GPI POWER - BOTH | – |  | Les deux horizons FDAI et les indicateurs de position des cardans sont alimentés par les deux sources, pour avoir une redondance dès le départ. |
|  | LOGIC 2/3 PWR - on (up) | – |  | On alimente les logiques 2 et 3 du système de stabilisation et de contrôle (SCS). Les manuels fournis ne détaillent pas ces circuits ; on suppose qu'ils sont nécessaires aux commandes SCS qui suivent (interprétation). |
|  | SCS ELEC PWR - GDC/ECA | – |  | On met sous tension le coupleur des gyroscopes (GDC) et l'électronique de commande ECA. Le GDC fournit les attitudes au SCS ; l'ECA traduit les ordres du manche en commandes de propulseurs. |
|  | SIG COND/DR BIAS PWR 1 - AC1 | – |  | On alimente en courant alternatif AC1 les conditionneurs de signaux et la polarisation des instruments du SCS. |
|  | SIG COND/DR BIAS PWR 2 - AC2 | – |  | Même chose depuis la ligne AC2, pour la redondance. |
|  | BMAG PWR 1 - WARMUP | – |  | Les BMAG sont les gyroscopes du SCS, qui mesurent les vitesses de rotation du vaisseau. La position WARMUP les chauffe avant de les mettre en service : un gyroscope doit être à température pour être précis. Voie 1. |
|  | BMAG PWR 2 - WARMUP | – |  | Même chose pour la voie 2. Ils seront mis en service plus tard, une fois chauffés. |

#### LH MDC & Pnls 600-604

Le tableau principal de gauche (MDC), où se trouvent presque toutes les commandes du pilote : orientation du vaisseau, moteur principal, séquenceurs de rentrée et d'abandon, système d'alerte du lanceur. Presque tous les réglages demandés ici sont l'état de départ de la montée : ils sont posés avant le décollage pour qu'aucune manœuvre ne soit à faire dans les premières minutes.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CMC ATT - IMU | 1 |  | L'attitude affichée sur les FDAI par l'ordinateur de bord est prise sur la centrale inertielle (IMU), la référence la plus précise, et non sur les gyroscopes du SCS. |
|  | ACCEL - check (+1 G) | – |  | L'accéléromètre du tableau doit indiquer +1 g : au sol, le vaisseau subit la pesanteur terrestre. S'il n'affiche pas 1 g, l'instrument est défaillant. |
|  | FDAI SCALE - 5/1 | – |  | Les aiguilles des FDAI ont une pleine échelle de 5° pour les erreurs d'attitude et de 1°/s pour les vitesses de rotation : c'est la sensibilité la plus fine. |
|  | FDAI SEL - 1/2 | – |  | Les deux FDAI sont sélectionnés ensemble. |
|  | FDAI SOURCE - CMC | – |  | La source des aiguilles d'erreur est l'ordinateur de bord. |
|  | ATT SET - GDC | – |  | Les molettes de consigne d'attitude agissent sur les gyroscopes du GDC. |
|  | MAN ATT ROLL - RATE CMD | – |  | En roulis, le manche de rotation commande une vitesse de rotation (RATE CMD) : plus on l'incline, plus la rotation est rapide, et elle s'arrête quand on le lâche. |
|  | MAN ATT PITCH - ACCEL CMD | – |  | En tangage, l'inverseur est sur ACCEL CMD : le manche commande directement une accélération angulaire, sans amortissement de vitesse. C'est le réglage de la feuille ; les manuels n'expliquent pas pourquoi cet axe diffère des deux autres. La checklist de lancement passera ensuite les trois axes sur ACCEL CMD après l'éjection de la tour. |
|  | MAN ATT YAW - RATE CMD | – |  | En lacet, comme en roulis, le manche commande une vitesse de rotation. |
|  | LIM CYCLE - OFF | – |  | Le mode d'économie « cycle limite » du SCS est désactivé : il est inutile pendant la montée. |
|  | ATT DBD - MIN | – |  | La zone morte d'attitude est réglée au minimum pour que le maintien d'attitude soit le plus précis possible. |
|  | RATE - HI | – |  | La plage de vitesse de rotation est sur HIGH, le réglage prévu pour le lancement par le manuel. Les valeurs numériques ne sont pas détaillées. |
|  | THC PWR - ON (up) | – |  | On alimente le contrôleur manuel de translation (THC), qui sert à pousser le vaisseau avec les propulseurs RCS, par exemple pour les séparations. |
|  | RHC PWR NORM 1 - AC/DC | – |  | On alimente le contrôleur manuel de rotation (RHC) par sa voie normale 1. |
|  | RHC PWR NORM 2 - AC/DC | – |  | Même chose pour la voie normale 2. |
|  | RHC PWR DIR 1 - OFF | – |  | La voie directe 1 reste coupée : ce mode de secours fait agir le manche directement sur les propulseurs, et on ne s'en sert pas au départ. La checklist de lancement la mettra en service. |
|  | RHC PWR DIR 2 - OFF | – |  | Même chose pour la voie directe 2. |
|  | SC CONT - SCS | – |  | La commande du vaisseau est donnée au SCS : c'est lui qui pilote si l'équipage doit prendre la main. |
|  | CMC MODE - FREE | – |  | L'ordinateur est en mode libre (FREE) : il ne maintient pas d'attitude, il surveille. |
|  | BMAG MODE ROLL - RATE 2 | – |  | BMAG MODE sur RATE 2 : la vitesse de rotation de roulis est prise sur le gyroscope BMAG 2. Les trois axes sont réglés de la même façon ; la checklist de lancement les passera sur RATE 1. |
|  | BMAG MODE PITCH - RATE 2 | – |  | Même réglage en tangage. |
|  | BMAG MODE YAW - RATE 2 | – |  | Même réglage en lacet. |
|  | SPS THRUST - NORM | – |  | Le sélecteur de poussée du SPS est en fonctionnement normal : l'allumage ne peut se faire que par les voies normales. |
|  | dV THRUST A - OFF (guarded) | – |  | L'inverseur ∆V THRUST A est un inverseur d'armement du SPS ; il est sur OFF et protégé par un cache. Aucun allumage normal n'est possible, et on évite qu'un geste malheureux ne l'arme. |
|  | dV THRUST B - OFF (guarded) | – |  | Même position pour l'inverseur B : les deux chaînes sont indépendantes. |
|  | SPS GMBL PITCH tw - 0 | – |  | La molette de trim de tangage du SPS est à zéro : la tuyère est dans l'axe. |
|  | SPS GMBL YAW tw - 0 | – |  | Même chose en lacet. |
|  | ATT SET ROLL tw - 162 deg | – |  | La molette de consigne de roulis est à 162°, l'attitude de départ lue sur le FDAI au pas de tir. Ce chiffre vaut 90° plus l'azimut de lancement : la procédure de pré-lancement cite 72,12° comme exemple pour AS-503, ce qui est cohérent. |
|  | ATT SET PITCH tw - 90 deg | – |  | Le tangage est à 90° : la fusée est verticale au départ. |
|  | ATT SET YAW tw - 0 deg | – |  | Le lacet est à 0°. |
|  | SCS TVC PITCH - RATE CMD | – |  | Le contrôle de poussée vectorielle du SPS en tangage est sur RATE CMD, en commande de vitesse. |
|  | SCS TVC YAW - RATE CMD | – |  | Même chose en lacet. |
|  | GMBL MOT P1 - OFF | – |  | Le moteur de cardan de tangage 1 du SPS est arrêté. Il ne sera démarré que pendant la montée : la checklist de lancement le met en route après l'allumage du deuxième étage. |
|  | GMBL MOT Y1 - OFF | – |  | Même chose pour le lacet 1. |
|  | GMBL MOT P2 - OFF | – |  | Même chose pour le tangage 2. |
|  | GMBL MOT Y2 - OFF | – |  | Même chose pour le lacet 2. |
|  | dV CG - LM/CSM | – |  | Le réglage de centre de gravité est sur LM/CSM : le vaisseau a la masse du CSM avec un module lunaire. Apollo 8 n'emporte pas de vrai module lunaire mais un lest qui en simule la masse. |
|  | ELS LOGIC - OFF (guarded) | – |  | La logique de l'ELS (Earth Landing System, le séquenceur de rentrée : bouclier avant, parachutes) n'est pas alimentée : rien ne peut se déclencher. |
|  | ELS AUTO - AUTO | – |  | Le séquençage automatique est sur AUTO, son état normal ; il ne fonctionne que si la logique de la ligne précédente est alimentée. |
|  | CM RCS LOGIC - OFF | – |  | La logique des propulseurs du module de commande est coupée. L'équipage principal l'alimentera avant le lancement, dans le bloc Pad Abort Enable, pour qu'elle serve en cas d'abandon, puis à la rentrée. |
|  | CM PRPLNT DUMP - OFF (guarded) | – |  | La vidange des ergols des propulseurs du module de commande est désactivée : elle n'a lieu que près de l'amerrissage. |
|  | CM PRPLNT PURG - off (down) (guarded) | – |  | La purge des propulseurs du module de commande, qui rejette de l'hélium, est désactivée. |
|  | IMU CAGE - off (down) (guarded) | – |  | Le verrouillage mécanique de la centrale inertielle est désactivé : elle doit être libre pour fonctionner. |
|  | EMS ROLL - OFF | – |  | L'indicateur de roulis de l'EMS est éteint. |
|  | .05g sw - OFF | – |  | L'interrupteur de détection des 0,05 g de l'EMS est désactivé : ce seuil ne sert qu'à la rentrée. |
|  | a/Pc IND sw - a | – |  | L'indicateur double LV α / SPS Pc est sur α : il montre l'angle d'attaque du lanceur. |
|  | a/Pc Indicator - zero | – |  | L'indicateur doit afficher zéro : la fusée est immobile et la mesure est à l'origine. |
|  | LV IND/GPI sw - GPI | – |  | L'indicateur du lanceur est sur GPI : les jauges montrent la position des cardans du SPS. |
|  | TVC GMBL DR PITCH - AUTO | – |  | L'entraînement du cardan de tangage est en mode automatique. |
|  | TVC GMBL DR YAW - AUTO | – |  | Même chose en lacet. |
|  | EVNT TMR START - ctr | – |  | Le commutateur de démarrage du chronomètre d'événement est au centre. |
|  | EVNT TMR RSET - up (ctr) | – |  | Le commutateur de remise à zéro est au repos. |
|  | SUIT CAB dP ind - > +2.0 inH2O | 2 |  | La pression dans les combinaisons doit dépasser celle de la cabine d'au moins 2 pouces d'eau. Cet écart positif empêche l'air de la cabine d'entrer dans les circuits des combinaisons ; sa disparition ferait suspecter une fuite. |
|  | O2 FLOW ind - 0.4±0.1 lb/hr (not pegged) | – |  | Le débit d'oxygène doit être de 0,4 lb/h à 0,1 près, sans que l'aiguille soit en butée : l'oxygène circule et le réglage est correct. |
|  | PROBE EXTD/REL tb (2) - gray | – |  | Les deux témoins de la sonde d'amarrage sont gris : la sonde est repliée et verrouillée. |
|  | DOCK PROBE EXTD/REL - OFF | – |  | La commande de sortie de la sonde est neutre. |
|  | DOCK PROBE RETRACT PRIM - OFF | – |  | La commande de rétraction principale est neutre. |
|  | DOCK PROBE RETRACT SEC - OFF | – |  | La commande de rétraction secondaire est neutre : aucune action n'est possible sur la sonde avant l'amarrage. |
|  | EXT RUN/EVA LTS - OFF | – |  | Les feux extérieurs de course et de sortie extravéhiculaire sont éteints. |
|  | EXT RNDZ LTS - off (ctr) | – |  | Les feux extérieurs de rendez-vous sont éteints. |
|  | TUNL LTS - OFF | – |  | L'éclairage du tunnel d'accès au module lunaire est éteint. |
|  | LM PWR - OFF | – |  | L'alimentation du module lunaire est coupée : il n'en a pas besoin en vol de transit. |
|  | UP TLM CM - ACPT | – |  | Le module de commande accepte les données du sol sur la liaison montante : le sol peut envoyer des données à l'ordinateur de bord. L'équipage principal le mettra sur BLOCK pour le lancement. |
|  | UP TLM IU - BLOCK | – |  | Les données destinées au lanceur sont bloquées. Ce commutateur est sans effet sur le vol dans NASSP. |
|  | CM RCS PRESS - off (down) (guarded) | – |  | La pressurisation des propulseurs du module de commande n'est pas déclenchée : elle n'a lieu qu'avant la rentrée ou lors d'un abandon. |
|  | SM RCS IND sw - PRPLNT QTY | – |  | L'indicateur des propulseurs du module de service est sur la quantité d'ergols. |

#### RCS Status Check

On vérifie l'état des deux systèmes de propulseurs d'attitude (*Reaction Control System*, RCS) : les 16 du module de service (quatre groupes A, B, C et D) et ceux du module de commande, utilisés lors de la rentrée mais aussi lors d'un abandon pendant la montée. La séquence suit toujours la même logique : état des vannes, pression d'hélium qui pousse les ergols, pression de carburant, température, quantité. On contrôle ainsi que les réservoirs sont pleins, pressurisés et à bonne température avant de se fier à eux. Le témoin « bp » (*barber pole*) est le témoin à rayures noires et blanches qui indique une vanne fermée.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SM RCS He 1 tb (4) - bp | – |  | Début du contrôle des propulseurs d'attitude (RCS). Les quatre témoins de la vanne d'hélium n° 1 des groupes A à D doivent être en barber pole : les vannes sont fermées, le gaz de pressurisation ne circule pas encore. |
|  | SM RCS He 2 tb (4) - bp | – |  | Même contrôle pour la vanne n° 2 : les deux lignes d'hélium sont fermées sur chaque groupe. |
|  | SM RCS PRIM PRPLNT tb (4) - bp | – |  | Les vannes de carburant primaire sont fermées pour les quatre groupes : aucun ergol n'arrive aux propulseurs. |
|  | SM RCS SEC PRPLNT tb (4) - bp | – |  | Même chose pour les vannes du circuit secondaire de carburant. |
|  | SM RCS SEC FUEL PRESS A - OPEN | – |  | On ouvre la vanne SEC FUEL PRESS du groupe A : elle laisse arriver l'hélium au réservoir secondaire de carburant, dont on lira la pression plus loin. L'équipage principal referme ces vannes après la lecture. |
|  | SM RCS SEC FUEL PRESS B - OPEN | – |  | Même chose pour le groupe B. |
|  | SM RCS SEC FUEL PRESS C - OPEN | – |  | Même chose pour le groupe C. |
|  | SM RCS SEC FUEL PRESS D - OPEN | – |  | Même chose pour le groupe D. |
|  | RCS IND sel - SM A, B, C, D | – |  | Le sélecteur de l'indicateur est sur les groupes du module de service : on lit chaque groupe à son tour. |
|  | SM RCS PKG TEMP ind - ambient | – |  | La température de chaque groupe doit être proche de l'ambiante : les réchauffeurs n'ont pas besoin de fonctionner. |
|  | SM RCS He PRESS ind - 4000-4350 psi | – |  | La pression de l'hélium doit être de 4000 à 4350 psi. Ce gaz sous pression chasse les ergols vers les propulseurs, il doit donc être suffisant. |
|  | SM RCS SEC FUEL PRESS ind - 192-207 psi | – |  | La pression du carburant secondaire doit être de 192 à 207 psi : elle prouve que la pressurisation par l'hélium est bonne. L'alarme se déclencherait hors de ces limites. |
|  | SM RCS IND sw - He TK TEMP | – |  | On choisit maintenant la température du réservoir d'hélium. |
|  | SM RCS He TK TEMP ind - 60 deg-80 deg | – |  | Elle doit être de 60 à 80 °F : la pression de l'hélium dépend de sa température, et une valeur anormale rendrait la lecture de pression trompeuse. |
|  | SM RCS IND sw - PRPLNT QTY | – |  | On choisit la quantité d'ergols. |
|  | SM RCS PRPLNT QTY ind - 100% | – |  | La quantité doit être de 100 % : les réservoirs sont pleins. |
|  | SM RCS HTRS A - OFF | – |  | Les réchauffeurs du groupe A sont éteints : la température relevée est proche de l'ambiante, ils n'ont rien à faire. |
|  | SM RCS HTRS B - OFF | – |  | Même chose pour le groupe B. |
|  | SM RCS HTRS C - OFF | – |  | Même chose pour le groupe C. |
|  | SM RCS HTRS D - OFF | – |  | Même chose pour le groupe D. |
|  | CM RCS PRPLNT 1 - on (up) | – |  | On ouvre les ergols du circuit 1 des propulseurs du module de commande. Pendant la montée, ils servent en cas d'abandon : le module de commande doit pouvoir être orienté après son éloignement de la fusée. |
|  | CM RCS PRPLNT 2 - on (up) | – |  | Même chose pour le circuit 2. |
|  | CM RCS PRPLNT tb (both) - gray | – |  | Les deux témoins sont gris : les vannes sont ouvertes. |
|  | RCS IND sel - CM 1, CM 2 | – |  | On passe l'indicateur sur les circuits 1 et 2 du module de commande. |
|  | CM RCS He TEMP ind - 60 deg-90 deg | – |  | La température de l'hélium doit être de 60 à 90 °F. |
|  | CM RCS He PRESS ind - 4000-4450 psi | – |  | La pression d'hélium doit être de 4000 à 4450 psi. |
|  | CM RCS MANF PRESS ind - 80-105 psi | – |  | La pression dans le collecteur doit être de 80 à 105 psi. L'alarme se déclenche en cas d'écart. |
|  | RCS CMD - ctr | – |  | Le commutateur RCS CMD est au centre, neutre. |
|  | RCS TRNFR - SM | – |  | On confie le contrôle des propulseurs au module de service. Le transfert au module de commande se fera avant la rentrée. |
|  | EDS AUTO - OFF | – |  | La détection automatique d'urgence du lanceur est désactivée pour l'instant : elle sera armée plus tard dans le compte à rebours. |
|  | CSM/LM FNL SEP 1 - off (down) (guarded) | – |  | Les commandes pyrotechniques de séparation finale entre le module de service et le module lunaire sont désactivées et protégées par un cache. |
|  | CSM/LM FNL SEP 2 - off (down) (guarded) | – |  | Même chose pour la deuxième. |
|  | CM/SM SEP 1 - off (down) (guarded) | – |  | La séparation entre le module de commande et le module de service est désactivée : elle n'aura lieu qu'avant la rentrée. |
|  | CM/SM SEP 2 - off (down) (guarded) | – |  | Même chose pour la deuxième commande. |
|  | SIVB/LM SEP - off (down) (guarded) | – |  | La séparation entre le dernier étage et le module lunaire est désactivée. |
|  | PRPLNT DUMP - AUTO | – |  | La vidange automatique des ergols du module de commande en cas d'abandon est active. |
|  | 2 ENG OUT sw - AUTO | – |  | L'abandon automatique en cas d'arrêt de deux moteurs est autorisé. |
|  | LV RATES sw - AUTO | – |  | L'abandon automatique en cas de vitesse de rotation excessive du lanceur est autorisé. |
|  | TWR JETT 1 - AUTO (guarded) | – |  | L'éjection automatique de la tour de sauvegarde est autorisée. Elle est doublée par deux inverseurs. |
|  | TWR JETT 2 - AUTO (guarded) | – |  | Même chose pour le deuxième. |
|  | LV GUID sw - IU (guarded) | – |  | Le guidage de la fusée est assuré par la case à équipements du lanceur (IU), l'automatisme normal. |
|  | LV STAGE - OFF (guarded) | – |  | La commande manuelle de séparation d'étage est sur OFF. |
|  | XLUNAR INJECT - INJECT | – |  | Le redémarrage du dernier étage pour l'injection translunaire est autorisé ; sur SAFE, il serait empêché. |
|  | MN Rel - off (down) (guarded) | – |  | La commande de libération principale est désactivée et protégée. |
|  | (Display panel 600-602) | Side Hatch |  | On fait apparaître les panneaux latéraux 600 à 602 pour accéder à leurs vannes. |
|  | EMER O2 - CLOSE | 600 |  | La vanne d'oxygène de secours est fermée. |
|  | REPRESS O2 RELF - open (CW) | 602 |  | La soupape de décharge de l'oxygène de repressurisation est ouverte. |
|  | REPRESS O2 PRESS ind - >865 psi | – |  | La pression du réservoir d'oxygène de repressurisation doit dépasser 865 psi : il est plein, au cas où la cabine devrait être repressurisée. |
|  | (Hide panel 600-602) | – |  | On cache à nouveau les panneaux. |

### RH Couch Checks

On passe côté droit du vaisseau : baie d'équipements et panneau 16, tableaux latéraux (disjoncteurs, sources de courant alternatif), tableau principal de droite avec les piles à combustible et les mesures électriques, puis les onduleurs, le moteur principal SPS, les communications, le refroidissement et les cryotechniques. Le fil conducteur est le suivant : alimentation (piles, bus, onduleurs), puis moteurs, puis environnement, avec en bonne place les lectures de contrôle.

#### RHEB & Pnl 16

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SCI PWR - OFF | 227 |  | L'alimentation des instruments scientifiques est coupée : ils ne servent pas pendant le lancement. |
|  | DOCK TRGT - OFF | 16 |  | L'éclairage de la cible d'amarrage est éteint ; il ne servira qu'à l'amarrage. |
|  | UTIL PWR - OFF | – |  | La prise utilitaire de ce panneau est coupée. |
|  | COAS PWR - OFF | – |  | L'alimentation du viseur COAS est coupée, comme sur l'autre panneau qui porte le même interrupteur. |
|  | cb pnl 275 - all closed except | 275 |  | On arme tous les disjoncteurs du panneau 275 sauf ceux qui suivent. Ce panneau relie les batteries aux bus principaux. |
|  | cb MNA BAT C - open | – |  | La batterie C est isolée du bus principal A. D'après la procédure de pré-lancement, elle doit rester pleinement chargée tant qu'on ne l'utilise pas. |
|  | cb MNB BAT C - open | – |  | Même chose pour le bus principal B. |
|  | cb FLT/PL BAT BUS A - open | – |  | Le bus de vol et d'après-amerrissage alimenté par le bus batterie A est coupé : d'après le libellé, il ne sert qu'à la rentrée et après l'amerrissage. |
|  | cb FLT/PL BAT BUS B - open | – |  | Même chose depuis le bus batterie B. |
|  | cb FLT/PL BAT C - open | – |  | Même chose depuis la batterie C. |
|  | cb pnl 276 - all closed | 276 |  | Tous les disjoncteurs du panneau 276 sont armés, sans exception. |
|  | cb pnl 278 - all closed except | 278 |  | Tous les disjoncteurs du panneau 278 sont armés sauf les deux suivants. |
|  | cb UPR SYS COMPR 1 - open | – |  | Le disjoncteur du compresseur 1 du système supérieur (UPR SYS COMPR) reste ouvert. Les manuels fournis ne détaillent pas ce circuit. |
|  | cb UPR SYS COMPR 2 - open | – |  | Même chose pour le compresseur 2. |

#### RH Side Pnls

Les panneaux latéraux de droite fixent l'alimentation des auxiliaires : pompes des piles, alimentation de la navigation, liaison entre batteries et bus, chargeur, et les disjoncteurs du panneau 5. Les liaisons de batteries (MAIN BUS TIE) sont ici mises à OFF : en vol normal, seules les piles à combustible alimentent le vaisseau.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FC 1 PUMP - AC1 | 5 |  | La pompe de circulation de la pile à combustible 1 est alimentée par le courant alternatif AC1. Chaque pile doit faire circuler son fluide de refroidissement pour évacuer sa chaleur. |
|  | FC 2 PUMP - AC2 | – |  | La pompe de la pile 2 est sur AC2. |
|  | FC 3 PUMP - AC2 | – |  | La pompe de la pile 3 est aussi sur AC2. Les pompes sont réparties sur les deux lignes alternatives pour qu'une panne de ligne n'arrête pas toutes les piles. |
|  | G/N PWR - AC1 | – |  | Le commutateur G/N PWR du panneau 5 se place sur AC1. D'après le manuel Block II, il envoie le courant alternatif AC1 ou AC2 à la PSA, où il alimente le variateur d'éclairage (voyant d'alarme et voyant STAR ACQUIRED du panneau 122, affichage TPAC, réticules des optiques) : il n'alimente donc pas la centrale inertielle elle-même. L'IMU reçoit son courant continu par l'inverseur G/N POWER IMU du panneau 100, et le CMC fonctionne en 28 V continu par ses disjoncteurs G/N COMPUTER MNA et MNB. |
|  | MN BUS TIE BAT A/C - OFF | – |  | La liaison entre les batteries A et C et le bus principal A est ouverte : en fonctionnement normal, ce sont les piles à combustible qui alimentent les bus. La checklist de l'équipage principal remettra cette liaison en AUTO, la checklist de lancement sur ON. |
|  | MN BUS TIE BAT B/C - OFF | – |  | Même chose pour le bus principal B. |
|  | BAT CHGR - AC1 | – |  | Le chargeur de batteries est relié à AC1 : il n'est pas utilisé pour l'instant mais il est prêt. |
|  | NONESS BUS - MN B | 5 |  | Les bus non essentiels sont alimentés par le bus principal B : ce sont des charges qu'on pourrait isoler en cas de problème grave. |
|  | INTGL LTS - OFF | – |  | L'éclairage intégré des panneaux est éteint. |
|  | FLOOD LTS - OFF | – |  | L'éclairage d'ambiance est éteint. |
|  | FLOOD DIM - 1 | – |  | La luminosité d'ambiance est au niveau 1. |
|  | FLOOD FIXED - OFF | – |  | L'éclairage fixe est éteint. |
|  | cb pnl 5 - all closed except | – |  | On arme tous les disjoncteurs du panneau 5 sauf ceux qui suivent. |
|  | cb NONESS INST - open | 5 |  | L'instrumentation non essentielle n'est pas alimentée, pour réduire la consommation. |
|  | cb WASTE DUMP HTRS MNA - open | – |  | Les réchauffeurs des buses de vidange (voie MNA) sont coupés : on n'en a pas besoin avant une vidange. |
|  | cb WASTE DUMP HTRS MNB - open | – |  | Même chose pour la voie MNB. |
|  | cb LM PWR 1 - open | – |  | L'alimentation du module lunaire est coupée (voie 1). |
|  | cb LM PWR 2 - open | – |  | Même chose pour la voie 2. |
|  | SPS GAUGING - AC1 | 4 |  | La jauge de quantité des ergols du SPS est alimentée par AC1. Le manuel d'Apollo 7 indique AC2 ; on suit la feuille d'Apollo 8. |
|  | TELCOM GRP 1 - AC1 | – |  | Le premier groupe de télécommunications est alimenté par AC1. |
|  | TELCOM GRP 2 - AC2 | – |  | Le second groupe est alimenté par AC2, par souci de redondance. |
|  | GLY PUMPS - 1/AC1 (verify) | – |  | On vérifie que la pompe de glycol 1 est toujours sur AC1, comme à la fin du test du circuit primaire. |
|  | SUIT COMPR 1 - OFF | – |  | Le compresseur de combinaisons n° 1 est éteint. Un seul compresseur tourne à la fois ; on le démarrera à l'arrivée de l'équipage principal. |
|  | SUIT COMPR 2 - OFF | – |  | Le compresseur n° 2 est éteint lui aussi : c'est le compresseur de secours. |
|  | cb pnl 4 - all closed | – |  | Tous les disjoncteurs du panneau 4 sont armés. |

#### RH MDC

C'est le tableau principal de droite, celui des piles à combustible. La séquence commence par la configuration des commandes (radiateurs, réchauffeurs, purges, vannes de réactifs), puis on connecte les piles aux bus, puis on lit les mesures. Les valeurs de lecture se comparent à des plages précises : en dehors, l'alarme du système C/W se déclencherait.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FC1 RAD - off (ctr) | 3 |  | Début de la configuration du tableau principal de droite, celui des piles à combustible. Le commutateur FUEL CELL RADIATORS de la pile 1 est au centre : c'est sa position de repos, il est à rappel. NORMAL (radiateur entier) et EMER BYPASS (3/8 du radiateur contournés) sont les deux positions qu'on commande, puis il revient au centre. |
|  | FC2 RAD - off (ctr) | – |  | Même réglage pour la pile 2. |
|  | FC3 RAD - off (ctr) | – |  | Même réglage pour la pile 3. |
|  | FC RAD tb (all) - gray | – |  | Les trois témoins de radiateur sont gris : chaque pile utilise son radiateur en entier. Rayé voudrait dire qu'une partie est contournée. Cette mesure est distincte de FC RAD TEMP LOW, qui est rayé quand le glycol à la sortie du radiateur de la pile sélectionnée est à −30 °F ou moins, gris au-dessus. |
|  | FC1 HTRS - on (up) | – |  | Le réchauffeur de la pile 1 est allumé : la pile doit rester en température pour que la réaction chimique se fasse correctement. |
|  | FC2 HTRS - on (up) | – |  | Même chose pour la pile 2. |
|  | FC3 HTRS - on (up) | – |  | Même chose pour la pile 3. |
|  | FC1 PURG - OFF | – |  | La purge de la pile 1 est éteinte : on la fait de temps en temps pour éliminer les gaz inertes qui s'accumulent, ce n'est pas le moment. |
|  | FC2 PURG - OFF | – |  | Même chose pour la pile 2. |
|  | FC3 PURG - OFF | – |  | Même chose pour la pile 3. |
|  | FC1 REACS - ctr | – |  | L'inverseur des vannes de réactifs de la pile 1 est au centre : cet inverseur à rappel ne commande rien dans cette position, et les vannes de la pile restent donc ouvertes. |
|  | FC2 REACS - ctr | – |  | Même chose pour la pile 2. |
|  | FC3 REACS - ctr | – |  | Même chose pour la pile 3. |
|  | FC REACS tb (all) - gray | – |  | Les trois témoins sont gris : les vannes de réactifs sont ouvertes (fermées, le témoin serait rayé), l'hydrogène et l'oxygène arrivent donc aux piles. |
|  | FC1 MNA - OFF | – |  | La pile 1 n'est pas connectée au bus principal A. |
|  | FC2 MNA - ctr | – |  | L'inverseur de la pile 2 est au centre : d'après le contrôle qui suit, elle est connectée au bus principal A. |
|  | FC3 MNA - OFF | – |  | La pile 3 n'est pas connectée au bus principal A. |
|  | FC MNA 1 & 3 tb - bp, 2 tb - gray | – |  | Les témoins des piles 1 et 3 sont rayés (déconnectées) et celui de la pile 2 est gris (connectée) : ils reflètent les positions demandées. L'équipage principal modifiera cette répartition avant le test des cardans du SPS. |
|  | MNA RSET - ctr | – |  | L'inverseur de remise à zéro de l'alarme du bus A est au repos. |
|  | FC1 MNB - OFF | – |  | Aucune pile n'est connectée au bus principal B : la pile 1 est déconnectée. |
|  | FC2 MNB - OFF | – |  | La pile 2 n'est pas non plus connectée à ce bus. |
|  | FC3 MNB - OFF | – |  | La pile 3 non plus. |
|  | FC MNB tb (all) - bp | – |  | Les trois témoins sont rayés : on confirme qu'aucune pile n'alimente le bus B. |
|  | MNB RSET - ctr | – |  | L'inverseur de remise à zéro de l'alarme du bus B est au repos. |
|  | FC IND sel - 1, 2, 3 | – |  | On règle l'indicateur de pile successivement sur la 1, la 2 et la 3, pour lire les mesures de chaque pile. |
|  | FC H2 FLOW ind - 0.01-0.05 lb/hr | – |  | Le débit d'hydrogène est très faible, de 0,01 à 0,05 lb/h : la pile n'est presque pas sollicitée. L'alarme se déclenche au-delà de 0,171. |
|  | FC O2 FLOW ind - 0.1-0.4 lb/hr | – |  | Le débit d'oxygène doit être de 0,1 à 0,4 lb/h, avec la même logique. L'alarme se déclencherait au-dessus de 1,276. |
|  | FC SKIN TEMP ind - 390 deg-450 deg | – |  | La température de la paroi de la pile doit être de 390 à 450 °F : trop froide, la réaction est médiocre ; trop chaude, la pile s'abîme (alarme sous 360 ou au-dessus de 475). |
|  | FC COND EXH TEMP ind - 150 deg-175 deg | – |  | La température du condenseur d'échappement doit être de 150 à 175 °F : elle traduit la production d'eau et de chaleur de la pile. |
|  | FC tb (2) - gray | – |  | Les deux témoins sont gris : le fonctionnement est normal. |
|  | FC IND sel - 2 | – |  | L'indicateur reste sur la pile 2 pour la suite. |
|  | BAT CHG - OFF | – |  | Le chargeur de batteries est à l'arrêt. |
|  | DC IND sel - FC 1, 2, 3 | – |  | On règle l'indicateur de courant continu pour mesurer le courant de chaque pile. |
|  | DC AMPS ind - 5-20 amps | – |  | Chaque pile doit fournir 5 à 20 A : elle débite, et le débit est normal pour un vaisseau au repos. |
|  | DC IND sel - MNA, B | – |  | On mesure maintenant la tension des bus principaux A et B. |
|  | DC VOLTS ind - 26.5-31 vdc | – |  | La tension des bus principaux doit être de 26,5 à 31 V, la plage de la distribution en courant continu (28 V nominaux). |
|  | DC IND sel - BAT BUS A, B, BAT C | – |  | On mesure les bus batterie A et B et la batterie C. |
|  | DC VOLTS ind - 35-37.5 vdc | – |  | La tension doit être de 35 à 37,5 V : une batterie pleine donne environ 37 V à vide ; plus bas, elle ne serait pas à pleine charge. |
|  | DC AMPS ind - < 3.0 amps | – |  | Le courant doit rester inférieur à 3 A, soit presque rien : les batteries sont isolées et ne fournissent rien. |
|  | DC IND sel - PYRO BAT A, B | – |  | On mesure maintenant les deux batteries pyrotechniques, réservées aux événements pyrotechniques (séparations, parachutes). |
|  | DC VOLTS ind - 36.0-37.5 vdc | – |  | Leur tension doit être de 36,0 à 37,5 V : elles doivent fonctionner à coup sûr au moment critique. |
|  | DC IND sel - MNA | – |  | On remet l'indicateur sur le bus principal A, sa position normale. |

#### Dual Inv Stat Check

On configure les trois onduleurs : l'onduleur 1 alimente la ligne alternative 1, l'onduleur 2 la ligne 2, et l'onduleur 3 est éteint en réserve. Un seul onduleur peut alimenter une ligne à la fois, de façon à éviter les conflits de phase.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | INV 1 - MNA | – |  | Configuration des onduleurs : l'onduleur 1 est alimenté par le bus principal A. |
|  | INV 2 - MNB | – |  | L'onduleur 2 est alimenté par le bus principal B. |
|  | INV 3 - OFF | – |  | L'onduleur 3 est éteint : c'est la réserve. |
|  | INV 1 AC1 - on (up) | – |  | L'onduleur 1 est connecté à la ligne AC1. |
|  | INV 2 AC1 - OFF | – |  | L'onduleur 2 n'est pas connecté à AC1 : on ne branche qu'un onduleur par ligne. |
|  | INV 3 AC1 - OFF | – |  | L'onduleur 3 non plus. |
|  | INV 1 AC2 - OFF | – |  | L'onduleur 1 n'est pas connecté à AC2. |
|  | INV 2 AC2 - on (up) | – |  | L'onduleur 2 est connecté à la ligne AC2. |
|  | INV 3 AC2 - OFF | – |  | L'onduleur 3 n'est pas connecté à AC2. |
|  | AC IND sel - BUS 1 & 2, ØA, B, C | – |  | On règle le voltmètre pour lire les trois phases de chaque ligne. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être de 113 à 117 V sur chaque phase, autour des 115 V nominaux. |

#### SPS Stat Checks

Le moteur principal du module de service (SPS) doit pouvoir s'allumer à coup sûr à chaque fois qu'on le lui demande, et il peut être rallumé jusqu'à 42 fois. On contrôle donc les paramètres qui conditionnent l'allumage : température des ergols, pression de l'hélium et de l'azote, état des vannes d'injection et du système qui équilibre les deux réservoirs d'ergols.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SPS PRPLNT TEMP ind - 100F max | – |  | Début des contrôles du moteur principal (SPS). La température des ergols ne doit pas dépasser 100 °F ; ils doivent rester entre 45 et 100 °F, car trop froids ils risqueraient de geler dans les conduites. |
|  | SPS FUEL PRESS ind - 170-195 psi | – |  | La pression du réservoir de carburant doit être de 170 à 195 psi. L'alarme se déclenche en dessous de 157 psi ou au-dessus de 200 psi. |
|  | SPS OXID PRESS ind - 170-195 psi | – |  | La pression du réservoir d'oxydant doit être dans les mêmes limites : un écart important fausserait le mélange. |
|  | SPS PRESS IND sw - He, N2A, N2B | – |  | On règle le sélecteur pour lire successivement l'hélium puis les deux circuits d'azote. |
|  | SPS He PRESS ind - 3300-3900 psi | – |  | La pression d'hélium doit être de 3300 à 3900 psi. Ce gaz pressurise les réservoirs d'ergols : sans lui, le moteur ne serait plus alimenté. |
|  | SPS N2 PRESS ind - 2200-2800 psi | – |  | La pression d'azote doit être de 2200 à 2800 psi. L'azote actionne les vannes du moteur ; sous 400 psi, elles ne s'ouvriraient plus. |
|  | SPS INJ VLV ind (4) - CLOSE | – |  | Les quatre indicateurs des vannes d'injection doivent indiquer « fermé » : aucun ergol n'arrive à la chambre de combustion. |
|  | SPS OXID VLV upper tb - MAX (verify) | – |  | Le témoin supérieur de la vanne de débit d'oxydant indique MAX : la vanne est à l'extrémité de sa course, ce qui montre que la commande INCR (ligne suivante) agit. Cette vanne ajuste le rapport entre l'oxydant et le carburant. |
|  | SPS OXID VLV lower tb - gray (verify) | – |  | Le témoin inférieur est gris : la vanne est dans sa position normale. |
|  | OXID FLOW VLV INCR - INCR (verify) | – |  | L'inverseur de débit d'oxydant est sur INCR : il pousse la vanne vers son maximum, ce qui explique le témoin MAX. L'équipage principal le remettra sur NORM. |
|  | OXID FLOW VLV PRIM - PRIM | – |  | On utilise la voie primaire de réglage du débit d'oxydant. |
|  | PUG MODE - NORM | – |  | Le système d'équilibrage des ergols (PUG) est en mode normal : il fait en sorte que les deux réservoirs se vident à la même vitesse. |
|  | SPS He VLV tb (both) - bp | – |  | Les deux témoins de vanne d'hélium sont rayés : elles sont fermées, la pressurisation n'est pas encore ouverte. |
|  | SPS He VLV A - AUTO | – |  | La vanne d'hélium A est en automatique : elle s'ouvrira d'elle-même lors du premier allumage. |
|  | SPS He VLV B - AUTO | – |  | Même chose pour la vanne B. |
|  | SPS LINE HTRS - off (ctr) | – |  | Les réchauffeurs de conduites sont éteints : la température est suffisante, on ne les allumera que si besoin. |
|  | SPS PRESS IND sw - He | – |  | L'indicateur de pression reste sur l'hélium, la mesure la plus utile en vol. |

#### RH MDC (suite)

Suite du tableau de droite : on pose la configuration des communications (liaison en bande S, VHF, enregistreur, télémesure), puis on arrête le test du chronomètre, on remet le système d'alarmes en état, on contrôle les réservoirs cryogéniques et on termine par un tour d'horizon complet de l'ECS (température, pression, eau, glycol) avant de configurer l'antenne à grand gain.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | VHF ANT - SM LEFT | – |  | Début de la configuration des communications. L'antenne VHF utilisée est celle du module de service, côté gauche. |
|  | S BD XPNDR - OFF | – |  | Le transpondeur de la liaison en bande S (radio principale vers le sol) est éteint pour le moment ; il sera remis en route plus loin. |
|  | S BD PWR AMPL PRIM - PRIM | – |  | L'amplificateur de puissance de la bande S est réglé sur sa voie primaire. |
|  | S BD PWR AMPL HI - off (ctr) | – |  | La puissance élevée de l'amplificateur est désactivée. |
|  | S BD MODE VOICE - VOICE | – |  | Le mode voix est actif sur la liaison en bande S. |
|  | S BD MODE PCM - PCM | – |  | Le mode télémesure numérique (PCM) est actif. |
|  | S BD MODE RNG - RNG | – |  | Le mode de mesure de distance est actif. |
|  | S BD AUX TAPE - ctr | – |  | La voie auxiliaire de l'enregistreur est neutre. |
|  | S BD AUX TV - OFF | – |  | La voie de télévision est éteinte. |
|  | UP TLM DATA - DATA | – |  | La voie montante est sur DATA : elle reçoit des données du sol. |
|  | UP TLM CMD - RSET | – |  | On remet à zéro le décodeur de commandes montantes, ce qui efface un éventuel état erroné. |
|  | UP TLM CMD - OFF | – |  | Le décodeur est ensuite mis sur OFF. |
|  | PWR AMPL tb - bp | – |  | Le témoin d'amplificateur est rayé : l'amplificateur n'est pas alimenté, ce qui est normal puisque la bande S est éteinte pour le moment. |
|  | TAPE MOTION tb - bp | – |  | Le témoin TAPE MOTION doit être rayé d'après la feuille. Le manuel Displays and Controls dit qu'il est rayé quand la bande défile et gris quand elle est arrêtée ; or la bande n'a pas encore été lancée ici, donc la feuille et le manuel ne concordent pas (désaccord non résolu, voir la fiche TELECOM). |
|  | S BD ANT OMNI A - B | – |  | On sélectionne l'antenne omnidirectionnelle B. |
|  | S BD ANT OMNI - OMNI | – |  | On met l'antenne en mode omnidirectionnel : elle émet dans toutes les directions, sans avoir besoin d'être pointée. |
|  | VHF AM SQLCH A - noise +1 (2) | – |  | On règle le seuil de bruit (squelch) du récepteur A à un cran au-dessus du bruit : il ne s'ouvrira pas sur le bruit de fond, mais sur un signal. |
|  | VHF AM SQLCH B - noise +1 (2) | – |  | Même réglage pour le récepteur B. |
|  | VHF AM A - OFF | – |  | La radio VHF A est éteinte. |
|  | VHF AM B - OFF | – |  | La radio VHF B est éteinte. |
|  | VHF AM RCV - OFF | – |  | Le récepteur VHF est éteint. |
|  | VHF BCN - OFF | – |  | La balise VHF, qui sert à la localisation après l'amerrissage, est éteinte. |
|  | VHF RNG - OFF | – |  | La mesure de distance VHF est éteinte. |
|  | FC REAC VLV - NORM | – |  | L'inverseur FC REACS VALVES est sur NORM : les vannes de réactifs fonctionnent normalement. La checklist de lancement les verrouillera sur LATCH avant le décollage. |
|  | H2 PURGE LINE HTR - OFF | – |  | Le réchauffeur de la ligne de purge d'hydrogène est éteint : il ne sert que pendant une purge. |
|  | TAPE RCDR PCM - PCM/ANLG | – |  | L'enregistreur est réglé pour enregistrer à la fois les données numériques et analogiques. |
|  | TAPE RCDR RCD - RCD | – |  | L'enregistreur est en mode enregistrement. |
|  | TAPE RCDR FWD - REWIND | – |  | On rembobine la bande de l'enregistreur ; la checklist de lancement la mettra ensuite sur FWD. |
|  | TAPE RCDR FWD - off (ctr) | – |  | Une fois rembobinée, on arrête l'enregistreur : la bande est prête pour le vol. |
|  | SCE PWR - NORM | – |  | L'équipement de conditionnement des signaux (SCE) est alimenté normalement : il met en forme les mesures du vaisseau avant leur envoi. |
|  | PMP PWR - NORM | – |  | Même chose pour le processeur de prémodulation (PMP), qui prépare les données pour la transmission. |
|  | PCM BIT RATE - HI | – |  | Le débit de télémesure PCM est sur HIGH, le mode normal : 51,2 kbit/s contre 1,6 kbit/s en LOW (Block II). Plus d'informations sont envoyées au sol et à l'enregistreur de bande. En position LOW, le sol peut commander le débit élevé par la liaison montante (UDL). |
|  | MSN TIMER - RSET | 2 |  | On remet à zéro le chronomètre de mission de ce panneau. |
|  | MSN TIMER ind - zero | – |  | L'affichage doit être à zéro. |
|  | MSN TIMER - START | – |  | On le démarre. |
|  | MSN TIMER ind - counting up | – |  | Il compte vers le haut : le chronomètre fonctionne. |
|  | C/W NORM - ACK | – |  | Le système d'alarmes est mis sur ACK, comme à la fin des tests précédents. |
|  | C/W CSM - CSM | – |  | Le deuxième commutateur du système d'alarmes est sur CSM : il surveille le module de commande et le module de service ensemble, ce qui convient avant la séparation (voir C&WS). |
|  | C/W PWR - 1 (up) | – |  | Il est alimenté par sa source 1 (le manuel ne désigne aucune des deux sources comme principale). |
|  | C/W LAMP TEST sw - ctr | – |  | Le commutateur de test est revenu au centre. Les réglages du système d'alarmes sont ainsi revérifiés avant le lancement. |
|  | PL VENT vlv - push | – |  | La commande de ventilation d'après-amerrissage est poussée : verrouillée. |
|  | CRYO H2 PRESS ind (both) - 225-260 psi | – |  | La pression des deux réservoirs d'hydrogène doit être de 225 à 260 psi, plage que les réchauffeurs automatiques maintiennent. L'alarme se déclenche en dessous de 220 ou au-dessus de 270. |
|  | O2 PRESS IND sw - SURGE TK | – |  | On sélectionne le réservoir tampon d'oxygène du module de commande. |
|  | CRYO O2 PRESS 1 ind - 865-935 psi | – |  | Sa pression doit être de 865 à 935 psi. |
|  | O2 PRESS IND sw - TK 1 | – |  | On sélectionne le réservoir d'oxygène n° 1. |
|  | CRYO O2 PRESS ind (both) - 865-935 psi | – |  | Les deux réservoirs d'oxygène doivent être dans la même plage. L'alarme se déclenche en dessous de 800 ou au-dessus de 950 psi. |
|  | CRYO H2 QTY ind (both) - 100% | – |  | Les deux réservoirs d'hydrogène sont pleins : la quantité d'hydrogène détermine l'électricité disponible. |
|  | CRYO O2 QTY ind (both) - 100% | – |  | Les deux réservoirs d'oxygène sont pleins : ils fournissent à la fois l'électricité et l'air respirable. |
|  | CAB FAN 1 - OFF | – |  | Le ventilateur de cabine 1 est arrêté. |
|  | CAB FAN 2 - OFF | – |  | Le ventilateur de cabine 2 est arrêté : on ne le met en route que lorsque c'est nécessaire. |
|  | H2 HTRS 1 - AUTO | – |  | Le réchauffeur de l'hydrogène 1 est en automatique : il se déclenche en dessous de 225 psi et s'arrête au-dessus de 260 psi. |
|  | H2 HTRS 2 - AUTO | – |  | Même chose pour le réservoir 2. |
|  | O2 HTRS 1 - AUTO | – |  | Même fonctionnement pour l'oxygène 1 : réchauffeur automatique, entre 865 et 935 psi environ. |
|  | O2 HTRS 2 - AUTO | – |  | Même chose pour le réservoir d'oxygène 2. |
|  | O2 PRESS IND sw - SURGE TK | – |  | On remet l'indicateur d'oxygène sur le réservoir tampon. |
|  | H2 FANS 1 - AUTO | – |  | Le brassage de l'hydrogène 1 est en automatique : il égalise la température dans le réservoir pour éviter la stratification. La checklist de l'équipage principal le coupera à T-00:28:00. |
|  | H2 FANS 2 - AUTO | – |  | Même chose pour le réservoir 2. |
|  | O2 FANS 1 - AUTO | – |  | Même fonctionnement pour l'oxygène 1. |
|  | O2 FANS 2 - AUTO | – |  | Même chose pour le réservoir 2. Chauffer sans brasser serait dangereux pour les réservoirs cryogéniques. |
|  | ECS IND sel - PRIM | – |  | L'indicateur de l'ECS est placé sur le circuit primaire. |
|  | ECS RAD TEMP PRIM IN ind - 60 deg-97 deg | – |  | La température du fluide primaire à l'entrée du radiateur doit être de 60 à 97 °F. |
|  | ECS RAD TEMP PRIM OUT ind - 35 deg-50 deg | – |  | À la sortie du radiateur, le fluide est refroidi : il doit être entre 35 et 50 °F (45 °F idéalement). |
|  | PRIM GLY EVAP TEMP OUT ind - 35 deg-50 deg | – |  | La température à la sortie de l'évaporateur primaire doit être dans la même plage. |
|  | PRIM GLY EVAP STM PRESS ind - 0.25 psi (pegged) | – |  | La pression de vapeur de l'évaporateur est en butée basse : l'évaporateur n'est pas en service à ce stade. |
|  | PRIM GLY DISCH PRESS ind - 60 psi max | – |  | La pression de refoulement ne doit pas dépasser 60 psi. |
|  | SUIT TEMP ind - 45 deg-55 deg | – |  | La température dans les combinaisons doit être de 45 à 55 °F. |
|  | CAB TEMP ind - 70 deg-80 deg | – |  | La température de la cabine doit être de 70 à 80 °F. |
|  | SUIT PRESS ind - 14.9 psi | – |  | La pression des combinaisons est de 14,9 psi, un peu plus que celle de la cabine : c'est l'écart positif vérifié plus haut. |
|  | CAB PRESS ind - 14.7 psi | – |  | La cabine est à la pression atmosphérique au sol : 14,7 psi. |
|  | CO2 PP ind - 0.0 mmHg | – |  | La pression partielle de gaz carbonique est nulle : l'air est sain. L'alarme est à 7,6 mmHg. |
|  | RAD FLOW CONT AUTO - AUTO | – |  | La régulation du débit vers les radiateurs est en automatique. |
|  | ECS RAD tb - gray | – |  | Le témoin est gris : le contrôle est en mode automatique. |
|  | RAD FLOW CONT PWR - off (ctr) | – |  | L'alimentation de cette commande est coupée. |
|  | RAD MAN SEL - RAD 1 | – |  | En cas de commande manuelle, c'est le radiateur 1 qui est sélectionné. |
|  | RAD PRIM HTR - off (ctr) | – |  | Le réchauffeur du radiateur primaire est éteint. |
|  | RAD SEC HTR - OFF | – |  | Le réchauffeur du radiateur secondaire est éteint. |
|  | SUIT COMPR dP ind - 0.0 psi | – |  | Le compresseur de combinaisons est arrêté : l'écart de pression qu'il crée est nul. |
|  | PRIM ACCUM QTY ind - 25-50% min | – |  | La quantité de l'accumulateur primaire doit être d'au moins 25 à 50 % : de quoi compenser les variations de volume du fluide. |
|  | H2O QTY IND sw - WASTE | – |  | On passe l'indicateur de quantité d'eau sur le réservoir d'eaux usées. |
|  | WASTE H2O QTY ind - <80% | – |  | Le réservoir d'eaux usées doit être à moins de 80 % : il reste de la place pour recueillir de l'eau. |
|  | H2O QTY IND sw - POT | – |  | On passe l'indicateur sur l'eau potable. |
|  | POT H2O QTY ind - 80% | – |  | Le réservoir d'eau potable est à 80 %. |
|  | POT H2O HTR - OFF | – |  | Le réchauffeur d'eau potable est éteint : l'eau chaude n'est pas encore utile. |
|  | SUIT H2O ACCUM AUTO - ctr | – |  | La commande automatique de l'accumulateur d'eau des combinaisons est au centre, donc inactive. |
|  | SUIT H2O ACCUM ON - ctr | – |  | Sa commande manuelle est au centre aussi. |
|  | SUIT HT EXCH - ON for 20 sec | – |  | On met l'échangeur de chaleur des combinaisons en marche pendant 20 secondes, comme essai de fonctionnement. |
|  | SUIT HT EXCH - off (ctr) | – |  | On l'arrête (position centrale) après l'essai. |
|  | SEC COOL EVAP - RSET for 58 sec | – |  | Sur RSET, la vanne de pression de vapeur de l'évaporateur secondaire se ferme. Elle met environ 58 secondes à aller au bout de sa course : on attend ce temps pour être sûr qu'elle soit complètement fermée. |
|  | co2 PP ind - 0.0 mmHg | – |  | On contrôle de nouveau que la pression de gaz carbonique est restée nulle. |
|  | SEC COOL PUMP - off (ctr) | – |  | La pompe secondaire est arrêtée. |
|  | GLY EVAP IN TEMP - MAN | – |  | On passe la régulation de température à l'entrée de l'évaporateur en manuel, pour tester le réglage manuel. |
|  | GLY EVAP STM AUTO - MAN | – |  | La pression de vapeur de l'évaporateur est également passée en manuel. |
|  | GLY EVAP STM INCR - INCR for 58 sec | – |  | On augmente la pression de vapeur pendant 58 secondes, la durée de la course complète de la vanne : elle est à l'ouverture maximale. |
|  | GLY EVAP STM INCR - DECR for 8-9 sec | – |  | On la diminue pendant 8 à 9 secondes pour la ramener à un réglage intermédiaire. |
|  | GLY EVAP STM INCR - ctr | – |  | On remet le commutateur au centre : la vanne reste où elle est. |
|  | GLY EVAP H2O FLOW - off (ctr) | – |  | On coupe l'arrivée d'eau de l'évaporateur : il ne fonctionnera pas tant qu'on ne le demande pas. |
|  | CAB TEMP - MAN | – |  | La régulation de température de la cabine est en manuel. |
|  | CAB TEMP tw - max decr | – |  | La consigne de température de la cabine est réglée au minimum de la molette (max decr) : on refroidit autant que possible. Le manuel Block II explique que le refroidissement maximal de la cabine, avec les deux ventilateurs de cabine en marche, refroidit la structure intérieure du module de commande avant le lancement : cette masse froide sert de puits de chaleur pendant la montée. |
|  | HI GAIN ANT PWR - OFF | – |  | L'antenne à grand gain est éteinte : elle sert à la liaison avec la Lune et ne sera utile qu'en croisière. |
|  | HI GAIN ANT TRACK - AUTO | – |  | Son suivi sera automatique quand elle sera mise en route. |
|  | HI GAIN ANT BEAM - WIDE | – |  | Le faisceau est large, donc plus facile à accrocher. |
|  | HI GAIN ANT SERVO - PRIM | – |  | Sa commande utilise la voie primaire. |

### Communications Check

Chaque astronaute dispose de son panneau de contrôle audio : le commandant sur le panneau 9, le pilote du module de commande sur le 10 et le pilote du module lunaire sur le 6. La séquence commence par mettre en route la radio en bande S (liaison principale avec le sol) et la radio VHF, puis règle chaque panneau audio de la même manière : mode, circuits en émission-réception, volumes. Les réglages sont identiques pour les trois sièges, ce qui permet à chacun de parler à ses voisins, au sol et à l'équipe du pas de tir.

#### Comm Activation

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | S BD XPNDR - PRIM | 3 |  | On met en marche le transpondeur de la bande S sur sa voie primaire : c'est la radio principale, qui assure la voix, la télémesure et la mesure de distance avec le sol. |
|  | S BD PWR AMPL HI - HI | – |  | On sélectionne la puissance élevée de l'amplificateur d'émission : l'émission est plus forte, donc plus fiable à grande distance. |
|  | PWR AMPL tb - gray (after 90 sec) | – |  | On attend 90 secondes que l'amplificateur chauffe : quand son témoin devient gris, il est prêt à émettre. D'après mes connaissances générales, un amplificateur à tubes ne se met pas en service à froid. |
|  | VHF AM B - DUPLEX | – |  | La radio VHF B est en duplex : elle émet et reçoit en même temps sur deux fréquences, ce qui permet de dialoguer avec le sol sans commuter. Que ce soit la tour du pas de tir est une interprétation. |

#### CDR Comm Activation

Le panneau 9 est celui du commandant (CDR). On y active l'alimentation audio, le circuit avec le personnel du pas de tir (*Pad Com*), l'interphone entre les trois sièges, la VHF et la bande S, avec un volume moyen (5) partout.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MODE - INTERCOM/PTT | 9 |  | Le mode est INTERCOM/PTT : on parle sur l'interphone avec le bouton « appuyer pour parler » (push to talk). |
|  | PAD COM - T/R | – |  | Le circuit avec le pas de tir est en émission-réception : le commandant peut parler à l'équipe au sol et l'entendre. |
|  | PAD COM VOL tw - 5 | – |  | Le volume du circuit du pas de tir est réglé à mi-course. |
|  | PWR - AUDIO/TONE | – |  | Le panneau est alimenté en mode audio, avec les signaux sonores d'alerte. |
|  | MASTER VOL tw - 5 | – |  | Le volume général du panneau est à 5. |
|  | SUIT PWR - on (up) | – |  | On alimente le circuit audio de la combinaison : il relie le micro et les écouteurs du casque au panneau. |
|  | INTERCOM - T/R | – |  | L'interphone est en émission-réception : le commandant peut parler aux deux autres astronautes. |
|  | INTERCOM VOL tw - 5 | – |  | Le volume de l'interphone est réglé à 5. |
|  | VHF AM - T/R | – |  | La VHF est en émission-réception. |
|  | VHF AM VOL tw - 5 | – |  | Le volume de la VHF est à 5. |
|  | S BD - T/R | – |  | La bande S est en émission-réception : la voix passe par la liaison principale avec le sol. |
|  | S BD VOL tw - 5 | – |  | Le volume de la bande S est à 5. |
|  | AUDIO CONT - NORM | – |  | Le contrôle audio est en position normale. |
|  | VHF RNG - NORM | – |  | La mesure de distance VHF est en position normale. |

#### CMP Comm Activation

Le panneau 10 est celui du pilote du module de commande (CMP). Les réglages sont exactement ceux du commandant : à chacun de pouvoir dialoguer avec les deux autres, avec le pas de tir et avec le sol dès l'embarquement.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MODE - INTERCOM/PTT | 10 |  | Panneau du pilote du module de commande : interphone avec bouton pour parler, comme pour le commandant. |
|  | PAD COM - T/R | – |  | Le circuit avec le pas de tir est ouvert en émission et en réception. |
|  | PAD COM VOL tw - 5 | – |  | Volume du circuit du pas de tir à 5. |
|  | PWR - AUDIO/TONE | – |  | Le panneau est alimenté, avec les signaux sonores d'alerte. |
|  | MASTER VOL tw - 5 | – |  | Volume général à 5. |
|  | SUIT PWR - on (up) | – |  | Circuit audio de la combinaison alimenté. |
|  | INTERCOM - T/R | – |  | Interphone en émission-réception. |
|  | INTERCOM VOL tw - 5 | – |  | Volume de l'interphone à 5. |
|  | VHF AM - T/R | – |  | VHF en émission-réception. |
|  | VHF AM VOL tw - 5 | – |  | Volume de la VHF à 5. |
|  | S BD - T/R | – |  | Bande S en émission-réception. |
|  | S BD VOL tw - 5 | – |  | Volume de la bande S à 5. |
|  | AUDIO CONT - NORM | – |  | Contrôle audio normal. |

#### LMP Comm Activation

Le panneau 6 est celui du pilote du module lunaire (LMP), réglé de la même façon, ce qui complète la boucle des trois sièges.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MODE - INTERCOM/PTT | 6 |  | Panneau du pilote du module lunaire : interphone avec bouton pour parler. |
|  | PAD COM - T/R | – |  | Circuit du pas de tir en émission-réception. |
|  | PAD COM VOL tw - 5 | – |  | Volume du circuit du pas de tir à 5. |
|  | PWR - AUDIO/TONE | – |  | Panneau alimenté avec les signaux sonores. |
|  | MASTER VOL tw - 5 | – |  | Volume général à 5. |
|  | SUIT PWR - on (up) | – |  | Circuit audio de la combinaison alimenté. |
|  | INTERCOM - T/R | – |  | Interphone en émission-réception. |
|  | INTERCOM VOL tw - 5 | – |  | Volume de l'interphone à 5. |
|  | VHF AM - T/R | – |  | VHF en émission-réception. |
|  | VHF AM VOL tw - 5 | – |  | Volume de la VHF à 5. |
|  | S BD - T/R | – |  | Bande S en émission-réception. |
|  | S BD VOL tw - 5 | – |  | Volume de la bande S à 5. |
|  | AUDIO CONT - NORM | – |  | Contrôle audio normal. |

#### Comm Checks

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | (comm checks not simulated yet) | – |  | La checklist prévoit ici des essais radio avec le sol. NASSP ne les simule pas encore : il n'y a rien à faire à cette étape. |

#### At completion of Comm Checks

Les essais radio terminés, on remet les trois panneaux audio à l'arrêt, on règle les volumes du panneau 10 pour l'embarquement de l'équipage principal, puis on coupe l'alimentation du système d'alarmes avant de quitter le vaisseau. Ce dernier point se comprend : l'équipage principal remettra tout en route à son arrivée, ce qui constitue en même temps un nouvel essai de ce système.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SUIT PWR - OFF | 9 |  | On coupe l'alimentation audio de la combinaison du commandant, devenue inutile. |
|  | PWR - OFF | – |  | On éteint le panneau audio 9. |
|  | SUIT PWR - OFF | 10 |  | Même coupure sur le panneau 10. |
|  | PWR - OFF | – |  | On éteint le panneau 10. |
|  | SUIT PWR - OFF | 6 |  | Même coupure sur le panneau 6. |
|  | PWR - OFF | – |  | On éteint le panneau 6. |
|  | MASTER VOL tw - 6 | 10 |  | On règle le volume général du panneau 10 à 6 pour l'équipage principal. |
|  | INTERCOM VOL tw - 6 | – |  | Le volume de l'interphone passe à 6. |
|  | S BD VOL tw - 6 | – |  | Le volume de la bande S passe à 6. |
|  | VHF AM VOL tw - 7 | – |  | Le volume de la VHF passe à 7, un peu plus fort que les autres ; les manuels ne donnent pas la raison de cette différence. |
|  | C/W PWR - off (ctr) | 2 |  | On coupe l'alimentation du système d'alarmes à son commutateur. |
|  | cb C/W MNA - open | 5 |  | On ouvre le disjoncteur d'alimentation des alarmes sur le bus A. |
|  | cb C/W MNB - open | – |  | On ouvre celui du bus B : le système d'alarmes est alors entièrement hors tension. L'équipage principal le remettra en route à son arrivée, ce qui servira aussi de nouvel essai. |
|  | (Egress CM) | – |  | L'équipage de secours sort du module de commande. Aucune manœuvre sur les tableaux n'est demandée. |

### Prime Crew Pre-Ingress Procedure

L'équipage principal va arriver à partir de GET-2:40:00. Avant qu'il s'installe, l'équipe de backuo remet sous tension ce qui a été coupé : on configure les radios, on réalimente et on teste le système d'alarmes, et dans la foulée on prépare l'eau et l'oxygène. Chaque action rétablit un état de départ précis pour le lancement.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
| GET −03:00:00 | (Ingress CM) | – |  | L'équipage principal entre dans le module de commande, à GET −03:00:00 : la suite se passe à bord. |
|  | S BD PWR AMPL HI - OFF | 3 |  | La puissance élevée de l'amplificateur de la bande S est coupée tant qu'elle n'est pas nécessaire. |
|  | S BD XPNDR - OFF | – |  | Le transpondeur de la bande S est éteint. |
|  | cb C/W MNA - close | 5 |  | On réarme le disjoncteur des alarmes sur le bus A, ouvert avant le changement d'équipage. |
|  | cb C/W MNB - close | – |  | Même chose sur le bus B : le système d'alarmes peut de nouveau recevoir du courant. |
|  | C/W NORM - BOOST | 2 |  | On place le système d'alarmes en BOOST, la configuration du lancement, où le bouton d'alarme principale de gauche (proche du voyant ABORT) est désactivé. |
|  | C/W PWR - 1 (up) | – |  | On remet l'alimentation du système d'alarmes sur la source 1. |
|  | MASTER ALARM pb/lt (3) - on, push | 1,3,122 |  | La remise sous tension déclenche l'alarme principale : les boutons s'allument. On les acquitte, ce qui confirme que les alarmes fonctionnent de nouveau. |

#### Perform Pot Water Chlor

L'eau potable doit être traitée au chlore avant le vol, pour empêcher les bactéries de se développer dans les réservoirs pendant la mission. On ouvre l'entrée du réservoir, on injecte le produit (cette étape n'est pas simulée) puis on fait couler l'eau chaude et froide pour purger les robinets. La séquence continue ensuite avec la préparation de l'oxygène, des compresseurs, des radios et des circuits pyrotechniques.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | POT TK IN vlv - OPEN | 352 |  | On ouvre l'entrée du réservoir d'eau potable pour y traiter l'eau. |
|  | (chlorination not simulated yet) | – |  | L'injection du chlore n'est pas simulée dans NASSP : l'étape est sautée. Elle sert, d'après mes connaissances générales, à empêcher la prolifération de bactéries dans l'eau potable. |
|  | FOOD PREP HOT H2O vlv - push, rel | 305 |  | On appuie sur la vanne d'eau chaude de préparation des repas, puis on la relâche : un peu d'eau s'écoule et purge la conduite. |
|  | FOOD PREP COLD H2O vlv - push, rel | – |  | Même chose pour l'eau froide. |
|  | DIRECT O2 - OPEN (CCW), adj for | 7 |  | On ouvre la commande d'oxygène direct pour régler le débit demandé à la ligne suivante. Juste avant l'arrivée de l'équipage on envoie un débit plus fort que précédemment : la feuille ne donne pas la raison, mais il s'agit probablement de balayer les circuits des combinaisons. |
|  | O2 FLOW ind 0.6-0.8 lb/h | 2 |  | Le débit doit être de 0,6 à 0,8 lb/h, lu sur le débitmètre. |
|  | SUIT COMPR 1 - AC1 | 4 |  | On démarre le compresseur de combinaisons n° 1 sur AC1. Il fait circuler l'air dans les combinaisons ; un seul tourne à la fois, le deuxième est en réserve. |
|  | SUIT COMPR lt - out | 2 |  | Le voyant d'alarme du compresseur doit être éteint : la pression dans les combinaisons est suffisante. Il s'allume si l'écart de pression passe sous 0,22 psi. |
|  | SUIT COMPR dP ind - 0.7-0.9 psi | – |  | L'écart de pression créé par le compresseur doit être de 0,7 à 0,9 psi : l'air circule dans les combinaisons. |
|  | SUIT CAB dP ind - > +2.0 inH2O | – |  | La pression dans les combinaisons dépasse celle de la cabine d'au moins 2 pouces d'eau : cet écart positif empêche l'air de la cabine d'y entrer, et sa disparition ferait suspecter une fuite. |
|  | Verify P02 | DSKY |  | On vérifie que l'ordinateur exécute P02, le programme de gyrocompassage qui suit P01 : il maintient l'alignement de la plate-forme sur la verticale locale et l'azimut jusqu'au décollage, où P11 prend le relais. P02 commence par 640 secondes de nivellement, puis gyrocompasse ; V16 N20 E permet de contrôler les angles de cardan. |
|  | SECS PYRO ARM A - SAFE | 8 |  | On vérifie que l'armement pyrotechnique de la voie A est toujours sur SAFE : aucune charge ne doit partir avant l'heure. |
|  | SECS PYRO ARM B - SAFE | – |  | Même vérification pour la voie B. |
|  | RNDZ XPNDR PWR - OFF | 100 |  | On éteint le transpondeur de rendez-vous : il n'est pas utilisé pendant le lancement. |
|  | S BD XPNDR - PRIM | 3 |  | On remet en marche le transpondeur de la bande S sur sa voie primaire, pour que la liaison avec le sol soit disponible pendant le lancement. |
|  | S BD PWR AMPL HI - HI | – |  | On remet l'amplificateur de la bande S en puissance élevée. |
|  | Prime Crew Checklist No Earlier Than T-2h 40m | – | X | Simple repère de calendrier : la checklist de l'équipage principal ne commence pas avant T-02:40:00. |

[&lt; Startup Checklist](./checklist-A08_001_startup.md) | [^ Sommaire](./checklist-A08_000_sommaire.md) | [Prime Crew Prelaunch Checklist &gt;](./checklist-A08_003_prime-crew-prelaunch.md)

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Les explications s'appuient sur les manuels de référence fournis. Quelques sigles et positions de commutateurs n'y sont pas détaillés (par exemple PLVC, le réglage du sélecteur de test système, ou certaines vannes de l'ECS) : leur description reste une interprétation raisonnable.
- Tous les commentaires de cette checklist ont été revus et réécrits ; les points non documentés dans les manuels sont signalés comme interprétation ou connaissance générale.
- Les mentions « not simulated yet » viennent du classeur : ces étapes ne sont pas encore simulées dans NASSP.
- Le manuel d'Apollo 7 écrit AC2 pour SPS GAUGING alors que la feuille d'Apollo 8 indique AC1 ; on suit la feuille.
- Les explications sur la soupape de cabine en BOOST/ENTRY viennent de connaissances générales, non des manuels fournis.
