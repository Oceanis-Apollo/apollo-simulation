# P52, IMU Realign

P52 réaligne la plateforme de l'IMU. Il sert à deux choses : éliminer l'incertitude sur l'orientation de la plateforme causée par la dérive non compensée des gyroscopes, et amener la plateforme dans une orientation plus commode que l'orientation connue. Le programme calcule l'orientation de la plateforme par rapport à l'orientation voulue, puis les variations d'angles de cardan nécessaires pour l'atteindre.

L'orientation de la plateforme se définit par rapport au BRCS, grâce à la REFSMMAT. Tant qu'elle est stockée et valide, le drapeau REFSMMAT est levé, et tous les programmes qui le testent (P20, P30) savent que l'orientation est connue. Si la REFSMMAT est invalide ou inconnue, le drapeau est baissé. P52 ne détermine pas lui-même l'orientation inconnue : pour cela, on passe d'abord par P51 (ou P53 en secours).

Après trois ou quatre heures sans réalignement, la dérive normale des gyroscopes écarte la plateforme de la REFSMMAT stockée d'environ 0,03° par axe. Avant une manœuvre critique, on réaligne donc la plateforme sur des visées d'étoiles ou de planètes dont les coordonnées sont connues dans le BRCS.

## Avant de l'appeler

- L'IMU est sous tension depuis environ 15 minutes, pour que les gyroscopes (IRIG) se stabilisent.
- Le sous-système optique (OSS) est allumé depuis environ 30 minutes, pour que les optiques se stabilisent thermiquement.
- L'orientation de la plateforme a été déterminée par P51 ou P53 (sinon, alarme 00220).
- La routine de chargement du pilote automatique R03 a été exécutée.
- Il faut compter environ cinq minutes pour un opérateur expérimenté, plus environ quinze minutes d'adaptation de la vue à l'obscurité avant de voir les étoiles dans l'optique.

## Les quatre options

| Code | Option | Principe |
|---|---|---|
| 00001 | Préférée (Preferred) | Prend comme orientation voulue celle de l'axe X du vaisseau pour la prochaine poussée, calculée par P40 ou P41, ou chargée par P27. L'axe X de la plateforme devient parallèle à l'axe X du vaisseau, donc quasi parallèle à la poussée du SPS : les effets de la dérive sous accélération sont minimisés. Peut aussi servir à fixer l'axe de roulis pour le contrôle thermique passif (Barbecue). |
| 00002 | Nominale (Nominal) | Orientation « tête en haut, ailes à plat », indépendante de la REFSMMAT et de la poussée. Elle ne dépend que du vecteur d'état du CSM et fournit un horizon artificiel pratique sur le FDAI en orbite. L'axe −Z de la plateforme est aligné sur le vecteur rayon à l'heure choisie. Peu utilisée. |
| 00003 | REFSMMAT | Réaligne la plateforme sur la REFSMMAT déjà stockée, pour éliminer la dérive. L'orientation actuelle et l'orientation voulue sont identiques, donc l'alignement grossier (R50) est sauté. Seules les visées d'étoiles et l'alignement fin sont faits. |
| 00004 | Site d'atterrissage (Landing Site) | Aligne l'axe X de la plateforme parallèlement au vecteur du site d'atterrissage lunaire, à l'heure prévue de l'atterrissage ou du décollage. Permet de donner la même REFSMMAT au CSM et au LM. Plus utilisée que l'option nominale. |

