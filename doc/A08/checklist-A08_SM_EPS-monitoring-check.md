# EPS Monitoring Check

## Ce que contient cette checklist

L'*EPS Monitoring Check* contrôle le système d'alimentation électrique (EPS, Electrical Power System) : pressions et quantités des réservoirs cryogéniques, état des trois piles à combustible, tensions et courants des bus continus et des batteries, batteries pyrotechniques, évent des batteries et tensions des bus alternatifs.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Cryogenic Pressure-Quantity Check

Pression et quantité des réservoirs d'hydrogène et d'oxygène.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CRYO H2 PRESS ind (both) - 225-260 psi | 2 |  | La pression d'hydrogène cryogénique des deux réservoirs doit être entre 225 et 260 psi. Le Block II donne l'alarme C&WS au-dessous de 220 psia et au-dessus de 270 psia. |
|  | O2 PRESS IND sw - SURGE TK | – |  | Le sélecteur O2 PRESS IND est sur SURGE TK : le réservoir tampon d'oxygène. |
|  | CRYO O2 PRESS 1 ind - 865-935 psi | – |  | Le classeur précise que la pression du réservoir tampon s'affiche sur l'indicateur O2 TK 1 PRESS. Elle doit être entre 865 et 935 psi. Le Block II donne l'alarme C&WS au-dessous de 800 et au-dessus de 950 psia pour les réservoirs d'O2. Attendre 5 s. |
|  | O2 PRESS IND sw - TK 1 | – |  | Le sélecteur passe sur TK 1 : le réservoir d'oxygène 1. |
|  | CRYO O2 PRESS ind (both) - 865-935 psi | – |  | La pression d'O2 des deux réservoirs doit être entre 865 et 935 psi. Le classeur précise que la pression du réservoir 1 s'affiche sur O2 TK 1 PRESS. Attendre 5 s. |
|  | CRYO H2 QTY ind (both) - record | – |  | On note la quantité d'hydrogène des deux réservoirs. |
|  | CRYO O2 QTY ind (both) - record | – |  | On note la quantité d'oxygène des deux réservoirs. |

### FC Power Plant Check

