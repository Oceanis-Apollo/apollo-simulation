# P52 IMU Realign (REFSMMAT)

## Ce que contient cette checklist

Le *P52 IMU Realign (REFSMMAT)* réaligne la plate-forme inertielle (IMU) sur la REFSMMAT déjà stockée, avec le programme P52 (option 3) : on vise deux étoiles avec les optiques, le calculateur compare les angles mesurés aux angles du catalogue, puis il corrige la dérive des gyroscopes. La préparation met en service les optiques, puis chaque étoile demande deux marques (SCT puis SXT). Voir la fiche P52 pour le détail du programme.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Préparation

BMAG, optiques et mode du CMC.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CMC - on, IMU - on, SCS - on | – |  | Conditions de départ : le CMC, l'IMU et le SCS sont en service. P52 réaligne la plate-forme inertielle ; l'IMU doit être alimentée depuis environ 15 minutes (fiche P52). |
|  | BMAG MODE ROLL - RATE 2 | 1 |  | Mode du BMAG roulis sur RATE 2, comme dans la procédure d'AS-205. |
|  | BMAG MODE PITCH - RATE 2 | – |  | Même réglage pour le tangage. |
|  | BMAG MODE YAW - RATE 2 | – |  | Même réglage pour le lacet. |
|  | G/N OPT PWR - on (up) | 100 |  | On alimente les optiques (G/N OPT PWR, panneau 100). La fiche P52 indique que le sous-système optique doit être allumé depuis environ 30 minutes pour se stabiliser thermiquement. |
|  | CMC MODE - FREE | – |  | CMC MODE sur FREE : le calculateur ne maintient pas d'attitude pendant les visées. |
|  | OPT ZERO - ZERO | 122 |  | OPT ZERO sur ZERO : les optiques sont ramenées à leur position zéro (arbre et trunnion). Le classeur propose en option V16 N91 E pour suivre l'angle d'arbre (R1, 0,01°) et l'angle de trunnion (R2, 0,001°). |
|  | OPT ZERO - OFF (15 sec) | – |  | OPT ZERO repasse sur OFF, après 15 secondes de remise à zéro : l'alarme 00116 se déclenche si on le fait avant (fiche P52). Attendre 20 s. |
|  | OPT MODE - CMC | – |  | OPT MODE sur CMC : les optiques sont pilotées par le calculateur. |

### Choix de l'option REFSMMAT

Lancement de P52 et choix de l'option 3.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | V37E 52E | DSKY |  | V37 E 52 E : lance P52, le réalignement de l'IMU. R02 vérifie d'abord l'IMU et la REFSMMAT. |
|  | F 04 06 | – |  | Le DSKY affiche V04 N06 clignotant : le CMC demande l'option d'alignement, avec en R2 l'option qu'il suppose. |
|  | V22E | – |  | V22 E : on charge l'option choisie en R2. |
|  | F 22 06 | – |  | Le DSKY affiche V22 N06 clignotant : il attend la valeur à charger. |
|  | 00003E (REFSMMAT option) | – |  | On charge 00003, l'option REFSMMAT : la plate-forme est réalignée sur la REFSMMAT déjà stockée, pour éliminer la dérive. L'alignement grossier est sauté (fiche P52). |
|  | PRO | – |  | PRO valide l'option. |
|  | F 50 25 | – |  | V50 N25 clignotant : le CMC demande une action à l'équipage. |
|  | R1 00015 (star select) | – |  | R1 vaut 00015 : « effectuer l'acquisition d'un corps céleste » (fiche V50 N25). Le classeur le résume par « star select ». Attendre 2 s. |
|  | PRO | – |  | PRO : le CMC choisit deux étoiles de son catalogue, visibles dans l'attitude actuelle. |

### Première étoile (Mark sequence 1)

