# R53, Sighting Mark Routine

R53 enregistre les **marques** de visée faites avec le sextant (SXT) ou le télescope (SCT) sur une étoile, une planète, le soleil, la Terre, la Lune ou un repère au sol. À chaque marque elle stocke cinq angles (trois angles de cardan de l'IMU et les deux angles optiques, arbre et tourillon) et l'heure de la marque. Elle n'a pas de commande DSKY propre.

## Qui l'appelle

- **P51** (appel direct, après la demande de visée) ;
- **P52** et **P23** : par l'intermédiaire de R52, quand l'équipage met **OPTICS MODE sur MAN** ;
- **P22** (repères au sol) ; **P24** (marques non limitées en nombre).

Nombre de marques par appel : une pour un corps céleste (P23, P51, P52), jusqu'à cinq pour un repère au sol (P22).

## Séquence (étoile ou planète, depuis P51, P52, P23)

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V51** clignotant (sans nom), « veuillez marquer » | Centrer la cible dans le réticule du SXT (ou SCT), puis appuyer sur **MARK** |
| 2 | Marque prise : **V50 N25**, R1 = **00016** clignotant (terminer la séquence de marquage) | **PRO** accepte la marque. **MARK REJECT** la rejette et ramène à V51 pour recommencer |
| 3 | **V01 N71** clignotant : code du corps visé, dans R1 | Si le corps marqué n'est pas celui que le CMC a désigné : V21 E puis le code correct, puis PRO |
| 4 | Pour une planète (code 00000) : **V06 N88** clignotant : composantes X, Y, Z du vecteur position de la planète dans le repère de base | PRO pour accepter, ou V25 E puis les valeurs pour corriger |
| 5 | R53 calcule et enregistre le vecteur de ligne de visée de la cible dans les coordonnées de la plate-forme actuelle, et positionne l'indicateur TERMINATE | Remettre OPTICS MODE sur CMC pour que R52 positionne les optiques sur la deuxième cible |

Pour le soleil (code 46), la Terre (47) et la Lune (50), le CMC calcule lui-même le vecteur vers la cible. Pour une étoile (codes 01 à 45), il le lit dans les éphémérides stockées.

Si l'équipage remet OPTICS MODE sur CMC pendant R53, le programme reste dans R53 mais les optiques sont automatiquement pointées sur la cible.

## Autres commandes

| Commande | Effet |
|---|---|
| MARK REJECT | Efface la dernière marque et décrémente le compteur de marques |
| V52 E (P22) | Après une marque, la désigne comme marque sur un site d'atterrissage décalé ; l'indice de décalage prend la valeur du compteur de marques et s'affiche dans N71 R2 |
| V94 E (P23) | Termine R52/R53 avant acceptation d'une marque et revient à la sélection de la cible (marque perdue) |
| V34 E | Termine R52, R53 et le programme appelant |

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00110 | MARK REJECT enfoncé alors qu'aucune marque n'a été prise | RSET et continuer |
| 00112 | Marque non acceptée / touche tapée au mauvais moment (selon les sources) | KEY REL puis reprendre la procédure (ancien document) |
| 00113 | Pas de signal de marque (« no inbits ») | Continuer ; si récurrent, passer à d'autres commandes DSKY |
| 00114 | Marque faite alors qu'elle n'est pas demandée (guide : trop de marques) | RSET et continuer |
| 00121 | Marque faite pendant une commutation de CDU ou avec une vitesse de rotation trop grande | RSET et refaire la marque |
| 00122 | Marque non demandée (AC Electronics) | Selon l'ancien document, reprendre depuis le début si le voyant PROG s'allume |
| 01207, 01211 | Pas de zone VAC pour les marques ; interruption interdite d'un verbe étendu (listes AC Electronics) | Voir la liste des alarmes |

## Redémarrage

Le guide ne donne pas de règle propre à R53 ; voir celles des programmes appelants.

## Programmes et routines liés

**P51, P52, P22, P23, P24** (appelants), **R52** (pointage), **R54** (écart d'angle après deux marques), **R56** (version avec le COAS), **V51, V52**.

*Remarques :*
- Le guide indique que le SXT (champ 1,8°, précision 10 secondes d'arc) est plus précis que le SCT (champ 60°). La procédure normale est d'acquérir l'étoile au SCT, puis de marquer au SXT.
- Dans les tutoriels NASSP (Exploite DSKY), la touche MARK sert à passer sur l'oculaire et la validation de la marque se fait avec la touche A. Je n'ai pas pu vérifier ce détail dans le guide.
- Les alarmes 00112 et 00122 sont décrites différemment par les anciens documents et par AC Electronics ; à confirmer dans le simulateur.
- Les anciens documents donnent N87 pour les données de marque (arbre ×100, tourillon ×1000) ; je n'ai pas vérifié ce nom dans le guide pour R53.
