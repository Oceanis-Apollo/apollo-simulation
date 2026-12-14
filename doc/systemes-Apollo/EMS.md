# EMS, Entry Monitoring System

Notes sur le boîtier EMS du tableau 1 du CSM. Sources : tutoriel CSM 2 (chapitre technologie, pages 52–53 et 72–76), checklists SERVITUDES, RETOUR DE MISSION, URGENCES et SYSTÈMES APOLLO. Le manuel AC Electronics et le guide E-2448 ne décrivent que les affichages du CMC liés à l'EMS (N63, N64, R30), pas le boîtier lui-même.

## À quoi sert l'EMS

L'EMS est autant un système de visualisation qu'un enregistreur graphique. Il regroupe les instruments fondamentaux du pilotage manuel de la rentrée, et sert aussi à gérer la poussée du SPS et à afficher les variations de vitesse sur l'axe longitudinal X'X du vaisseau. Il possède son propre accéléromètre très sensible, indépendant de celui de l'indicateur d'accélération situé en haut à gauche du tableau 1. Il fonctionne donc sans le CMC : le tutoriel pilote la rentrée avec l'EMS et l'altimètre, CMC hors service, et les astronautes peuvent passer en pilotage manuel avec l'EMS si l'automatisme n'est pas fiable.

Le boîtier a deux fonctions, choisies avec le sélecteur rotatif EMS TEST :

| Fonction | Position du sélecteur | Rôle |
|---|---|---|
| ∆V | ∆V | Gestion des poussées calibrées du SPS : le compteur ∆V/RANGE donne la variation de vitesse restant à fournir |
| Rentrée | ENTRY | Enregistreur graphique et surveillance de l'accélération pendant la rentrée |

Le sélecteur sert aussi aux vérifications (positions numérotées de 1 à 5, RNG SET, ENTRY) et aux tests ∆V SET/VHF RNG et ∆V TEST.

## Les organes du boîtier

| Organe | Rôle |
|---|---|
| Accéléromètre | Cœur du système, mesure le freinage |
| Intégrateur et compteur | Intègrent l'accélération pour obtenir la vitesse, codée dans un compteur qui pilote l'affichage |
| Compteur ∆V/RANGE | Voir plus bas |
| Voyant 0,05 G | S'allume quand le freinage atteint 0,05 g. Cet événement est considéré par convention comme l'arrivée dans le couloir de rentrée, donc la pénétration dans les hautes couches de l'atmosphère |
| Stylet et bande de mylar | Dès le 0,05 g, l'asservissement du stylet et les moteurs de défilement de la bande se mettent en route. Leurs deux mouvements combinés construisent la trace sur l'enregistreur |
| Comparateur de seuils | Surveille trois seuils aux faibles accélérations. Le premier est le 0,05 g. Dix secondes après, il compare l'accélération à deux seuils critiques |
| Indicateur de roulis (RSI) | Montre la direction de la portance par rapport au sol, si le boîtier a été orienté au départ avec le bouton GDC ALIGN. Son voyant du haut s'allume si le freinage est trop fort. Un témoin LIFT DOWN existe aussi (il est allumé pendant les vérifications) |
| Poussoir bipolaire ∆V / EMS SET | Fait défiler la bande, force le compteur ∆V/RANGE, précharge la distance |
| Interrupteur MODE | STBY, NORMAL ou BACKUP. En NORMAL, le compteur ∆V/RANGE n'est affiché que si le sélecteur est sur ∆V (aussi en BACKUP) |
| Interrupteurs ENTRY | « EMS » sur ROLL ou ENTRY, et un second sur 0,05 G (voir la rentrée) |

## L'enregistreur graphique

- Le stylet descend quand l'accélération augmente (échelle de 0 en haut à −10 g en bas) et se déplace horizontalement quand la vitesse diminue.
- La base de la bande porte une graduation de vitesse en ft/s × 1000. Le déplacement horizontal est proportionnel à la variation de la vitesse inertielle, pas à la vitesse instantanée : la vitesse finale n'est donc pas nulle, c'est normal.
- La trace n'est pas la forme de la trajectoire. Elle renseigne sur l'évolution globale de l'accélération et de la vitesse.
- La forme de la trace est la même quelle que soit la position initiale de la bande. Seule change la correspondance avec les courbes imprimées.
- La bande porte des courbes prévisionnelles imprimées. Le tutoriel les décrit ainsi : ligne de guidage correspondant à l'initialisation, ligne de risque de satellisation, ligne de guidage de portée potentielle, indicateur de vitesse de satellisation, profil complet de portance. Le tutoriel précise lui-même que ces traductions sont suspectes (documentation confuse).
- Pilotage : on compare la courbe tracée à la courbe de l'initialisation la plus proche, à la courbe rouge de la marge à ne pas dépasser (risque de rester en orbite) et aux lignes d'évolution possibles.
- La rentrée type : le freinage augmente, la portance remonte la capsule, le stylet remonte quand le vaisseau ressort de l'atmosphère, il stagne pendant le vol balistique hors atmosphère, puis une seconde courbe apparaît à la rentrée finale. Chaque ouverture de parachute provoque un pic de freinage, puis l'impact dépasse 10 g.
- Dans NASSP (Project Apollo), la trace de l'EMS peut être enregistrée dans un fichier image (bitmap) qui contient l'équivalent du film de mylar avec les tracés en rouge. Le checklist de retour mentionne le fichier ProjectApollo EMSScroll.bmp, à demander avec l'interrupteur de la figure 4 mis vers le haut sur GTA. La procédure détaillée est dans le document PRÉAMBULE du tutoriel, page 16.