Chauffages, débits, températures et témoins des trois piles à combustible.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | FC1 HTRS - on (up) | 3 |  | Les chauffages de la pile à combustible 1 sont mis sur ON (vers le haut). Le Block II décrit un réchauffeur en ligne qui s'active à 385 °F de température de paroi ; le rôle exact de l'inverseur FC HTRS n'est pas détaillé dans ce que j'ai lu. |
|  | FC2 HTRS - on (up) | – |  | Même chose pour la pile 2. |
|  | FC3 HTRS - on (up) | – |  | Même chose pour la pile 3. |
|  | FC REACS tb (all) - gray | – |  | On vérifie que tous les témoins des vannes de réactifs (FC REACS) sont gris : état normal, vannes ouvertes (le sens « ouvert » est une déduction). Avant le lancement, ces vannes étaient maintenues ouvertes par l'inverseur FC REACS VALVES sur LATCH, puis sur NORMAL dans l'Insertion Checklist. |
|  | FC IND sel - 1 | – |  | L'indicateur des piles (FC IND) est sur la pile 1. |
|  | FC H2 FLOW ind - 0.03-0.15 lb/hr | – |  | Le débit d'hydrogène doit être entre 0,03 et 0,15 lb/h. L'alarme C&WS se déclenche au-delà de 0,171 lb/h (fiche C&WS). Attendre 5 s. |
|  | FC O2 FLOW ind - 0.25-1.2 lb/hr | – |  | Le débit d'oxygène doit être entre 0,25 et 1,2 lb/h. L'alarme C&WS se déclenche au-delà de 1,276 lb/h (fiche C&WS). |
|  | FC SKIN TEMP ind - 390 deg-450 deg | – |  | La température de paroi doit être entre 390 et 450 °F. L'alarme C&WS est hors de la plage de 360 à 475 °F (fiche C&WS). |
|  | FC COND EXH TEMP ind - 150 deg-175 deg | – |  | La température de sortie du condenseur doit être entre 150 et 175 °F, plage qui est aussi celle de l'alarme C&WS. |
|  | FC IND sel - 2 | – |  | L'indicateur des piles passe sur la pile 2. |
|  | FC H2 FLOW ind - 0.03-0.15 lb/hr | – |  | Le débit d'hydrogène doit être entre 0,03 et 0,15 lb/h. Attendre 5 s. |
|  | FC O2 FLOW ind - 0.25-1.2 lb/hr | – |  | Le débit d'oxygène doit être entre 0,25 et 1,2 lb/h. |
|  | FC SKIN TEMP ind - 390 deg-450 deg | – |  | La température de paroi doit être entre 390 et 450 °F. |
|  | FC COND EXH TEMP ind - 150 deg-175 deg | – |  | La température de sortie du condenseur doit être entre 150 et 175 °F. |
|  | FC IND sel - 3 | – |  | L'indicateur des piles passe sur la pile 3. |
|  | FC H2 FLOW ind - 0.03-0.15 lb/hr | – |  | Le débit d'hydrogène doit être entre 0,03 et 0,15 lb/h. Attendre 5 s. |
|  | FC O2 FLOW ind - 0.25-1.2 lb/hr | – |  | Le débit d'oxygène doit être entre 0,25 et 1,2 lb/h. |
|  | FC SKIN TEMP ind - 390 deg-450 deg | – |  | La température de paroi doit être entre 390 et 450 °F. |
|  | FC COND EXH TEMP ind - 150 deg-175 deg | – |  | La température de sortie du condenseur doit être entre 150 et 175 °F. |
|  | FC pH HI tb - gray | – |  | Le témoin FC pH HI doit être gris. Gris = état normal, pas d'alerte de pH élevé (la fiche C&WS rattache le voyant CREW ALERT à un pH élevé). |
|  | FC RAD TEMP LO tb - gray | – |  | Le témoin FC RAD TEMP LO doit être gris : état normal, pas d'alerte de température basse des radiateurs de piles. |

### D-C Voltage-Amperage Check

