# P54, Backup IMU Realign

P54 réaligne la plateforme de l'IMU avec un instrument de visée de secours, typiquement le COAS. Il fait la même chose que P52, mais s'emploie quand le bouton MARK ou les optiques sont en panne. Voir la fiche P52 pour les options, les alarmes et la séquence complète, et la fiche P53 pour le COAS et son étalonnage.

## Différences avec P52

- Le déroulement est celui de P52, mais la routine de marque alternative **R56** remplace R53 (et le positionnement automatique des optiques R52 n'est pas utilisé).
- **La séquence MINKEY d'alignement pour changement de plan n'existe pas en P54.**
- Les étoiles choisies par le CMC sont dans un cône centré sur l'axe d'arbre du sextant, et non sur l'axe du COAS. Si le CMC ne trouve pas deux étoiles (alarme 00405), on peut contourner sa sélection et choisir ses propres cibles.
- Les alarmes sont celles de P52, sauf 00110, 00114, 00115, 00116, 00117, 00120, 00121 et 00404, propres à R52 ou aux optiques, qui n'apparaissent pas en P54.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 54 E (après R02) | |
| 2 | V04 N06 clignotant : option de l'orientation (00001 préférée, 00002 nominale, 00003 REFSMMAT, 00004 site d'atterrissage) | Voir P52 : V22 E pour changer, PRO |
| 3 | V06 N34 (heure d'alignement, selon l'option) et, pour l'option 4, V06 N89 (coordonnées du site) | Comme en P52 |
| 4 | V06 N22 clignotant : angles de cardan voulus (OGA, IGA, MGA) | Comme en P52 : vérifier le MGA, éventuellement manœuvrer le vaisseau au RHC |
| 5 | V50 N25 clignotant, R1 = 00013 : alignement grossier | PRO : alignement grossier de l'IMU (R50), puis V16 N20 pendant l'opération |
| 6 | V50 N25 clignotant, R1 = 00015 : acquisition de corps céleste | PRO : le CMC choisit deux étoiles (alarme 00405 s'il n'en trouve pas deux). Sinon, on peut contourner la sélection automatique et choisir ses cibles, comme en P52 |
| 7 | V01 N70 clignotant : code de l'étoile proposée par le CMC | PRO ou V21 E pour en choisir une autre. Calcul (COMP ACTY) |
| 8 | V06 N94 clignotant : angles équivalents du sextant (valeurs nominales environ 0° et 57,47°) | Vérifier ou corriger par V24 E ; PRO |
| 9 | V53 clignotant : « marque de visée alternative » | Orienter le CSM aux RCS pour centrer l'étoile dans le COAS ; ENTR |
| 10 | V50 N25 clignotant, R1 = 00016 : terminer la séquence de marques | PRO pour accepter ; ENTR pour effacer et revenir à V53 |
| 11 | V01 N71 clignotant : code du corps visé | PRO ou V21 E pour corriger |
| 12 | Deuxième étoile : répéter les étapes 6 à 11 | |
| 13 | V06 N05 : écart entre les angles mesuré et stocké | PRO pour accepter (> 00070 selon un ancien document : V32 E, retour au début). Voir P52 |
| 14 | V06 N93 clignotant : angles de torsion des gyros | PRO : le CMC envoie les impulsions de couple aux gyros (R55). Voir P52 |
| 15 | V50 N25 clignotant, R1 = 00014 : contrôle de l'alignement fin | ENTR pour terminer ; PRO pour tester la précision sur une étoile (voir P52) |
| 16 | V37 E 00 E ou programme suivant | |

La séquence P52 de fin (N93, 00014) et les alarmes de torsion sont décrites dans la fiche P52 ; le guide précise qu'elles sont identiques.

## Redémarrage

P54 est protégé contre les redémarrages (comme P52, voir sa fiche).

## Programmes et routines liés

- **P52** (version normale), **P53**, **P51**, **R56**, **R54**, **R55**, **R50**.

*Remarques :*
- Les tableaux de P54 (7.2.4-1) sont illisibles dans le texte extrait : la séquence est reconstituée d'après l'ordinogramme, le texte du guide, la fiche P52 et l'Exploite DSKY.
- L'Exploite DSKY ajoute que P54 est « analogue à P52, avec les mêmes options, mais le centrage des étoiles se fait en orientant le vaisseau aux RCS au lieu de décaler arbre et trunnion », et que 00016 est refusé par E.
- Les numéros d'étapes 5, 14 et 15 reprennent le déroulé de P52 (00013, N93, 00014) : à confirmer pour P54 sur le PDF.
