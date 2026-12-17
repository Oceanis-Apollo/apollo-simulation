# P77, P78 et P79 de COLOSSUS 2A, programmes LM (comparaison avec le guide E-2448)

Le manuel AC Electronics (manuel Apollo 11, logiciel COLOSSUS 2A) et le guide E-2448 rév. 4 (COLOSSUS 3) n'attribuent pas les mêmes fonctions aux numéros P77 et P79. Cette fiche décrit les trois programmes d'AC Electronics (P77, P78, P79, ciblage pour le LM actif) et compare les deux numérotations.

## Numérotation comparée

| Numéro | COLOSSUS 2A (AC Electronics) | COLOSSUS 3 (guide E-2448) |
|---|---|---|
| P17 | Recherche de TPI du CSM | Non cité |
| P38 | Ciblage SOR du CSM | Non cité |
| P39 | Ciblage SOM du CSM | Non cité |
| P72 à P75 | Équivalents LM de P32 à P35 (CSI, CDH, TPI, TPM) | Idem, voir les fiches P72 à P75 |
| P76 | ΔV cible (mise à jour du vecteur d'état du LM) | Idem, voir la fiche P76 |
| P77 | Recherche de TPI du LM | ΔV impulsionnel (mise à jour du vecteur d'état du CM) |
| P78 | Ciblage SOR du LM | Non cité |
| P79 | Ciblage SOM du LM | Rendez-vous final |

Un même numéro peut donc désigner des programmes différents selon la version : P77 et P79 changent de fonction entre COLOSSUS 2A et COLOSSUS 3. Avant d'utiliser P77 ou P79 dans NASSP, il faut savoir quelle version du logiciel est chargée. Les fiches P77 et P79 du dossier décrivent le guide (COLOSSUS 3).

Dans COLOSSUS 2A, P72 à P79 sont dans la catégorie « pré-poussée véhicule autre ».

## P77, LM Transfer Phase Initiation (TPI) Search

Équivalent LM de P17. Il accepte l'heure de TPI voulue (saisie par l'équipage) et calcule les paramètres d'une manœuvre de transfert à énergie minimale avec périapside sûr, et l'interception qui en résulte, pour un LM actif. L'équipage peut choisir le secteur de recherche (angle central supérieur ou inférieur à 180°).

Pour exécuter le TPI, on sélectionne ensuite P74 et on transmet les données de manœuvre au LM. Si P20 tourne, l'équipage peut s'arrêter sur un affichage clignotant et activer R21 ou R23, ou laisser s'accumuler les marques VHF.

| Affichage | Contenu |
|---|---|
| V06 N37 | Heure d'allumage du TPI |
| V06 N72 | R1 angle delta (°, + si véhicule actif en avance), R2 altitude delta (n. mi., + si véhicule passif au-dessus), R3 option de recherche : 1 = angle central < 180°, 2 = > 180° |
| V06 N58 | Altitude du péricentre (n. mi.), ΔV de TPI, ΔV de TPF (ft/s) |
| V06 N55 | R1 code de périgée (1 = entre TPI et TPF, 2 = après l'interception), R3 angle central du véhicule passif (°) |

## P78, LM Stable Orbit Rendezvous (SOR) Targeting

Équivalent LM de P38 : calcule, pour une exécution par le LGC, le ΔV et les conditions initiales des deux phases du rendez-vous sur orbite stable, à partir du TIG, de l'angle central de transfert (CENTANG) et du décalage du point d'orbite stable. Pas de besoin d'ISS en marche, sauf si on veut la mise à jour automatique du vecteur d'état par P20. Pour la seconde phase, le TIG doit être décalé en fonction de TPF et des corrections faites avec P79.

Affichages, dans l'ordre : V06 N33 (heure de SOI), V06 N55 (R3 angle central du véhicule passif), V04 N06 (R1 = 00005, R2 : 1 = première passe, 2 = seconde passe), V06 N57 (décalage), V06 N34 (heure d'arrivée sur orbite stable), V16 N45 (marques, temps avant SOI, angle de cardan moyen), V06 N58 (péricentre, ΔV SOR, ΔV SOR final), V06 N81 (composantes de ΔV en repère de vertical locale), V06 N52 (angle central du véhicule actif).

Contrôle : l'angle de N52 ne doit pas être entre 170° et 190°.

## P79, LM Stable Orbit Midcourse (SOM) Targeting

Équivalent LM de P39 : calcule, pour le LGC, le ΔV et les conditions initiales de la prochaine correction de mi-parcours possible de la phase de transfert sur orbite stable. Il donne aussi les informations pour entrer dans la phase finale de rendez-vous au bon moment. L'heure d'interception T(INT) vient de P78, déjà en mémoire.

Affichages : V06 N81 (composantes de ΔV pour la SOM), V16 N45 (marques, temps avant la SOM, angle de cardan moyen), V06 N52 (angle central du véhicule actif). Même contrôle de l'angle central entre 170° et 190°.

## P76, précisions d'AC Electronics

P76 informe le CMC que le LM a changé d'orbite par une poussée : on saisit le ΔV (N84, repère de vertical locale) et l'heure d'allumage (N33) pour mettre à jour le vecteur d'état du LM. Fonction identique à la fiche P76 déjà livrée. Le manuel d'AC Electronics ajoute deux précisions absentes de cette fiche, à confirmer dans le guide :
- arrêter les marques optiques avant d'incorporer le changement, et ne reprendre les marques ou la liaison de distance VHF qu'après la manœuvre du LM (pour ne pas mélanger les mises à jour avec P20) ;
- en cas de panne de la liaison montante, l'équipage peut créer un vecteur d'état plausible du LM pour une mise en orbite depuis la surface lunaire, en saisissant la poussée attendue pendant que l'indicateur de surface est positionné : le CMC ajoute le ΔV saisi à la position du site d'alunissage, sans modifier celui-ci.

*Remarques :*
- Source unique pour P77, P78 et P79 d'AC Electronics : le manuel d'AC Electronics, sans séquence de touches détaillée.
- Les alarmes et le redémarrage propres à ces trois programmes ne sont pas précisés dans les sources lues.
- Je n'ai pas encore comparé en détail les autres programmes entre COLOSSUS 2A et COLOSSUS 3 (par exemple P20, P37) : le manuel AC Electronics est plus ancien que le guide.
