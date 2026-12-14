# P02, Gyro Compassing

P02 amène la plateforme à l'orientation exacte de lancement. Il tourne depuis la fin de P01 jusqu'au décollage. Il s'appelle automatiquement après l'alignement grossier de P01 et ne peut pas être appelé avec V37.

## Déroulement

1. **Nivellement.** À l'entrée, une routine de nivellement dure 640 secondes. Elle amène les composantes inertielles horizontales (gyroscopes et accéléromètres des axes X et Y) dans un plan perpendiculaire à la verticale locale.
2. **Gyrocompassage.** Une fois le nivellement terminé, la routine de gyrocompassage démarre et continue jusqu'au décollage. Elle fournit au décollage un alignement connu en azimut.
3. **Décollage.** Le programme s'arrête quand l'unité d'instrumentation du lanceur Saturn fixe le signal de décollage : P11 est alors sélectionné automatiquement. L'équipage peut aussi déclencher ce passage lui-même avec V75 E, qui fixe le signal de décollage de secours.

## Vérifier l'orientation de la plateforme

Dès que P02 s'affiche, on contrôle la cohérence entre le FDAI et l'IMU avec V16 N20 E : R1 donne le roulis, R2 le tangage, R3 le lacet des angles de cardan, en centièmes de degré. Si la centrale est correctement initialisée avec le vaisseau vertical, le tangage doit valoir environ 90° et le lacet environ 0°. Le roulis dépend de l'azimut de lancement. Les valeurs fluctuent de quelques centièmes de degré, à cause de la numérisation des résolveurs. Un exemple de scénario donne +15198, +09005, +00014, soit environ 152°, 90° et 0°.

Pendant les trois heures de prélancement, la Terre tourne, mais l'IMU garde une direction fixe dans l'espace : l'orientation voulue au décollage a été fournie par avance au calculateur, et la sphère du FDAI n°1 ne se met à tourner qu'au décollage.

## Contrôler et charger les données de lancement

P02 permet de vérifier ou de modifier les variables propres au lancement. On peut aussi les ignorer : le calculateur utilise alors les données du fichier de scénario. Le tutoriel et les procédures donnent les exemples ci-dessous.

| Donnée | Affichage | Chargement | Exemple |
|---|---|---|---|
| Azimut de lancement | V06 N29 E : R1 | V21 E, puis +0NNNN E (azimut en centièmes de degré) | +07205 pour AS-205 (Apollo 7), +07212 pour AS-503 (Apollo 8) |
| Orbite d'attente visée | V06 N44 E : R1 apogée, R2 périgée | V21 E, puis la valeur de R1 ; V22 E, puis celle de R2 | 18594 et 18316 (Apollo 7, tutoriel) ; 18700 et 18900 (AS-503) |
| Heure de mise à feu | V06 N33 E : R1 heures, R2 minutes, R3 secondes | V25 E, puis les trois valeurs | 00016, 00002, 04500 pour AS-205, soit 16 h 02 min 45,00 s TU |

Pour relire une valeur après chargement, V16 E affiche de nouveau le registre ; V16 N29 E, V16 N44 E et V16 N33 E contrôlent les trois données.

*Remarques :*
- Les registres de N44 sont donnés en kilomètres × 100 dans les procédures de prélancement. Dans le guide E-2448, les affichages N44 des autres programmes sont en milles marins. L'unité en prélancement est à confirmer.
- Le tutoriel indique que le calculateur peut « puiser » ces données dans le scénario d'Orbiter si on ne les charge pas. C'est propre au simulateur.

## Changer l'azimut de lancement

À tout moment pendant P02 :

| Étape | Affichage DSKY | Action de l'équipage |
|---|---|---|
| 1 | | V78 E |
| 2 | V06 N29 : azimut de lancement actuel en R1 | V21 E, puis charger l'azimut voulu |
| 3 | | PRO quand le contenu de N29 est satisfaisant |

Le CMC oriente alors l'IMU vers le nouvel azimut. Le programme repasse par le nivellement, pour 320 secondes cette fois, et le gyrocompassage reprend vers le nouvel azimut.

## Avant le décollage

- P02 doit tourner sans interruption pendant au moins 45 minutes avant la vérification optique de P03.
- P02 ne s'obtient que par P01 : le guide ne donne pas d'autre accès.
- V98 (résultats du test des systèmes) ne fonctionne plus une fois P02 en cours.

*Remarques :*
- Le guide E-2448 ne décrit, pour P02, ni alarmes, ni règle de redémarrage dans le texte extrait. À compléter après lecture des pages en image.
- Les diagrammes de la boucle de nivellement et de la boucle d'azimut, figures du guide, ne sont pas repris ici.
- Le guide ne dit pas ce qui se passe si P02 est interrompu avant la fin du nivellement ; je n'ai pas fait de supposition.

## Sortir de P02

- **Retour en attente :** V37 E 00 E fait sortir de P02 et revient en P00.
- **Mise en veille par erreur :** si P06 est appelé pendant P02 (V37 E 06 E), le voyant STBY s'allume aussitôt et la touche PRO n'a pas d'effet. Pour sortir de la veille, taper V37 E 00 E pour repasser en attente, puis V37 E 01 E : P01 se relance et s'enchaîne sur P02.

## Programmes et verbes liés

- **P01 :** précède P02.
- **P03 :** vérification optique de l'alignement obtenu par P02.
- **P11 :** sélectionné automatiquement au décollage.
- **V75 :** signal de décollage de secours.
- **V78 :** changement de l'azimut de lancement (N29).
