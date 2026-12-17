# P51, IMU Orientation Determination

P51 détermine l'orientation actuelle de la plateforme de l'IMU en vol libre, par rapport au BRCS et à la REFSMMAT associée. Il le fait en visant deux étoiles, ou deux corps célestes connus, avec le télescope de navigation (SCT) ou le sextant (SXT). Quand le sextant sert aux visées, seule sa ligne de visée vers l'étoile (SLOS) est utilisée.

Après chaque visée, le CMC calcule le vecteur mesuré vers le corps céleste dans les axes de la plateforme. Quand les deux corps ont été visés, il calcule l'angle entre les deux vecteurs mesurés, puis le compare à l'angle entre les vecteurs correspondants dans le BRCS, tirés de ses données stockées. L'écart est affiché pour que l'équipage accepte ou rejette la détermination. Si elle est acceptée, le CMC calcule l'orientation inertielle de la plateforme et la stocke comme REFSMMAT.

P51 sert quand on doit calculer une nouvelle REFSMMAT : après une mise sous tension de l'IMU, ou quand l'orientation est perdue. Il n'y a pas de moment idéal : il suffit de le faire avant le moment où un programme exige la REFSMMAT, avec le temps de réchauffement de l'IMU si nécessaire. Pour réaligner la plateforme sur une orientation voulue, on passe ensuite par P52.

## Avant de l'appeler