Positionnement automatique des optiques, visée au SCT et au SXT, marque.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | F 01 70 | – |  | V01 N70 clignotant : le CMC propose le code de la première étoile. Attendre 10 s. |
|  | R1 000XX | – |  | R1 donne le code de l'étoile choisie (XX est le numéro de l'étoile). |
|  | OPT MODE - CMC (verify) | 122 |  | On vérifie que OPT MODE est bien sur CMC. |
|  | OPT SPEED - HI | – |  | OPT SPEED sur HI : les optiques se déplacent vite pour la mise en place automatique. |
|  | PRO | DSKY |  | PRO accepte l'étoile : le CMC lance le positionnement automatique des optiques (routine R52). |
|  | 06 92 | – |  | V06 N92 : le télescope de balayage (SCT) et le sextant (SXT) se placent automatiquement sur la position supposée de l'étoile. |
|  | R1 Shaft XXX.XX DEG | – |  | R1 donne l'angle de l'arbre (shaft) en degrés. |
|  | R2 Trunnion XX.XXX DEG | – |  | R2 donne l'angle du trunnion en degrés. |
|  | OPT MODE - MAN | 122 |  | OPT MODE sur MAN : on reprend les optiques en pilotage manuel pour viser. Attendre 15 s. |
|  | F 51 | DSKY |  | V51 clignotant : le CMC demande à l'équipage de viser l'étoile et de faire la marque. |
|  | Center target in SCT | SCT | X | Ligne manuelle : avec le contrôleur des optiques, on centre l'étoile dans le réticule du télescope de balayage (SCT). |
|  | OPT SPEED - LO | 122 |  | OPT SPEED sur LO : vitesse lente, pour un pointage fin. |
|  | Center target in SXT | SXT | X | Ligne manuelle : on centre l'étoile dans le réticule du sextant (SXT), plus précis que le SCT (fiche P52). |
|  | MARK | – |  | On appuie sur MARK : le CMC enregistre l'heure, les angles de cardan et les angles des optiques. MARK REJECT permet de rejeter une marque insatisfaisante et de recommencer. |
|  | F 50 25 | DSKY |  | V50 N25 clignotant : le CMC demande une action. |
|  | R1 00016 | – |  | R1 vaut 00016 : « terminer la séquence de marquage » (fiche V50 N25). |
|  | PRO | – |  | PRO termine le marquage sur cette étoile. |
|  | F 01 71 | – |  | V01 N71 clignotant : le CMC demande de confirmer le code de l'étoile marquée. |
|  | R1 000XX | – |  | R1 donne le code de l'étoile. |
|  | PRO | – |  | PRO confirme que c'est bien l'étoile prévue ; sinon, V21 E puis le bon code. |

### Seconde étoile (Mark sequence 2)

Même séquence sur la deuxième étoile.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | F 01 70 | – |  | Début du marquage de la seconde étoile : V01 N70 clignotant, avec le code de la deuxième étoile. |
|  | R1 000XX | – |  | R1 donne le code de la seconde étoile. |
|  | OPT MODE - CMC | 122 |  | OPT MODE repasse sur CMC pour le positionnement automatique. |
|  | OPT SPEED - HI | – |  | OPT SPEED sur HI pour le déplacement rapide. |
|  | PRO | DSKY |  | PRO accepte l'étoile et lance le positionnement automatique. |
|  | 06 92 | – |  | V06 N92 : le SCT et le SXT se placent automatiquement sur la position supposée de la seconde étoile. |
|  | R1 Shaft XXX.XX DEG | – |  | R1 donne l'angle de l'arbre en degrés. |
|  | R2 Trunnion XX.XXX DEG | – |  | R2 donne l'angle du trunnion en degrés. |
|  | OPT MODE - MAN | 122 |  | OPT MODE sur MAN pour viser. Attendre 15 s. |
|  | F 51 | DSKY |  | V51 clignotant : le CMC demande de viser et de faire la marque. |
|  | Center target in SCT | SCT | X | Ligne manuelle : on centre l'étoile dans le SCT. |
|  | OPT SPEED - LO | 122 |  | OPT SPEED sur LO pour le pointage fin. |
|  | Center target in SXT | SXT | X | Ligne manuelle : on centre l'étoile dans le SXT. |
|  | MARK | – |  | On appuie sur MARK. |
|  | F 50 25 | DSKY |  | V50 N25 clignotant : le CMC demande une action. |
|  | R1 00016 | – |  | R1 vaut 00016 : fin de la séquence de marquage. |
|  | PRO | – |  | PRO termine le marquage de la seconde étoile. |
|  | F 01 71 | – |  | V01 N71 clignotant : le CMC demande de confirmer le code de l'étoile. |
|  | R1 000XX | – |  | R1 donne le code de l'étoile. |
|  | PRO | – |  | PRO confirme l'étoile. |

