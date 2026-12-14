# P22, Orbital Navigation

P22 sert à prendre des marques optiques (sextant) sur un amer lunaire ou sur le site d'atterrissage, pour suivre un point connu du sol pendant le passage du CSM au-dessus. Conçu pour mettre à jour le vecteur d'état et cartographier des sites, il est utilisé dans les missions G et H sous une forme restreinte.

**Usage réel (rev. 4).** Les marques ne sont pas traitées à bord. Seules deux applications sont autorisées : marquer un amer connu, et suivre un site d'atterrissage préchargé. Les marques sont renvoyées au sol (voie descendante) avec la trace au sol ; le sol calcule le vecteur d'état et l'attitude d'acquisition pour la séquence suivante, et les envoie par liaison montante. La matrice W est nulle, donc les mises à jour de position et de vitesse affichées valent zéro.

Les options qui permettent de traiter les marques à bord, de cartographier des amers inconnus ou de désigner un site décalé ne sont pas utilisées.

## Conditions d'emploi

- **IMU en fonctionnement et alignée récemment** : les angles de l'optique enregistrés à chaque marque sont référencés aux angles de la plateforme. L'alignement se fait par P52, en général environ une heure avant P22, avec l'option site d'atterrissage (axe X de l'élément stable aligné sur la verticale locale du site).
- **Vecteur d'état à jour**, et coordonnées de l'amer fournies par le sol.
- **Attitude d'acquisition** atteinte avant l'appel, par V49 (R62). Pour une acquisition à 22° de piqué avec 10° de roulis (le guide dit « à gauche » à cet endroit) : V49 E puis, dans N22, charger 10°, 248° et 0°. Les valeurs sont données dans l'ordre roulis, tangage, lacet (248° = 112° de piqué par rapport à la verticale locale de l'amer).
- **Optiques** positionnées à 0° d'arbre et 45° de trunnion avant l'appel : V41 E N91 E, charger R1 et R2 avec 000.00 et 45.000, ou, à la main : OPTICS ZERO sur OFF, OPTICS MODE sur MANUAL, mener le trunnion à 45° avec l'OHC, remettre OPTICS MODE sur CMC.
- P22 s'appelle 5 à 10 minutes avant le point de plus grande proximité de l'amer.
- Les anciens documents ajoutent de centrer les optiques à zéro avant (V16 N91 jusqu'à R1 = R2 = 0, commutateur MODE du panneau 122 sur ZERO puis MANUAL) et de placer le vaisseau en attitude PROGRADE.

## Séquence

### Préparation facultative : rotation de tangage avec P20 (option 2)

Pour imposer un tangage constant pendant la prise de marques, on peut régler P20 en option 2 avant d'appeler P22 : V37 E 20 E, option 2 (R2 = 00002), vecteur de rotation (N78), vitesse et bande morte (N79), heure de début (N34, GET ; une heure passée lance la rotation immédiatement). Voir la fiche P20.

### P22 proprement dit

| Étape | Affichage | Action |
|---|---|---|
| 1 | | V37 E 22 E |
| 2 | V06 N45 clignotant : R3 = angle de cardan moyen maximal possible (MGA, angle entre YSM et Y×R) | Vérifier qu'il est acceptable ; PRO |
| 3 | V05 N70 clignotant : R2 = A B C D E (A : 1 amer connu, 2 amer inconnu ; B : indice de décalage ; C : inutilisé ; DE : numéro d'amer) | R2 = 10001 pour le site d'atterrissage préchargé, 10000 pour un amer connu non stocké. Corriger par V22 E si besoin ; PRO |
| 4 | V06 N89 clignotant, seulement si R2 = 10000 : latitude (R1, °), longitude divisée par 2 (R2, °), altitude (R3, n. mi.) | Charger les coordonnées de l'amer (V25 E) ; PRO |
| 5 | V06 N92 clignotant : angles d'arbre (R1) et de trunnion (R2) vers lesquels R52 pointe les optiques | Vérifier ; PRO. N92 n'apparaît que si OPTICS ZERO est sur OFF et OPTICS MODE sur CMC |
| 6 | V51 clignotant (R53, routine de marques) | Commutateur sur MAN. Acquérir l'amer, MARK à chaque marque. MARK REJECT efface la dernière marque |
| 7 | V50 N25 clignotant, R1 = 00016 (après la cinquième marque) | PRO pour terminer la séquence |
| 8 | V05 N71 clignotant : identification de la mesure (comme N70) | Vérifier ; PRO |
| 9 | V06 N49 clignotant : R1 écart de position (n. mi.), R2 écart de vitesse (ft/s) | Maintenir 11 s puis PRO. La matrice W étant nulle, les deux écarts valent zéro |
| 10 | V06 N89 clignotant : coordonnées retenues | Contrôler ; V34 E. P22 se termine |
| 11 | V37 clignotant | V37 E 00 E (le guide parle aussi d'un retour en CMC automatique pour les optiques) |

Un site décalé se désigne par V52 E après la marque ; l'indice du décalage est alors affiché dans N71 R2. Cette fonction n'est pas utilisée.

### Faire les marques

- **Cinq marques** régulièrement espacées sur la fenêtre de ±55° autour du point le plus proche. Les marques symétriques valent mieux que des marques aux extrémités de la fenêtre.
- **Intervalle** : environ 19° (25 s) pour la fenêtre minimale de 76° (100 s) ; environ 27,5° (45 s) pour la fenêtre maximale de 110° (180 s).
- Les anciens documents (tutoriel) indiquent cinq marques séparées de 10 s ; ce n'est pas le calendrier du guide.
- **Auto-optique** : R52 pilote l'optique vers l'amer. Il suit automatiquement quand le trunnion passe en dessous d'environ 49,775°.
- **Trunnion > 90°** : alarme 00404 (voir plus bas).

## Modes de suivi de l'amer

La mission détermine l'attitude du vaisseau et la vitesse de tangage pendant la prise de marques. Le guide décrit deux modes principaux :

- **Mode I (CSM/LM amarrés).** Le LM masque une partie du champ des optiques, donc l'attitude est décidée avant la fenêtre : −2,1° sous l'horizontale locale à 90 s avant le point de plus grande proximité, puis tangage de −0,3°/s. L'amer entre dans le champ du télescope (SCT) 148 s avant, dans celui du sextant (SXT) 112 s avant.
- **Mode III (après séparation).** Maintien à 22° sous l'horizontale locale, puis tangage de −0,05°/s (orbrate). Il coûte le moins de carburant RCS : c'est la méthode standard hors amarrage.
- Mode II (mélange des deux) et mode IV (mode roulis) ne sont pas utilisés.

Pour obtenir le tangage voulu : charger un petit taux dans le DAP et commander une manœuvre vers une attitude lointaine (environ 45°) ; ou, après acquisition, imposer le taux avec le contrôleur à impulsion minimale en CMC FREE ; ou P20 option 2.

Quand l'amer est dans le plan orbital, il faut rouler le vaisseau (environ 10°) pour éviter des vitesses d'arbre excessives. Le guide dit « à droite » dans l'étude de la vitesse d'arbre et « à gauche » dans la préparation de l'attitude d'acquisition : à confirmer. Si l'amer est nettement hors de la trace, l'angle doit être adapté. La limite de vitesse de l'arbre est de 15°/s.

## Alarmes

Quand PROG s'allume, V05 N09 E affiche le code. Après correction, RSET.

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJECT pressé alors qu'il n'y a pas de marque à rejeter | RSET, continuer |
| 00115 | V41 N91 tapé alors que OPT MODE n'est pas sur CMC (OPR ERR allumé aussi) | OPT MODE sur CMC et OPT ZERO sur OFF |
| 00116 | OPT ZERO sorti de ZERO avant 15 s | Remettre sur ZERO 15 s |
| 00120 | Demande de couple optique alors que les optiques n'ont pas été mises à zéro depuis le dernier démarrage | OPT ZERO sur OFF puis ZERO pendant environ 15 s |
| 00121 | Vitesse d'attitude trop grande : marque rejetée | Refaire la marque |
| 00210 | IMU non en fonctionnement | Refaire la mise sous tension ; sinon fresh start (V36) et contacter le sol |
| 00220 | Orientation de l'IMU inconnue | Aligner l'IMU. Si elle est alignée, positionner le drapeau REFSMMAT |
| 00404 | Un trunnion de plus de 90° serait nécessaire | Manœuvrer jusqu'à ce que l'optique puisse atteindre l'amer. Le voyant peut être remis à zéro quand le trunnion repasse sous 90° |

## Redémarrage

Le texte extrait ne donne pas de règle de redémarrage propre à P22.

## Programmes et routines liés

- **P21** : prévoit où se trouve l'amer et la fenêtre de marques.
- **P52** : alignement de l'IMU avant P22.
- **P20** option 2 : tangage constant.
- **R02, R52, R53, R62 (V49)** : contrôle de l'IMU, positionnement automatique de l'optique, marques, manœuvre définie par l'équipage.

*Remarques :*
- **Table des procédures illisible par endroits.** La numérotation des étapes de la table du guide est incomplète ; l'enchaînement donné ici suit le texte et les ordinogrammes. L'usage de V22 E à l'étape N70 (« sélection de l'auto-optique ») est ambigu dans le texte extrait : à confirmer.
- **N89 en latitude/longitude.** Le guide donne latitude et longitude/2 en degrés (xx.xxx) et l'altitude en n. mi. Les anciens documents donnent la même structure (latitude ×1000, longitude/2 ×1000, altitude ×100 n. mi.) . Le tutoriel emploie des km pour d'autres noms comme N43.
- **Option de repérage N71.** Un ancien document propose V22 E 10000 E à l'affichage de N71 pour une « land mark connue ». Je n'ai pas pu relier cela au guide ; à confirmer.
- **Mise à jour du vecteur d'état.** Les anciens documents décrivent P22 comme un moyen de mettre à jour le vecteur d'état avec cinq pointages et conseillent P52 si les écarts sont notables. Ce n'est pas le fonctionnement de la rev. 4 (marques non traitées), mais cela peut s'appliquer à la version du simulateur.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics ; la source ne donne pas de consigne de correction.

- 00112 : marque non acceptée (SXTMARK).
- 00113 : pas d'entrées de marque (SXTMARK).
- 00114 : marque faite mais non désirée (SXTMARK).
- 00122 : marque non demandée (SXTMARK).
- 00421 : débordement de la matrice W (intégration).
