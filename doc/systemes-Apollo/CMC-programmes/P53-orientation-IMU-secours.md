# P53, Backup IMU Orientation Determination

P53 détermine l'orientation inertielle de la plateforme de l'IMU avec un instrument de visée de secours, le plus souvent le viseur optique d'équipage (COAS). Il fait la même chose que P51, mais s'emploie quand le bouton MARK ou les optiques (sextant) sont en panne. Voir la fiche P51 pour le principe (deux corps célestes, comparaison de l'angle mesuré à l'angle stocké, calcul de la REFSMMAT).

Le COAS est un collimateur proche d'un viseur d'avion. Il donne une image de réticule, qu'on regarde par un des hublots de rendez-vous, et sert surtout à viser la cible d'amarrage du LM. On acquiert la cible en manœuvrant le CSM (en mode impulsion minimale) jusqu'à ce que le réticule apparaisse centré sur elle.

## Différences avec P51

- L'enchaînement des affichages est celui de P51, mais la routine de marque alternative **R56** remplace R53. R56 accepte les marques, calcule les vecteurs des corps célestes et demande à l'équipage les angles d'arbre et de trunnion du sextant qui placeraient sa ligne de visée le long de celle du COAS.
- La marque se fait avec la touche **ENTR** de la console DSKY principale, et non avec le bouton MARK, pour que l'astronaute puisse regarder par un hublot de rendez-vous. P53 est conçu pour un seul astronaute, depuis la couchette droite ou gauche.
- Le positionnement automatique des optiques n'est pas utilisé.
- La précision de l'alignement est dégradée d'environ un ordre de grandeur par rapport au sextant, à peu près comme avec le télescope (SCT).
- Les mêmes restrictions et limites que P51 s'appliquent (IMU allumée depuis au moins 15 minutes, corps séparés de plus de 30°, codes inférieurs ou égaux à 50 octal, ne pas caler l'IMU).

## Étalonnage du COAS (à faire avant P53)

Il donne les angles d'arbre et de trunnion « équivalents » à charger dans R56. Il se fait par P52.

1. OPTICS ZERO sur OFF puis sur ZERO (au moins 15 s), puis V37 E 52 E.
2. V04 N06 clignotant : charger l'option REFSMMAT (V22 E, 3 E), PRO.
3. V50 N25 clignotant, R1 = 00015 : ENTR pour une acquisition manuelle de l'étoile.
4. V01 N70 clignotant : charger le code de l'étoile choisie pour l'étalonnage, mettre OPTICS ZERO sur OFF et OPTICS MODE sur CMC, PRO.
5. V06 N92 : angles d'arbre et de trunnion nécessaires pour pointer le sextant sur la cible. Centrer la cible dans le réticule du COAS puis marquer avec la touche VERB, qui fige l'affichage des angles à l'instant de la marque. Noter les angles d'arbre et de trunnion, à utiliser avec P53 et P54.
6. Pour recommencer : KEY RLSE puis réessayer. Quand c'est fini, OPTICS ZERO sur ZERO et choisir un autre programme.

Valeurs nominales indiquées par le guide : environ 0° d'arbre et 57° de trunnion (57,470° sur l'ordinogramme de P54). Une ancienne source donne 57,362° (voir remarques).

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 53 E | |
| 2 | V50 N25 clignotant, R1 = 00015 : acquisition d'un corps céleste | Manœuvrer le vaisseau pour amener un corps dans le champ du COAS (surveiller le FDAI : blocage de cardan). PRO pour aller à la visée, ENTR pour un alignement grossier à (0, 0, 0) d'abord (V41 N22 avec trois zéros ; NO ATT s'allume pendant l'opération) |
| 3 | V06 N94 clignotant : angles d'arbre et de trunnion équivalents du sextant (R1, R2) | Vérifier ou corriger par V24 E, puis PRO |
| 4 | V53 clignotant : « effectuez la marque de visée alternative » | Orienter le CSM pour centrer le corps dans le réticule du COAS, puis ENTR. Le CMC enregistre les trois angles de cardan, les angles de secours et l'heure |
| 5 | V50 N25 clignotant, R1 = 00016 : terminer la séquence de marques | PRO pour accepter la marque ; ENTR pour l'effacer et revenir à V53 |
| 6 | V01 N71 clignotant : code du corps visé | PRO si correct ; sinon V21 E, charger le bon code, PRO |
| 7 | Si le code est 00 (planète) : V06 N88 clignotant, vecteur de la planète | PRO ou V25 E pour corriger. Pour 01 à 45 (étoile), le CMC prend les données stockées ; pour 46, 47, 50 (Soleil, Terre, Lune), il les calcule |
| 8 | Retour à l'étape 2 pour le deuxième corps | Répéter les étapes 2 à 7 |
| 9 | V06 N05 clignotant : écart entre l'angle mesuré et l'angle stocké (R1) | PRO si acceptable (le CMC calcule alors la REFSMMAT). V32 E sinon : retour au début |

L'écart acceptable n'est pas chiffré par le guide ; l'ancien document donne : si R1 de N05 est supérieur à 00070 (0,70°), recommencer par V32 E.

## Alarmes

Identiques à celles de P51, sauf 00110, 00114 et 00121, qui ne viennent pas des visées de secours. Voir la fiche P51 (00210 IMU non en marche, 00211 et 00217, 31211, etc.).

## Redémarrage

P53 est protégé contre les redémarrages.

## Programmes et routines liés

- **P51** (version normale), **P54** (réalignement de secours), **P52** (étalonnage du COAS), **R56**, **R54** (écart des visées).

*Remarques :*
- **Valeur du trunnion équivalent :** le guide donne « environ 57° » (57,470° dans l'ordinogramme de P54) ; l'Exploite DSKY donne 000,00° et 57,362° (commande V41 N91 pour amener l'optique à 0 et 57,362°). À confirmer avec NASSP.
- **Description de l'Exploite DSKY :** P53 y est présenté comme un alignement en centrant deux étoiles dans les optiques de bord en orientant le vaisseau aux RCS (le texte parle du sextant plutôt que du COAS). Il décrit la même séquence : V37 E 53 E, V50 N25 00015, E pour le triple zéro (V41 N22), V06 N94, V53 avec marque par E, V50 N25 00016, V01 N71 (V21 E pour corriger le code), V06 N05, V37 E 00 E.
- Les tableaux P53 (7.2.3-1) sont illisibles dans le texte extrait. La séquence ci-dessus vient du texte du guide, de la fiche P51 et de l'Exploite DSKY.
