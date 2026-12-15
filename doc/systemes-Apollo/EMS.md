# EMS, Entry Monitor System

L'EMS est le boîtier du panneau 1 qui sert à surveiller les poussées du SPS et à piloter la rentrée. Il a son propre accéléromètre et fonctionne sans le CMC : on peut s'en servir pour piloter la rentrée à la main si l'automatisme n'est pas fiable. Il a trois emplois :

| Emploi | À quoi il sert |
|---|---|
| Poussée (ΔV) | Le compteur ΔV/RANGE donne la variation de vitesse restant à fournir. En commande par la SCS, l'EMS coupe le SPS quand le compteur arrive à zéro. |
| Rentrée | Un enregistreur graphique (le « scroll ») trace l'accélération en fonction de la vitesse, un voyant 0,05 G signale l'entrée dans l'atmosphère, et un indicateur de roulis (RSI) montre où est la portance. |
| Rendez-vous | Le compteur affiche la distance au LM, mesurée par liaison VHF. |

## Où commande-t-on

![L'EMS sur le panneau 1 : sélecteur FUNCTION, interrupteur MODE, enregistreur, voyants .05 G et SPS THRUST, indicateur de roulis, compteur ΔV/RANGE, poussoir ΔV/EMS SET, avec l'altimètre et le MASTER ALARM du panneau 1 (dessin du guide d'entraînement G&C, vaisseau 103)](img/ems-panneau1.png)

### Les commandes

| Commande | Rôle |
|---|---|
| Sélecteur FUNCTION (les checklists l'appellent EMS TEST ou EMS FUNC) | 12 positions, voir le tableau suivant. |
| Interrupteur MODE | STBY alimente l'EMS et l'empêche de fonctionner, mais les réglages restent possibles. NORMAL est la position de travail et de test. BACKUP/VHF RNG est le secours, et la position pour la distance VHF (voir plus bas). Sur le dessin du guide de 1967, les positions s'appellent AUTO, STBY et MAN ; les manuels Block II et les checklists écrivent NORMAL, STBY et BACKUP. |
| Poussoir bipolaire ΔV/EMS SET | Fait varier le compteur ou fait défiler la bande, selon la position du sélecteur. Cran léger : le compteur varie de 0,25 par seconde, la bande défile à 30 ft/s par seconde. Cran à fond : 127,5 par seconde pour le compteur, 480 ft/s par seconde pour la bande. Dans NASSP, le clic gauche (BGS) donne le cran à fond et le clic droit (BDS) le cran léger. |
| GTA (capot du dessus) | Test au sol seulement : il simule une accélération nulle. Il reste coupé en vol. |
| ENTRY EMS ROLL et ENTRY .05 G | Deux interrupteurs de la zone ENTRY du panneau 1D. EMS ROLL envoie le roulis du GDC à l'indicateur de roulis. .05 G couple les vitesses de roulis et de lacet pour l'affichage du roulis par rapport à l'axe de stabilité. |
| Disjoncteurs EMS MNA et MNB | Panneau 8. L'EMS est alimenté par les deux bus. |
| GDC ALIGN et molette de lacet de l'ATTITUDE SET | Servent à caler l'indicateur de roulis avant la rentrée. |

### Les positions du sélecteur FUNCTION

| Position | Usage |
|---|---|
| OFF | Coupe l'EMS, sauf le voyant SPS THRUST et l'indicateur de roulis. |
| EMS TEST 1 | Teste le seuil bas du .05 G. Le poussoir fait défiler la bande. |
| EMS TEST 2 | Teste le seuil haut du .05 G. |
| EMS TEST 3 | Teste le seuil bas des voyants de corridor. Le poussoir règle le compteur (pour l'essai 4). |
| EMS TEST 4 | Teste les circuits de distance, le servo de l'accélération et le traceur. |
| EMS TEST 5 | Teste le seuil haut des voyants de corridor. Le poussoir fait défiler la bande. |
| RNG SET | Règle le compteur sur la distance à parcourir jusqu'à l'amerrissage. |
| Vo SET | Règle la bande sur la vitesse inertielle prévue à 0,05 G. |
| ENTRY | Position de rentrée. |
| ΔV TEST | Autotest des circuits ΔV. |
| ΔV SET / VHF RNG | Règle le compteur sur le ΔV de la manœuvre. Sert aussi à afficher la distance VHF. |
| ΔV | Position de poussée : l'accéléromètre fait décompter le compteur. |

### Ce qu'on lit

| Indicateur | Ce qu'il dit |
|---|---|
| Voyant .05 G | La décélération a atteint 0,05 g : c'est l'entrée dans l'atmosphère. Il lance le tracé, le défilement de la bande et le compte à rebours de distance. Il s'éteint si la décélération retombe à 0,02 g. |
| Voyant SPS THRUST | Le SPS est allumé. Aucun interrupteur de l'EMS ne l'inhibe, il suffit que les disjoncteurs EMS soient armés. |
| Indicateur de roulis (RSI) | Montre la direction de la portance. Le zéro est l'aiguille vers le haut. Pendant la rentrée, il tourne dans le sens opposé au roulis du vaisseau. Un voyant en haut et un en bas apparaissent environ 10 s après le .05 G (voir « Pendant la rentrée »). |
| Compteur ΔV/RANGE | De −1000,0 à 14 000,0, au dixième. En poussée : ΔV restant en ft/s. En rentrée : distance en n. mi. jusqu'à l'amerrissage. En rendez-vous : distance au LM. |
| Enregistreur (scroll) | Le stylet descend avec l'accélération (échelle de 0 en haut à 10 g en bas), et la bande défile de droite à gauche avec la variation de vitesse (échelle en ft/s × 1000). |

L'altimètre, en haut du dessin, est un instrument à part. L'indicateur d'accélération, en haut à gauche du panneau 1, a lui aussi son propre accéléromètre, indépendant de celui de l'EMS.

## Utilisation pendant la mission

### Poussée du SPS (ΔV)

1. Sélecteur sur ΔV SET, puis régler le compteur sur le ΔV de la manœuvre avec le poussoir.
2. Sélecteur sur ΔV, interrupteur MODE sur NORMAL.
3. Pendant la poussée sur +X, le compteur décompte. Il remonte si on pousse sur −X aux RCS. En BACKUP il ne fait que décroître.
4. Avec la commande par la SCS (SC CONT sur SCS, ou levier de translation vers CW), l'EMS autorise l'allumage et coupe le SPS quand le compteur arrive à zéro. Le poussoir THRUST ON n'allume pas le SPS tant que le compteur est négatif. Si la poussée est guidée par le CMC, le compteur sert de repère pour couper à la main si la coupure automatique échoue.
5. Coupure de secours, dans toute configuration : placer les deux interrupteurs AV THRUST (A et B) sur OFF.

### Test avant lancement et avant une poussée

La checklist de test de l'EMS (« EMS Prelaunch Test » dans la checklist de l'équipage de secours) le fait avant le lancement. Les checklists de poussée demandent d'en refaire la partie ΔV avant un allumage du SPS.

**Préparation.** Sélecteur sur OFF, disjoncteurs EMS MNA et MNB armés (panneau 8), MODE sur STBY.

**Test ΔV :**
1. Sélecteur sur ΔV, MODE sur NORMAL. Le compteur ne doit pas dériver de plus de 0,1 en 10 s.
2. Sélecteur sur ΔV SET, régler le compteur sur +1586,8.
3. Sélecteur sur ΔV TEST. Une accélération simulée fait décroître le compteur pendant 10 s, le voyant SPS THRUST s'allume.
4. Le compteur doit s'arrêter entre −0,1 et −41,5 ft/s, et le voyant s'éteint.
5. MODE sur STBY (puis sélecteur sur OFF si l'EMS n'est plus utilisé).

**Test de rentrée :** cinq essais, un par position EMS TEST de 1 à 5.
- Essai 1 : état de repos, les quatre voyants éteints, compteur à 0,0. Caler la bande sur le début d'un motif d'autotest.
- Essai 2 : le voyant .05 G s'allume seul.
- Essai 3 : .05 G puis, 10 s plus tard, le voyant du bas du RSI (portance vers le bas). Régler ensuite le compteur sur 58,0 n. mi.
- Essai 4 : .05 G ; pendant 10 s la trace reste dans le motif et finit dans son coin inférieur droit ; le compteur décroît jusqu'à 0,0 à 0,2 n. mi. près.
- Essai 5 : .05 G puis le voyant du haut du RSI (portance vers le haut) ; le stylet trace une ligne de 9 g à 0,28 g, puis de 0,28 g à 0,0 à 0,1 g près (après STBY).

Ces valeurs sont celles de la checklist de l'équipage de secours.

### Préparer la rentrée

À faire avant d'atteindre l'atmosphère. Le CMC donne les valeurs d'initialisation (voir « Liens avec le CMC »).

1. Caler le RSI : ATT SET sur GDC, EMS ROLL en position haute, puis appuyer sur GDC ALIGN en agissant sur la molette de lacet de l'ATTITUDE SET (le RSI tourne alors avec la molette). Le zéro est l'aiguille vers le haut.
2. Autotest en vol : sélecteur sur les positions 1 à 5, comme dans la checklist de retour (« Initialiser l'enregistreur EMS ») :

| Position | Action et vérification |
|---|---|
| Départ | Vérifier MODE sur STBY. |
| 1 | Remonte le stylet, force ΔV/RANGE à zéro, éteint le .05 G. Le poussoir fait défiler la bande : la caler sur un début de secteur de vérification. |
| 2 | Le voyant .05 G s'allume au bout de 9 secondes. |
| 3 | Le témoin LIFT DOWN s'allume au bout de 9 secondes. Le poussoir permet de vérifier ΔV/RANGE (valeurs maximales entre −1000,0 et 14 000,0). |
| 4 | Éteint LIFT DOWN et déclenche un tracé de test. |
| 5 | Remonte le stylet, force ΔV/RANGE à zéro. Avec le poussoir, faire défiler la bande à la vitesse d'arrivée prévue à l'interface (échelle du bas, ft/s × 1000). |

3. Sélecteur sur RNG SET : éteindre le .05 G, puis précharger avec le poussoir la distance prévue entre l'interface et l'amerrissage, en n. mi.
4. Sélecteur sur ENTRY : l'EMS est armé pour se déclencher à la détection de l'atmosphère. MODE sur NORMAL.
5. Rentrée automatique : SC CONT sur CMC et CMC MODE sur AUTO. Pour piloter à la main avec l'EMS, le tutoriel garde SC CONT sur SCS et CMC MODE sur FREE.
6. Armer EMS ROLL (ROLL) et ENTRY .05 G (sur .05 G) à l'approche de la rentrée.

### Pendant la rentrée

1. Le voyant .05 G s'allume : le stylet et la bande démarrent. Recaler au besoin le RSI avec GDC ALIGN (le tutoriel le fait à ce moment).
2. Environ 10 s plus tard, un des deux voyants du RSI s'allume, selon que la décélération est supérieure ou inférieure à environ 0,262 g. L'aiguille doit être dirigée vers le voyant allumé :
   - voyant du haut : décélération trop forte (l'angle d'entrée est trop raide), il faut tourner la portance vers le haut (tête du CM vers la Terre) pour entrer moins vite dans l'air dense ;
   - voyant du bas : décélération trop faible, il faut tourner la portance vers le bas pour plonger davantage.
   Ces voyants ne valent que pour une rentrée lunaire (environ 35 000 ft/s) et s'éteignent quand l'accélération dépasse 2 g.
3. On pilote en roulis : tenir l'aiguille du RSI vers le haut pour une rentrée nominale, la capsule étant stable en incidence. Le tutoriel recommande de ne corriger que si l'écart dépasse environ 5°.
4. On compare le tracé à la courbe imprimée la plus proche de l'initialisation, à la courbe rouge de la marge à ne pas dépasser (au-delà on reste en orbite) et aux lignes d'évolution possibles.
5. Le compteur décompte la distance restante. Chaque ouverture de parachute fait un pic de freinage sur le tracé, puis l'impact dépasse 10 g.

**Si le circuit .05 G est en panne :** placer MODE sur BACKUP/VHF RNG. Cela lance le défilement de la bande et le décompte de distance et allume le voyant .05 G, mais les voyants de corridor ne fonctionnent plus.

### Rendez-vous

Sélecteur sur ΔV SET/VHF RNG et MODE sur BACKUP/VHF RNG : le compteur affiche la distance au LM.

## Lire la bande graphique

- Le stylet descend quand l'accélération augmente et la bande se déplace avec la perte de vitesse. La trace ne reproduit donc pas la forme de la trajectoire. Le déplacement est proportionnel à la variation de vitesse inertielle, pas à la vitesse instantanée : le tracé ne finit pas à vitesse nulle, c'est normal.
- La forme du tracé ne dépend pas de la position initiale de la bande. Seule change la correspondance avec les courbes imprimées.
- La bande porte quatre motifs de rentrée (deux motifs « 3 500 n. mi. » et deux motifs « sans sortie de l'atmosphère »), des motifs d'autotest en vol et au sol, et les instructions de rentrée, de ΔV et de distance VHF. Les courbes servent à comparer la pente du tracé à celle des lignes imprimées (début de décélération, fin de décélération, potentiel de portée).
- Rentrée type : le freinage augmente, la portance remonte la capsule, le stylet remonte quand le vaisseau ressort de l'atmosphère, il stagne pendant le vol balistique, puis une seconde courbe apparaît à la rentrée finale.
- Dans NASSP, la trace peut être écrite dans un fichier image (ProjectApollo EMSScroll.bmp) : interrupteur GTA mis vers le haut. La procédure est dans le document PRÉAMBULE du tutoriel, page 16.

## Valeurs de référence

| Valeur | Source |
|---|---|
| Voyant .05 G : 0,05 g (à 0,005 g près) ; s'éteint à 0,02 g | Manuel Block II |
| Évaluation du corridor : environ 10 s après le .05 G, seuil 0,262 g (à 0,009 g près) | Manuel Block II, *Displays and Controls* |
| Entrée dans l'atmosphère (EI) à 400 000 ft | Checklist de retour |
| Angles d'entrée : standard 6,5°, trop fort 7,3° (plus de 12 g), trop faible 5,7° | Tutoriel, figure 83 |
| Retour lunaire : environ 36 500 ft/s (11 100 m/s) | Tutoriel |
| Retour d'orbite basse : bande à 23 100 ft/s (7 040 m/s environ) | Tutoriel, exemple |
| Exemple d'initialisation : stylet au repère 35,6 | Tutoriel, figure 117 |
| Distance de plané : 1 350 n. mi. proposés pour un exercice d'initialisation à la main | Tutoriel |
| g maximaux des missions : de 3,33 g (Apollo 7) à 7,19 g (Apollo 16) | Tutoriel |

## Liens avec le CMC

- **N63** (V06 N63, P61/P62) : R1 distance entre l'altitude EMS et le point d'impact (n. mi.), R2 vitesse inertielle prévue, R3 temps jusqu'à l'altitude EMS. On note ces valeurs pour initialiser l'EMS (fiches P61-P67 et N-vitesses-orbite-et-rendez-vous).
- **N64** (P63/P64) : le livret NASSP affiche R3 en distance × 10.
- **P63 et P64** : P63 détecte le 0,05 g et sélectionne P64. P64 sélectionne P67 à 0,2 g si la vitesse est inférieure à 27 000 ft/s à 0,05 g (guide E-2448).
- **R30, N50** : erreur d'amerrissage en poussée et en orbite (fiche R30).
- **P40 et poussées SPS** : les checklists demandent sélecteur sur ΔV et MODE sur NORMAL ; la checklist de TLI aussi.

## Remarques

- La conversion « V en ft/s = V en m/s / 0,348 » du tutoriel est fausse : un pied vaut 0,3048 m. Ses exemples (23 100 ft/s pour 7 040 m/s) suivent bien le rapport 0,3048, mais l'exemple « 10 750 m/s = 30 890 ft/s » utilise 0,348. À traiter comme une coquille.
- Les noms des positions du sélecteur (EMS TEST 1 à 5, Vo SET, RNG SET, ENTRY, ΔV TEST, ΔV SET/VHF RNG, ΔV) viennent du manuel Block II. La checklist de retour les numérote seulement de 1 à 5.
- Le seuil de 0,2 g de P64 vers P67 (CMC) et le seuil de 0,262 g des voyants de corridor (EMS) sont deux seuils distincts.
- Pour le voyant SPS THRUST, *Displays and Controls* parle d'une commande de poussée vers le SPS, le manuel Block II d'une masse présente sur les électrovannes. J'ai retenu la seconde, plus précise.
- Les limites du test ΔV (−0,1 à −41,5) sont en ft/s dans la checklist de l'équipage de secours, comme le compteur.
- Le tutoriel donne cinq noms aux courbes imprimées sur la bande (ligne d'initialisation, risque de satellisation, portée potentielle, vitesse de satellisation, profil de portance) et précise lui-même que cette traduction est suspecte. Je ne les ai pas repris.
- La position du poussoir de test et des interrupteurs ENTRY sur le panneau 1 (partie droite, 1D) vient de *Displays and Controls*. Je n'ai pas d'image lisible de ces interrupteurs.