## Les seuils de rentrée

| Seuil | Signification |
|---|---|
| 0,05 g | Détection de l'interface d'entrée : voyant 0,05 G allumé, début de la trace. Le checklist donne EI à 400 000 ft |
| 10 s après le 0,05 g | Le comparateur compare l'accélération à deux seuils critiques |
| Freinage trop fort | Le voyant du haut de l'indicateur de roulis s'allume : il faut diriger la portance plus vers le haut (tête du CM vers la Terre) pour pénétrer moins vite dans l'air dense |
| Freinage inférieur à 0,2 g | L'angle de pénétration est trop faible : il faut diriger la portance vers le bas pour augmenter la plongée |

Angles de pénétration cités par le tutoriel (figure 83) : standard 6,5°, trop fort 7,3° (avec dépassement de 12 g), trop faible 5,7°. Retour lunaire : environ 36 500 ft/s (soit 11 100 m/s environ). Le corridor de rentrée est la zone entre les deux trajectoires limites : en dessous de l'angle minimal le vaisseau rebondit et repart en orbite elliptique, au-dessus la décélération est excessive.

Le tutoriel donne des exemples de g maximaux subis aux missions historiques, de 3,33 g (Apollo 7) à 7,19 g (Apollo 16) : les retours lunaires sont plus sévères que les retours d'orbite basse. Les vitesses d'initialisation de la bande dépendent du type de retour (voir plus bas).

Côté CMC : P63 détecte le 0,05 g et sélectionne P64 (fiche P61-P67). P64 sélectionne P67 à 0,2 g si la vitesse est inférieure à 27 000 ft/s à 0,05 g (guide E-2448).

## Le compteur ∆V/RANGE

Bien que placé sur le boîtier EMS, il a trois emplois selon la phase de la mission et le programme du CMC. Il demande toujours un calibrage à une valeur initiale.

| Phase | Ce qu'il indique | Calibrage |
|---|---|---|
| Manœuvre ∆V (SPS) | Variation de vitesse restant à fournir, en ft/s | Sélecteur sur ∆V SET/VHF RNG, valeur forcée avec le poussoir ∆V / EMS SET. Le tutoriel donne par exemple −5,4 dans un de ses exercices |
| Rendez-vous | Distance entre le CM et le LM (utilisé avec le radar VHF, position ∆V SET/VHF RNG) | — |
| Rentrée | Distance à parcourir jusqu'à l'amerrissage, en milles marins | Position RNG SET du sélecteur et poussoir ∆V / EMS SET, avec la distance estimée entre le point d'interface et l'amerrissage |

En rentrée, une fois la distance préchargée, le compteur décompte à partir des accélérations intégrées, et affiche le chemin restant jusqu'à l'impact.

Pour afficher le ∆V/RANGE en poussée : sélecteur sur ∆V et interrupteur MODE sur NORMAL (ou BACKUP).

## Procédure de test (pré-lancement et avant une poussée SPS)

Les checklists SERVITUDES, PRÉ-LANCEMENT et URGENCES la désignent comme « Procédure de test du système EMS (Retour et ∆V) », page 3 des SERVITUDES. Un autotest des fonctions ∆V est demandé avant le lancement et avant toute manœuvre au SPS :

