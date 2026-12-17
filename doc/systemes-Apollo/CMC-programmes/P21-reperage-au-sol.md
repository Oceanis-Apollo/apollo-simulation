# P21, Ground-track Determination

P21 prédit la position future d'un véhicule (CSM ou LM) sur sa trajectoire. L'équipage donne une heure (GET) et un véhicule ; le programme intègre le vecteur d'état jusqu'à cette heure, le convertit en latitude, longitude et altitude, et affiche le résultat. Il sert à deux choses :

- **Repérer les occasions de marques de P22.** En orbite lunaire, la latitude et la longitude prédites, comparées aux cartes du terrain, permettent d'identifier à l'avance les amers à viser. L'altitude donne la durée de la fenêtre de marques.
- **Afficher les paramètres de la trajectoire future (N73).** Ce noun donne l'altitude, la vitesse inertielle et l'angle de trajectoire du vecteur d'état extrapolé. Il est utile en navigation cislunaire (après P23) et, dans certains cas près de la Lune, pour déterminer l'angle de rentrée utilisé par P37.

## Conditions d'emploi

- Seul un vecteur d'état valide est nécessaire. L'IMU n'est pas requise.
- P21 s'appelle par V37 E 21 E.

## Séquence

| Étape | Affichage | Action de l'équipage |
|---|---|---|
| 1 | | V37 E 21 E |
| 2 | V04 N06 clignotant. R1 : 00002 (code du choix du véhicule). R2 : 00001 pour ce véhicule, 00002 pour l'autre. R3 vide | PRO si le véhicule est correct. Pour le changer : V22 E, nouvelle valeur, E, puis PRO |
| 3 | V06 N34 clignotant : heure voulue (GET) en heures, minutes, secondes (au centième de seconde). Les dernières valeurs sont affichées | Pour l'heure actuelle, charger zéro dans les trois registres. Pour une autre heure, V25 E, puis les trois valeurs avec E après chacune. Puis PRO |
| 4 | Calcul (voyant COMP ACTY ; les anciens documents donnent 2 à 3 minutes) | Attendre |
| 5 | V06 N43 clignotant : R1 latitude (°, au centième ; + Nord), R2 longitude (°, au centième ; + Est), R3 altitude (n. mi., au dixième) | Lire. Puis PRO ou V34 E pour terminer, ou V32 E pour recycler (voir ci-dessous) |

L'altitude de N43 est mesurée à partir du rayon du pas de tir (Terre) ou du dernier site d'atterrissage (Lune).

### Calculer une autre heure

- **V32 E** (recycle) sur l'affichage de N43 : le programme revient à V06 N34 en proposant l'heure précédente augmentée de 10 minutes. On valide par PRO, ou on charge une autre heure par V25 E.
- Le guide précise que V32 E s'emploie quand les heures successives sont proches : le calcul repart du vecteur d'état précédent, sans garantir qu'il s'agisse d'une intégration de précision. Quand les heures sont éloignées, il est plus rapide de resélectionner P21.

### Paramètres de trajectoire (N73)

Après la fin de l'intégration, V06 N73 E affiche, à tout moment du programme :

| Registre | Contenu |
|---|---|
| R1 | Altitude (n. mi., arrondie à 10 près) |
| R2 | Vitesse inertielle (ft/s) |
| R3 | Angle de trajectoire (°, au centième) |

On peut aussi appeler V82 E après l'affichage de N43 : il donne l'apogée, le périgée et le temps de chute libre, qui complètent N73 et P37.

### Fin du programme

PRO ou V34 E sur l'affichage de N43 termine P21. Ensuite V37 E suivi du programme voulu (par exemple V37 E 00 E).

## Précision

- Plus l'heure demandée est éloignée, moins la prédiction est précise. En orbite terrestre ou lunaire, la qualité dépend surtout du modèle de potentiel gravitationnel utilisé dans l'intégration.
- En orbite lunaire, les coordonnées prédites peuvent être fausses de 1 à 2 n. mi. C'est sans conséquence pour repérer des amers sur une carte. Pour désigner dans P22 les coordonnées d'un amer inconnu et pointer automatiquement les optiques, il faut tenir compte de cette erreur probable.
- À distance cislunaire, les variations de la gravité lunaire ont un effet négligeable : N73 est assez précis.

## Alarmes

Le texte du guide ne signale aucune alarme propre à P21 pour le CSM. La version LM de P21 n'a qu'une alarme, 20430 (dépassement d'accélération pendant l'intégration, voir P00 pour le vecteur d'état sous la surface). Le risque existe probablement aussi côté CSM, à confirmer.

## Redémarrage

Le texte extrait ne donne pas de règle de redémarrage pour la version CSM. Dans la version LM, un redémarrage ramène au dernier affichage clignotant.

## Programmes et routines liés

- **P22 :** utilise les coordonnées prédites par P21 pour préparer les marques sur amers.
- **P23 :** navigation cislunaire ; N73 de P21 vérifie ensuite que la trajectoire mise à jour conduit aux bonnes conditions terminales.
- **P37 :** retour sur Terre ; N73 sert parfois à déterminer l'angle de rentrée.
- **R30 :** V82 donne apogée et périgée.
- **P20 :** peut continuer à tourner en arrière-plan pendant P21, avec certaines options seulement (tableau illisible dans le texte extrait).

*Remarques :*
- **Unités à confirmer.** Le guide donne l'altitude de N43 en n. mi. et la vitesse de N73 en ft/s. Le tutoriel (Orbiter) donne l'altitude en km (×10) pour N43 et en km pour N73, la vitesse en m/s et en R3 de N73 l'angle d'incidence (AOA) en degrés. Les valeurs réellement affichées dépendent de la version du programme du simulateur.
- **Comportement de N43 en P00.** Le tutoriel utilise V16 N43 en P00 pour suivre la position actuelle du vaisseau avec rafraîchissement continu. Dans P21, N43 est un affichage figé pour l'heure demandée.
- **Vecteur d'état du LM.** Le choix du véhicule (R2 de V04 N06) suppose que le vecteur d'état du LM soit connu. Le texte ne précise pas ce qui se passe sinon.
- **Rôle de R1 = 00002.** Les anciens documents l'appellent « le vaisseau » alors que le guide parle d'un code, comme R1 = 00024 en P20. Je ne l'ai pas confirmé.