Liaisons batteries / bus, témoins des bus, courant des piles, tensions des bus et des batteries, batteries pyrotechniques.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MN BUS TIE BAT A/C - OFF (verify) | 5 |  | On vérifie que MAIN BUS TIE BAT A/C est sur OFF : les charges ne sont pas branchées sur la batterie A (Block II). |
|  | MN BUS TIE BAT B/C - OFF (verify) | – |  | Même vérification pour la batterie B. |
|  | FC 1 & 2 MNA tb (2) - gray | 3 |  | Les témoins FC 1 et FC 2 sur le bus MNA doivent être gris (connectés, d'après les lignes suivantes : le témoin d'une pile non branchée est en barber pole). |
|  | FC 3 MNA tb - bp | – |  | Le témoin FC 3 sur le bus MNA est en « bp » : la pile 3 n'alimente pas le bus A. |
|  | FC 1 MNB tb - bp | – |  | Le témoin FC 1 sur le bus MNB est en « bp » : la pile 1 n'alimente pas le bus B. |
|  | FC 2 & 3 MNB tb - gray | – |  | Les témoins FC 2 et FC 3 sur le bus MNB doivent être gris : les piles 2 et 3 alimentent le bus B. D'après cela, la pile 2 alimente les deux bus. |
|  | DC IND sel - FC 1 | – |  | Le sélecteur DC IND est sur FC 1 : courant continu de la pile 1. |
|  | DC AMPS ind - record | – |  | On note le courant de la pile 1. Le classeur ne donne pas de valeur. |
|  | DC IND sel - FC 2 | – |  | Le sélecteur DC IND passe sur FC 2. |
|  | DC AMPS ind - record | – |  | On note le courant de la pile 2. |
|  | DC IND sel - FC 3 | – |  | Le sélecteur DC IND passe sur FC 3. |
|  | DC AMPS ind - record | – |  | On note le courant de la pile 3. |
|  | DC IND sel - MNA | – |  | Le sélecteur DC IND est sur MNA : tension du bus principal A. |
|  | DC VOLTS ind - 26.5-31 vdc (record) | – |  | La tension doit être entre 26,5 et 31 V : on la note. Attendre 5 s. |
|  | DC IND sel - MNB | – |  | Le sélecteur DC IND passe sur MNB. |
|  | DC VOLTS ind - 26.5-31 vdc (record) | – |  | La tension du bus B doit être entre 26,5 et 31 V : on la note. Attendre 5 s. |
|  | DC IND sel - BAT BUS A | – |  | Le sélecteur DC IND passe sur BAT BUS A : le bus de la batterie A. |
|  | DC VOLTS ind - 31.5-38.0 vdc | – |  | La tension doit être entre 31,5 et 38 V. Le Block II donne 37,2 V à vide et environ 34 V indiqués sur le voltmètre quand les charges sont légères. |
|  | DC AMPS ind - < 3.0 amps | – |  | Le courant doit être inférieur à 3 A (charge légère : 2 à 3 W d'après le Block II). Attendre 5 s. |
|  | DC IND sel - BAT BUS B | – |  | Le sélecteur DC IND passe sur BAT BUS B. |
|  | DC VOLTS ind - 31.5-38.0 vdc | – |  | La tension doit être entre 31,5 et 38 V. |
|  | DC AMPS ind - < 3.0 amps | – |  | Le courant doit être inférieur à 3 A. Attendre 5 s. |
|  | DC IND sel - BAT C | – |  | Le sélecteur DC IND passe sur BAT C : la batterie C. |
|  | DC VOLTS ind - 31.5-38.0 vdc | – |  | La tension doit être entre 31,5 et 38 V. |
|  | DC AMPS ind - < 3.0 amps | – |  | Le courant doit être inférieur à 3 A. Attendre 5 s. |
|  | cb PYRO A SEQ A - close | – |  | Le disjoncteur PYRO A SEQ A est fermé. D'après le Block II, sa fermeture complète le circuit de la batterie pyrotechnique A vers le système pyrotechnique A (le circuit de secours passe par un autre disjoncteur, BAT BUS TO PYRO TIE). Il faut donc qu'il soit fermé pour que la batterie soit lue et utilisable. |
|  | cb PYRO B SEQ B - close | – |  | Même chose pour PYRO B SEQ B et la batterie pyrotechnique B. |
|  | DC IND sel - PYRO BAT A | – |  | Le sélecteur DC IND est sur PYRO BAT A : la batterie pyrotechnique A. |
|  | DC VOLTS ind - 36.5-37.5 vdc | – |  | La tension doit être entre 36,5 et 37,5 V. Le Block II note que la tension en charge de ces batteries n'est pas mesurable dans le vaisseau, car elles ne servent que très brièvement ; ici, c'est la lecture au repos. Attendre 5 s. |
|  | DC IND sel - PYRO BAT B | – |  | Le sélecteur DC IND passe sur PYRO BAT B. |
|  | DC VOLTS ind - 36.5-37.5 vdc | – |  | La tension doit être entre 36,5 et 37,5 V. Attendre 5 s. |
|  | cb PYRO A SEQ A - open | – |  | On rouvre PYRO A SEQ A : les circuits pyrotechniques sont de nouveau désarmés, comme dans l'Insertion Checklist. |
|  | cb PYRO B SEQ B - open | – |  | On rouvre PYRO B SEQ B. |

### Battery Vent

Lecture du bus du relais des batteries, puis évent des batteries.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | DC IND sel - MNB | – |  | Le sélecteur DC IND est remis sur MNB. |
|  | SYS TEST (LH) - 4 | 101 |  | Le sélecteur SYS TEST gauche (panneau 101) est sur la position 4. D'après le Block II, les positions 4 (gauche) et B (droite) du Systems Test Meter permettent de lire la tension du bus du relais des batteries, comme la ligne suivante le montrent. |
|  | SYS TEST (RH) - B | – |  | Le sélecteur SYS TEST droit est sur B : avec 4 à gauche, le Systems Test Meter affiche la tension du bus du relais des batteries (Block II). |
|  | BAT RLY BUS - 3.4-4.1 vdc | – |  | La tension du bus du relais des batteries (BAT RLY BUS) doit être entre 3,4 et 4,1 V d'après la feuille. Le Block II dit qu'on surveille cette tension avec le Systems Test Meter (LEB, panneau 101) sur les positions 4 et B et, depuis les couchettes, avec les témoins Fuel Cell - Main Bus du MDC-3 (hachurés quand le bus est alimenté). Attendre 5 s. L'échelle de 3,4 à 4,1 V n'est pas expliquée. |
|  | SYS TEST (RH) - A | – |  | Le sélecteur SYS TEST droit passe sur A : avec le 4 de gauche, le Systems Test Meter (panneau 101) est en position 4A, celle qui affiche la pression du collecteur d'évent des batteries, lue aux deux lignes suivantes. |
|  | BAT VENT vlv - VENT | 252 |  | La vanne BAT VENT (panneau 252) est mise sur VENT. Elle ouvre le collecteur commun d'évent des trois batteries d'entrée vers l'extérieur (par la ligne d'évacuation des eaux usées), pour laisser s'échapper la pression à l'intérieur des boîtiers. D'après le Block II, on la laisse ouverte environ 5 secondes après l'insertion en orbite et la purge de cabine. |
|  | Vent Manifold To 0 | – | X | Ligne manuelle : **on va lire la pression du collecteur d'évent sur le Systems Test Meter (panneau 101, baie d'équipement de gauche), en mettant son sélecteur sur la position 4A**, et on attend qu'elle tombe à zéro. Le sélecteur de gauche (SYS TEST LH) doit donc être sur 4 et celui de droite sur A. Une pression nulle montre que les boîtiers sont vidés. |
|  | BAT VENT vlv - CLOSE | 252 |  | On referme la vanne BAT VENT. La pression lue en position 4A doit ensuite **rester à zéro** (Block II) : si elle remonte vanne fermée, une batterie dégaze (panne interne ou fonctionnement anormal) ; une hausse sert aussi à détecter une buse d'évacuation gelée ou bouchée. |