1. Si pré-lancement : couvercle de sécurité GTA ouvert, position haute.
2. MODE sur STBY.
3. Sélecteur EMS TEST sur ∆V SET/VHF RNG (mode vérification).
4. Forcer la valeur 1586,8 avec le poussoir ∆V / EMS TEST. Le checklist précise la variation du compteur : BGS 127,5 toutes les secondes, BDS 0,25 ft/s toutes les secondes.
5. Sélecteur sur ∆V TEST.
6. MODE de STBY sur NORMAL.
7. Attendre l'allumage d'un témoin (son symbole n'est pas dans le texte extrait, à confirmer sur le PDF), puis vérifier que la valeur résiduelle reste dans les limites −0,1 et −41,5 m/s.
8. MODE de NORMAL sur STBY et sélecteur sur OFF.
9. Si pré-lancement : GTA en position basse et sécuriser.

## Initialisation pour la rentrée

Checklist de retour (page 7, « Initialiser l'enregistreur EMS »), à faire avant d'entrer dans l'atmosphère. Le sélecteur EMS TEST passe dans l'ordre sur les positions suivantes (numérotées 1 à 5 dans le checklist, noms réels non donnés) :

| Position | Action et vérification |
|---|---|
| Départ | Vérifier MODE sur STBY |
| 1 | Replace le stylet en haut, force ∆V/RANGE à zéro, éteint le voyant 0,05 G. Le poussoir ∆V / EMS SET fait défiler la bande : caler sur un début de secteur de vérification du moteur |
| 2 | Le voyant 0,05 G s'allume sur le RSI au bout de 9 secondes (test du délai) |
| 3 | Le témoin LIFT DOWN s'allume au bout de 9 secondes. Le poussoir ∆V / EMS SET permet de vérifier ∆V/RANGE (valeurs maximales entre −1000,0 et 14 000,0) |
| 4 | Éteint LIFT DOWN et déclenche un tracé de test |
| 5 | Replace le stylet en haut et force ∆V/RANGE à zéro. Avec ∆V / EMS SET, faire défiler la bande à la vitesse d'arrivée estimée à l'interface (échelle du bas, ft/s × 1000) |
| RNG SET | Éteint le voyant 0,05 G. Précharger avec ∆V / EMS SET la distance estimée entre le point d'interface et le point d'amerrissage (en n. mi.) |
| ENTRY | Boîtier armé pour se déclencher à la détection de l'interface d'entrée |

Ensuite : MODE de STBY sur NORMAL, puis SC CONT sur CMC et CMC MODE sur AUTO (pour une rentrée automatique).

Pour la vitesse d'arrivée et la distance, le checklist renvoie aux valeurs de sa page 9 (vitesse en m/s, distance en n. mi.), obtenues avec l'affichage N63 du CMC (voir plus bas).

À l'approche de la rentrée, le checklist demande d'autre part : EMS ENTRY sur ROLL et l'interrupteur ENTRY sur 0,05 G. Le sélecteur EMS TEST sur ENTRY et MODE sur NORMAL sont aussi demandés dans les procédures d'urgence : attendre l'illumination du voyant 0,05 G, puis ENTRY sur ROLL et sur 0,05 G.

## Valeurs d'initialisation

| Cas | Valeur | Source |
|---|---|---|
| Vitesse d'arrivée, retour d'orbite basse | Le tutoriel place la bande à 23 100 ft/s (environ 7 040 m/s) | Tutoriel, exemple |
| Retour lunaire | Environ 36 500 ft/s, soit 11 100 m/s | Tutoriel, figure 83 |
| Exemple d'initialisation | Stylet au repère 35,6, avec la courbe la plus proche mise en évidence | Tutoriel, figure 117 |
| Distance de plané | Le tutoriel propose 1 350 n. mi. comme valeur vraisemblable dans l'exercice d'initialisation à la main | Tutoriel |

## Liens avec le CMC

- **N63** (V06 N63, P61/P62) : R1 distance entre l'altitude EMS et le point d'impact (n. mi.), R2 vitesse inertielle prévue, R3 temps jusqu'à l'altitude EMS. Ces valeurs sont à noter pour initialiser l'EMS (fiches P61-P67 et N-vitesses-orbite-et-rendez-vous).
- **N64** (P63/P64) : le livret NASSP affiche R3 en distance × 10.
- **R30, N50** : donnent l'erreur d'amerrissage en poussée et en orbite (voir la fiche R30).
- **P40 et poussées SPS** : les checklists de poussée demandent sélecteur EMS TEST sur ∆V et MODE sur NORMAL. Dans le mode de poussée contrôlé par l'EMS (SC CONT sur SCS ou levier THC vers CLOCKWISE) le compteur ∆V/RANGE doit être supérieur ou égal à 0, et la poussée est commandée avec THRUST ON. Le checklist de TLI demande aussi EMS TEST sur ∆V et MODE sur NORMAL.
- **Rentrée sans CMC** : le tutoriel pilote la rentrée à la main avec l'EMS (CMC hors circuit), en gardant SC CONT sur SCS et CMC MODE sur FREE.

*Remarques :*
- Le tutoriel donne la conversion « V en ft/s = V en m/s / 0,348 » (checklist de retour, page 7). Ce facteur est incohérent avec les exemples du même texte (23 100 ft/s ≈ 7 040 m/s, soit un rapport de 0,3048, le facteur ft/m). À corriger ou à traiter comme une coquille.
- Les noms des positions 1 à 5 du sélecteur ne figurent pas dans les textes disponibles, seulement leurs numéros et leurs effets. Les positions ∆V SET/VHF RNG, ∆V TEST, ∆V, RNG SET et ENTRY sont, elles, nommées.
- Le seuil de 0,2 g est cité par le tutoriel pour l'angle de pénétration trop faible, et par le guide E-2448 pour la transition P64 vers P67 : ce sont deux mentions distinctes, je n'ai pas pu confirmer qu'elles désignent le même seuil de l'EMS.
- Le seuil de freinage « trop fort » du comparateur n'est pas chiffré dans les textes disponibles.
- Les documents ne précisent pas l'alimentation électrique de l'EMS ni les disjoncteurs concernés : non traité ici.