Un cas particulier est le réalignement de changement de plan : il est déclenché par la séquence de rendez-vous MINKEY, et non par l'option de V04 N06. Il se fait par couple d'impulsions (pulse torquing) vers un site fictif à 45° de latitude, avant la manœuvre hors plan, puis de nouveau vers le site réel après la manœuvre. Cela évite le blocage des cardans pendant la rotation du vaisseau.

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 52 E | R02 vérifie l'IMU et la REFSMMAT. En cas de problème, alarme 00210 ou 00220, et P52 se termine. |
| Choix de l'option | V04 N06 clignotant, R1 = 00001 (« précisez l'option »), R2 = option supposée par le CMC | PRO pour accepter ; sinon V22 E puis le code de l'option voulue | R2 vaut 00001 si une orientation préférée est stockée, 00003 sinon. |
| Heure d'alignement | V06 N34 clignotant, avec l'heure proposée en R1, R2, R3 (tout à zéro = heure présente) | PRO pour accepter ; sinon V25 E puis l'heure | Pas affiché pour les options préférée et REFSMMAT, qui n'intègrent aucun vecteur dans le temps. |
| Site d'atterrissage (option 00004 seulement) | V06 N89 clignotant : latitude en R1, demi-longitude en R2, altitude en R3 | PRO pour approuver, après correction éventuelle | Latitude et demi-longitude au 0,001°, altitude au 0,01 mille marin. Une orientation préférée précédemment stockée est perdue. |
| Angles de cardan | V06 N22 clignotant : angles OGA, IGA, MGA au 0,01° | PRO si l'angle de cardan moyen (MGA) est acceptable. Sinon, manœuvrer le vaisseau avec le RHC et taper V32 E pour recalculer. | Angles calculés pour l'orientation actuelle du vaisseau et la nouvelle orientation de la plateforme. |
| Alignement grossier | V50 N25 clignotant, R1 = 00013 (« effectuez l'alignement grossier ») | PRO : alignement grossier normal par R50. ENTR : alignement grossier par couple d'impulsions (pulse torquing), sans visées | Voir plus bas. |
| Acquisition de corps célestes | V50 N25 clignotant, R1 = 00015 | PRO | Le CMC choisit deux étoiles de son catalogue, visibles dans l'attitude actuelle. |
| Choix de la cible | V01 N70 clignotant, avec le code du corps céleste en R1 | PRO, ou V21 E puis le code correct | Pour une planète (code 00000), V06 N88 présente les composantes du vecteur unitaire de la planète dans le BRCS, modifiables par V25 E. |
| Positionnement optique | V06 N92 : angle de l'arbre en R1, angle de trunnion en R2 | Aucune réponse, c'est un affichage d'information. Placer le commutateur Optics Mode sur MAN | R52 pilote l'arbre et le trunnion vers la cible. |
| Visée | V51 clignotant | Centrer la cible dans le réticule du SXT ou du SCT, appuyer sur MARK. MARK REJECT pour rejeter et recommencer | R53 enregistre l'heure, les angles de cardan et les angles optiques. |
| Fin des marques sur la cible | V50 N25 clignotant, R1 = 00016 | PRO | Le marquage sur cette cible est terminé. |
| Identification de la cible | V01 N71 clignotant, avec le code stocké | PRO, ou V21 E puis le bon code si la cible marquée n'est pas celle prévue | Remettre alors le commutateur Optics Mode sur CMC pour viser la seconde étoile. |
| Seconde étoile | Retour à V01 N70 | Répéter la séquence : positionnement, visée, identification | |
| Contrôle des visées | V06 N05 : différence entre l'angle réel et l'angle mesuré entre les deux corps | PRO pour accepter, V32 E pour rejeter | R54 compare. Pour mémoire, les écarts typiques d'Apollo 12 étaient de 0,00 à 0,03°. |
| Alignement fin | V06 N93 clignotant : angles de couple d'impulsions pour chaque axe | PRO pour torquer, ou V32 E pour renoncer | R55 calcule et applique les corrections aux gyroscopes. Pendant l'opération, V16 N20 affiche les angles de cardan. |
| Contrôle final | V50 N25 clignotant, R1 = 00014 (« effectuez le contrôle d'alignement fin ») | ENTR pour terminer. PRO pour tester la précision avec une étoile : le CMC revient à 00015, puis V01 N70, puis affiche une étoile dans le SXT | ENTR termine P52. Le réalignement est accompli. |

*Remarques :*
- Le tableau suit l'ordre des paragraphes du guide. Dans le texte extrait, les tableaux d'affichages sont illisibles ; les codes viennent des paragraphes de texte et des organigrammes lisibles, à confirmer sur les pages en image.
- Le chargement de la latitude, de la demi-longitude et de l'altitude du site à l'écran N89 passe par un verbe de chargement non lisible dans le texte extrait : à confirmer.
- Le guide place le seuil de blocage des cardans à 85° d'angle de cardan moyen pour P52. Notre fiche IMU donne 70°, valeur donnée dans le manuel du module de commande. Les deux chiffres sont à concilier.

## Alignement grossier et alignement fin

**Alignement grossier normal (R50).** L'IMU passe en mode d'alignement grossier et le voyant NO ATT s'allume. Les boucles de stabilisation des gyroscopes sont ouvertes : le CMC ne suit plus l'orientation inertielle du vaisseau. Si le vaisseau change d'attitude pendant l'opération, la plateforme n'atteint pas l'orientation voulue. La précision est d'environ 1°, et l'opération prend environ 15 secondes quel que soit l'angle. Si aucun cardan ne doit bouger de plus d'un degré, R50 est sauté. Le CMC enregistre l'orientation voulue comme REFSMMAT et lève le drapeau. Comme la précision est limitée, deux visées d'étoiles sont nécessaires ensuite.

**Alignement grossier par couple d'impulsions.** L'IMU passe en mode d'alignement fin et les boucles de stabilisation restent fermées. La précision est d'environ 40 secondes d'arc, et la plateforme reste sensible aux changements d'attitude. Le défaut est la lenteur : environ 2 secondes par degré, un axe à la fois. Il dispense des visées d'étoiles. Après le couple d'impulsions, V16 N20 affiche les angles de cardan, et le CMC passe directement au contrôle final 00014.

**Alignement fin.** Il suit les visées. Les gyroscopes sont torqués dans l'ordre Y, Z, X. Pendant l'opération, les boucles restent fermées et le vaisseau n'a pas besoin de garder une attitude constante : si le DAP est actif, il suit la plateforme.

*Remarques :*
- Pendant le couple d'impulsions, V16 N93 donne des chiffres de plus en plus faux, car la mise à l'échelle change pendant l'opération. Le guide recommande V16 N20 (angles de cardan) comme affichage plus fiable.

## Précision des visées

- Le SXT détermine les directions d'étoiles à environ 0,01°, le SCT à environ 0,05°.
- Garder le Soleil à au moins 60° de l'axe du SCT et à 15° au moins des lignes de visée du SXT. Le couvercle ablatif autour des optiques peut parfois refléter la lumière.
- Avec le LM attaché, la précision est meilleure pour un angle d'arbre compris entre 100° et 270° et un angle de trunnion inférieur à 45°.
- Les étoiles choisies par le CMC ne doivent pas être occultées par le Soleil, la Terre ou la Lune, et doivent être séparées d'un certain angle. Le guide donne des valeurs partiellement lisibles (entre « 76 et 30 » degrés dans le texte extrait) : à confirmer.
- Si le trunnion requis dépasse 49,775° sans atteindre 90°, aucune alarme n'est affichée : le trunnion s'arrête à 49,775° et l'équipage doit manœuvrer le vaisseau pour acquérir la cible.
- Le CMC ne cherche que des étoiles ; l'équipage peut viser des étoiles ou des planètes. Les optiques peuvent aussi être positionnées sur une étoile masquée par le LM : le cas échéant, chercher une autre cible avec le contrôleur optique.

## Alarmes

Quand le voyant PROG s'allume, taper V05 N09 E pour afficher le code, si le CMC ne l'a pas déjà fait, agir, puis RSET pour éteindre le voyant et poursuivre.

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJECT appuyé sans qu'aucune marque n'ait été prise | RSET, puis éteindre OPR ERR et continuer. |
| 00114 | Trop de marques ont été prises | RSET et continuer. |
| 00115 | V41 N91 a tenté de piloter les optiques alors que le commutateur Optics Mode n'était pas sur CMC | Mettre Optics Mode sur CMC, Optics Zero sur ZERO, puis RSET. |
| 00117 | V41 N91 (alignement grossier des optiques) ne peut pas être exécuté maintenant : le CMC a réservé les OCDU à un autre usage | RSET et ne pas exécuter V41 N91. |
| 00116 | Optics Zero passé sur OFF avant les 15 s de remise à zéro | Remettre Optics Zero sur ZERO, RSET, attendre 15 s. |
| 00120 | Optiques non à zéro lors d'une demande de couple d'optiques | Optics Zero sur OFF puis sur ZERO, RSET, attendre 15 s. |
| 00121 | Marque faite pendant un transitoire de commutation des CDU ou une rotation trop rapide du vaisseau | RSET et refaire la marque. |
| 00206 | Remise à zéro des CDU par V40 refusée pendant un blocage de cardan | RSET, puis V41 N20 E, charger 00000 E trois fois, puis V40 E. |
| 00207 | Mise sous tension de l'ISS non présente depuis 90 s | RSET et attendre. |
| 00210 | IMU non en fonctionnement | La mettre sous tension, puis relancer. |
| 00211 | Les angles de cardan sont à plus de 2° de la position commandée à l'alignement grossier | Afficher V06 N20 E pour mesurer l'écart. Poursuivre, noter les angles de couple d'impulsions, puis faire le contrôle d'alignement fin. |
| 00217 | Échec de commutation de mode de l'ISS, peut-être une coupure d'alimentation pendant l'alignement | RSET et recommencer l'étape en cours. |
| 00220 | IMU non alignée, aucune REFSMMAT stockée | RSET et exécuter P51. |
| 00401 | Les angles voulus conduisent au blocage des cardans | RSET, puis choisir de nouveaux angles ou manœuvrer le vaisseau pour l'éviter. |
| 00402 | Réponse incorrecte : ENTR après la poussée, au lieu de PRO, sur la demande de couple d'impulsions de changement de plan | Taper PRO pour effectuer le couple d'impulsions. |
| 00404 | Les optiques ne peuvent pas acquérir la cible (trunnion requis supérieur à 90°). Affiché automatiquement par R52 avec V05 N09 | Manœuvrer le vaisseau jusqu'à ce que la cible soit accessible, puis PRO ; ou V34 E pour terminer le positionnement automatique. |
| 00405 | Le CMC n'a pas trouvé deux étoiles dans l'attitude actuelle | Manœuvrer le vaisseau, puis V32 E ; ou acquérir manuellement un corps céleste, puis PRO (il faudra alors fournir son code). |

*Remarques :*
- Certaines consignes du guide sont tronquées dans le texte extrait (00110, 00114, 00207, 00211, 00217) : elles sont reprises sous forme abrégée, à confirmer sur les pages en image.
- Le texte extrait est partiel : certaines alarmes de la liste du guide peuvent manquer.

## Utilisations typiques

**Préparer une poussée SPS.** Pendant P40, l'option préférée de P52 est appelée. Séquence typique : le programme de ciblage P3x détermine l'heure d'allumage et le ΔV ; P40 calcule l'attitude préférée et affiche les angles de cardan (V50 N18) ; on interrompt P40, puis on appelle P52, qui propose l'option préférée. P52 traite l'attitude préférée comme orientation voulue de la plateforme. Si la plateforme est déjà dans la bonne orientation, l'option REFSMMAT sert à supprimer la dérive accumulée depuis le dernier alignement. Pendant le couple d'impulsions, le DAP fait suivre au vaisseau la plateforme (commutateur de mode CMC sur HOLD) ; l'attitude préférée n'est obtenue ainsi que si les angles de cardan sont à (0, 0, 0). On revient ensuite au début de P40.

**Éviter le blocage des cardans en changement de plan.** Procédure par site fictif : lancer P52 avec l'option du site d'atterrissage (00004), prendre l'heure présente comme heure d'alignement, charger une latitude de 45°, sans changer la demi-longitude ni l'altitude, puis effectuer le couple d'impulsions. Après la poussée, remettre le vaisseau à zéro en lacet sur le FDAI, relancer P52 avec le site réel, vérifier l'heure et les coordonnées, puis torquer la plateforme de nouveau dans le plan, et enfin PRO pour acquérir des étoiles.

**Test de dérive des gyroscopes.** Pendant R55, on note les angles de couple d'impulsions (V06 N93) et l'heure, puis on commande le couple. La dérive se déduit de ces angles ; le test est plus précis si la plateforme dérive pendant plusieurs heures, et les changements d'attitude n'affectent pas le résultat.

*Remarques :*
- La procédure de changement de plan est présentée avec les étapes numérotées du guide, dont le texte extrait n'est pas complet. Les valeurs et l'ordre sont à confirmer avant usage.

## Routines liées

- **R02 :** contrôle de l'état de l'IMU, au lancement du programme.
- **R50 :** alignement grossier de la plateforme.
- **R52 :** positionnement automatique des optiques sur le corps céleste choisi.
- **R53 :** marquage des visées, appelé par R52 quand l'équipage place Optics Mode sur MAN.
- **R54 :** affichage des données de visée, avec la différence entre angle réel et angle mesuré.
- **R55 :** couple d'impulsions des gyroscopes.

## Redémarrage

P52 est protégé contre les redémarrages. Après un redémarrage matériel ou logiciel, le programme revient en général à l'affichage clignotant qui précédait. Si le redémarrage survient pendant le couple d'impulsions, la plateforme reste dans une orientation inconnue et le drapeau REFSMMAT reste baissé : il faut alors exécuter P51 pour redéterminer l'orientation.

## Verbes étendus liés

Ces verbes ne sont pas appelés par P52, mais servent à commander séparément l'alignement de la plateforme et des optiques.

- **V41 N20 :** alignement grossier des cardans sur des angles choisis par l'équipage. Utile pour amener les cardans à zéro quand l'ISS est en mode d'alignement grossier avec blocage de cardans. Les angles voulus s'affichent par V16 N22 E, les angles actuels par V16 N20 E. Le voyant NO ATT reste allumé après l'opération. Ne jamais l'utiliser pendant un processus qui exige une orientation inertielle constante, car la référence inertielle n'est pas maintenue.
- **V41 N91 :** alignement grossier des optiques. L'OSS doit être en marche et en mode CMC ; l'équipage charge les angles d'arbre et de trunnion voulus et les optiques s'y rendent.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics ; la source ne donne pas de consigne de correction.

- 00407 : demande d'optique automatique avec un angle de trunnion supérieur à 50° (R52).
- 00212 : défaillance d'une PIPA, mais la PIPA n'est pas utilisée.
- 00213 : IMU non en fonctionnement alors qu'une demande de mise sous tension existe.
- 00214 : un programme utilise l'IMU alors qu'elle a été arrêtée.
- 00777 : une défaillance de PIPA a déclenché l'alerte ISS.
