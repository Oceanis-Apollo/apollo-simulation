# P17, CSM Transfer Phase Initialization Search (TPI)

P17 accepte une heure de TPI (TIG de l'initiation de la phase de transfert) saisie par l'équipage et calcule à partir d'elle les paramètres d'une manœuvre de transfert à énergie minimale avec périapside sûr, ainsi que l'interception qui en résulte. Il permet à l'équipage de choisir le secteur de recherche de la trajectoire de transfert : angle central inférieur ou supérieur à 180° à partir de la position du CSM (véhicule actif) à l'heure de TPI.

P17 figure dans les programmes de la carte COLOSSUS (« recherche pour la TPI ») et dans le tableau d'AC Electronics (COLOSSUS 2A) parmi les programmes du mode lancement. Il n'est pas dans le guide E-2448 rév. 4.

## Conditions

- Si P20 tourne en même temps, l'équipage peut s'arrêter sur n'importe quel affichage clignotant, activer R21 ou R23 (marque de visée de rendez-vous) et prendre des marques optiques, ou laisser s'accumuler les marques de distance VHF.
- Le programme utilise l'indicateur de véhicule actif (celui qui fait les poussées de rendez-vous), positionné au début de chaque programme de pré-poussée.
- Programme sélectionné par l'équipage au DSKY (V37 E 17 E). L'AC Electronics indique que la manœuvre de TPI elle-même est ensuite préparée avec le programme TPI (P34).

## Affichages

| Affichage | Contenu |
|---|---|
| V06 N37 | Heure du TPI (heures, minutes, secondes) |
| V06 N72 | R1 angle delta de TPI (°, + si le véhicule actif est en avance), R2 altitude delta de TPI (n. mi., + si le véhicule passif est au-dessus), R3 option de recherche : 00001 = interception à angle central < 180°, 00002 = angle central > 180° |
| V06 N58 | R1 altitude du péricentre après TPI (n. mi.), R2 ΔV de TPI (ft/s), R3 ΔV de TPF (ft/s) |
| V06 N55 | R1 code de périgée (1 = périgée entre TPI et TPF, 2 = périgée après l'interception), R2 vide, R3 angle central du véhicule passif (°) |

## Alarme

| Code | Signification |
|---|---|
| 00124 | La recherche de TPI par P17 n'a pas trouvé de péricentre sûr |

*Remarques :*
- Les registres de N72 (option de recherche) et de N55 viennent des tableaux d'AC Electronics (COLOSSUS 2A) ; la séquence détaillée de touches (ordre exact, validations) n'est pas décrite dans les sources lues. Je ne l'ai donc pas inventée.
- Le guide E-2448 rév. 4 ne mentionne pas P17.