### Contrôle des visées et alignement fin

Contrôle de l'angle entre les deux étoiles, torquage des gyroscopes et retour en P00.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | F 06 05 | – |  | V06 N05 : le CMC affiche la différence entre l'angle réel entre les deux étoiles et l'angle mesuré par les deux marques. C'est le contrôle de la qualité des visées (routine R54). |
|  | R1 XXX.XX DEG | – |  | R1 donne l'écart en degrés. Le classeur donne comme limites admissibles +00011 pour le SCT et +00003 pour le SXT. |
|  | SCT Angle >000.10 Fail to Reject | – | X | Ligne manuelle : avec le SCT, si l'écart dépasse 0,10°, on rejette l'alignement. Le classeur renvoie alors à la checklist « P52 IMU Realign (Bad Angle) », qui n'a pas encore de fichier. |
|  | SXT Angle >000.03 Fail to Reject | – | X | Ligne manuelle : avec le SXT, si l'écart dépasse 0,03°, on rejette l'alignement (même renvoi à « P52 IMU Realign (Bad Angle) »). |
|  | PRO | – |  | PRO accepte les visées ; V32 E les rejette et saute l'étape suivante. |
|  | F 06 93 | – |  | V06 N93 clignotant : le CMC affiche les angles de torquage des gyroscopes qu'il va appliquer. |
|  | Delta R, P, Y XX.XXX DEG | – |  | Les trois valeurs sont les angles de rotation à appliquer à chaque axe, en degrés : ce sont les corrections de la dérive. |
|  | CMC MODE - FREE | 1 |  | CMC MODE sur FREE (panneau 1) avant le torquage. |
|  | PRO | DSKY |  | PRO : le CMC applique les corrections aux gyroscopes (alignement fin, routine R55). |
|  | F 50 25 | – |  | V50 N25 clignotant : le CMC demande une action, à la fin du torquage. Attendre 10 s. |
|  | R1 00014 | – |  | R1 vaut 00014 : « effectuer le contrôle d'alignement fin ». |
|  | ENTR | – |  | ENTR termine P52 : le réalignement est accompli. (PRO aurait fait tester la précision avec une étoile.) |
|  | F 37 | – |  | V37 clignotant : le CMC attend le choix du programme suivant. |
|  | 00E | – |  | 00 E : on revient en P00, le programme d'attente. |
|  | OPT SPEED - HI | 122 |  | OPT SPEED repasse sur HI. |
|  | OPT ZERO - ZERO | – |  | OPT ZERO sur ZERO : les optiques sont ramenées à zéro et rangées. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les lignes « F xx xx » sont des affichages clignotants du DSKY (V04 N06, V50 N25, V01 N70, V51, V06 N05, V06 N93, V37) : le calculateur attend une réponse.
- Les codes de R1 (00014, 00015, 00016) sont ceux de la liste de contrôle V50 N25 (fiche V50 N25).
- Le classeur indique les limites d'écart des visées (+00011 SCT, +00003 SXT) et, aux lignes de rejet, 0,10° et 0,03° : les deux jeux ne sont pas identiques et je n'ai pas pu les concilier.
- La sortie « Bad Angle » renvoie à un autre onglet du classeur (« P52 IMU Realign (Bad Angle) ») qui n'a pas encore de fichier.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