### A-C Voltage Check

Tension des deux bus alternatifs, phase par phase.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | AC IND sel - BUS 1, ØA | – |  | Le sélecteur AC IND est sur BUS 1, phase A. Les onduleurs fournissent du courant alternatif triphasé 115/200 V à 400 Hz (Block II) ; l'alarme C&WS est hors de 95 à 130 V (fiche C&WS). |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |
|  | AC IND sel - BUS 1, ØB | – |  | Le sélecteur AC IND passe sur BUS 1, phase B. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |
|  | AC IND sel - BUS 1, ØC | – |  | Le sélecteur AC IND passe sur BUS 1, phase C. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |
|  | AC IND sel - BUS 2, ØA | – |  | Le sélecteur AC IND passe sur BUS 2, phase A. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |
|  | AC IND sel - BUS 2, ØB | – |  | Le sélecteur AC IND passe sur BUS 2, phase B. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |
|  | AC IND sel - BUS 2, ØC | – |  | Le sélecteur AC IND passe sur BUS 2, phase C. |
|  | AC VOLTS ind - 113-117 vac | – |  | La tension doit être entre 113 et 117 V. Le classeur précise qu'on vérifie les deux bus et les trois phases. Attendre 5 s. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes de 5 s ou de 2 s citées dans les explications sont des délais internes du classeur.
- Les plages viennent de la feuille. Les seuils d'alarme (hydrogène 220 / 270 psia, oxygène 800 / 950 psia, piles, bus alternatifs) viennent du Block II et de la fiche C&WS ; les autres plages ne sont pas confirmées par les manuels consultés.
- Ce que le classeur appelle SYS TEST (panneau 101), le rôle de l'inverseur FC HTRS et la lecture de la pression du collecteur d'évent ne sont pas expliqués dans les manuels consultés : leurs descriptions sont des interprétations.
- Témoins : tout gris = état en général normal, hachuré (« bp ») = autre état. Pour les témoins MNA / MNB, lire gris comme « pile branchée sur le bus » et « bp » comme « non branchée » est une déduction.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