- L'IMU est allumée depuis au moins 15 minutes ; sinon, alarme 00210 à l'appel, et il faut attendre ce délai de réchauffement avant de relancer P51.
- Les optiques sont utilisables. Si le bouton MARK ou les optiques sont en panne, on passe par P53.
- On choisit deux corps célestes éloignés de plus de 30°, pour un résultat plus précis.
- Les codes des corps célestes ne dépassent pas 50 en octal.
- Ne pas caler l'IMU (cage) en vol : cela peut abîmer les gyroscopes (IRIG).

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 51 E, puis contrôler le DSKY | Si l'ISS n'est pas en marche, le voyant PROG s'allume (alarme 00210). Le programme s'arrête. |
| Acquisition | V50 N25 clignotant, R1 = 00015 (« effectuez l'acquisition des corps célestes ») | Manœuvrer le vaisseau pour voir deux corps dans le champ du SCT, ou orienter le cardan intérieur dans la direction préférée (axe X de la plateforme dans la direction de la poussée) | Surveiller le FDAI pour ne pas approcher le blocage des cardans. |
| Alignement grossier à zéro (facultatif) | | PRO pour aller directement à R53, ou ENTR pour aligner grossièrement l'IMU à (0, 0, 0) | Après ENTR, V41 N22 s'affiche avec trois zéros. Le voyant NO ATT s'allume pendant l'opération. Quand il s'éteint, V50 N25 revient avec le même choix, mais l'angle de cardan moyen vaut zéro. |
| Visée | V51 clignotant (« marquez ») | Choisir le mode optique manuel et viser avec le contrôleur RHC. MARK pour enregistrer la visée ; MARK REJECT pour la rejeter (V51 reste alors affiché pour une nouvelle marque). Le guide cite aussi PRO comme réponse possible | Le mode manuel est utilisé parce que le positionnement automatique n'existe qu'en P20, P22, P23, P24 et P52. |
| Après MARK | V50 N25 clignotant, R1 = 00016 (« terminez la séquence de marques ») | PRO | R53 a enregistré cinq angles (trois angles de l'IMU, deux angles optiques) et l'heure exacte de la marque. |
| Identification du corps | V01 N71 clignotant, avec le code du corps en R1 | PRO si le code est correct ; sinon V21 E, charger le bon code, puis PRO | Un code de 01 à 45 (octal) désigne une étoile, dont les données viennent de l'éphéméride du CMC. 46 : Soleil, 47 : Terre, 50 : Lune ; le CMC calcule leur vecteur. 00 : planète. |
| Planète (code 00) | V06 N88 clignotant : composantes X, Y, Z du vecteur unitaire de la planète | PRO pour accepter, ou V25 E puis les composantes correctes | Le vecteur est exprimé dans le BRCS. |
| Second corps | Retour à V50 N25 (00015), puis visée, identification | Répéter | |
| Contrôle des visées | V06 N05 clignotant : différence entre l'angle réel et l'angle mesuré, en R1 | PRO si l'écart est acceptable ; V32 E sinon | Après PRO, le CMC calcule l'orientation et la stocke comme REFSMMAT. Après V32 E, on revient au V50 N25 (00015) du début, et on recommence. |

*Remarques :*
- Le guide indique qu'une seule marque par corps suffit.
- Le sextant a un champ de 1,8°, contre 60° pour le télescope. La procédure normale consiste à repérer le corps avec le SCT, puis à utiliser la ligne de visée du SXT pour marquer, avec une précision de l'ordre de 10 secondes d'arc.
- Selon une note du guide, un PRO tapé en réponse au V51 clignotant laisse l'affichage en place. Le rôle exact de cette réponse est à confirmer.
- Le guide ne chiffre pas l'écart acceptable en V06 N05 ; l'équipage en juge. Pour Apollo 12, les écarts typiques observés avec P52 étaient de 0,00 à 0,03°.

## Blocage des cardans

Le guide donne le seuil de blocage à plus de 85° d'angle de cardan moyen, avec le voyant GIMBAL LOCK allumé dès 70°. Au-delà de 85°, le CMC commande automatiquement un alignement grossier, pour éviter l'oscillation des cardans. Pendant la manœuvre d'acquisition, il faut donc surveiller le FDAI. Cette distinction lève l'écart noté dans la fiche P52 entre 70° et 85° : le voyant d'avertissement s'allume à 70°, et le blocage proprement dit survient à 85°.

## Alarmes

Quand le voyant PROG s'allume, V05 N09 E affiche les codes : R1 la première alarme après le dernier RSET, R2 la deuxième, R3 la dernière. RSET éteint le voyant si la cause est corrigée, puis KEY REL permet au programme de reprendre là où il s'était arrêté.

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJECT pressé alors qu'aucune marque n'a été prise | RSET et continuer. |
| 00114 | MARK pressé alors que le CMC ne clignotait pas V51 | RSET et continuer. |
| 00121 | Marque faite pendant un transitoire de commutation des CDU, ou vitesse de rotation du vaisseau trop élevée | RSET et refaire la marque. |
| 00210 | IMU non en fonctionnement à l'appel de P51 | La mettre sous tension, attendre 15 minutes, puis V37 E 51 E. |
| 00211, 00217 | À la fin de l'alignement grossier, les cardans ne sont pas à moins de 2° des valeurs voulues | Voir la fiche P52, qui détaille ces deux alarmes. |
| 31211 | Interruption illégale d'un verbe étendu | Le guide ne donne pas de consigne. |

## Redémarrage

P51 est protégé contre les redémarrages.

## Routines liées

- **R53 :** routine de marquage de visée. Appelée automatiquement, elle demande et traite les marques sur les corps choisis, enregistre les cinq angles et l'heure, et détermine le vecteur de visée vers le Soleil, la Terre ou la Lune. Elle permet aussi de charger le vecteur d'une planète (V06 N88).
- **R54 :** routine d'affichage des données de visée. Elle calcule l'écart entre l'angle réel (données stockées) et l'angle mesuré (angles de visée), et l'affiche par V06 N05.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics ; la source ne donne pas de consigne de correction.

- 00212 : défaillance d'une PIPA, mais la PIPA n'est pas utilisée.
- 00213 : IMU non en fonctionnement alors qu'une demande de mise sous tension existe.
- 00214 : un programme utilise l'IMU alors qu'elle a été arrêtée.
- 00777 : une défaillance de PIPA a déclenché l'alerte ISS.
