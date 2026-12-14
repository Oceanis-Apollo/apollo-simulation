# R52, Automatic Optics Positioning Routine

R52 pointe automatiquement le sextant (SXT) et le télescope (SCT) vers une cible (étoile, planète, repère au sol, LM) en pilotant les moteurs de l'arbre (shaft) et du tourillon (trunnion). Elle n'a pas de commande DSKY propre : elle est appelée par les programmes de navigation et d'alignement.

## Qui l'appelle

**P52** (cible choisie par P52), **P23** (navigation cislunaire), **P22** (repères au sol), **P20** (poursuite du LM en rendez-vous). Dans les procédures de P22, l'option R52 s'obtient en chargeant un code d'option (V22 E, R2 = 10000 ou 10001) pour viser un repère connu ou inconnu. Le guide décrit aussi R52 dans P24 (suivi assisté par la vitesse).

## Conditions

- **OPTICS ZERO** sur OFF, après une mise à zéro de 15 s sur ZERO si les optiques n'ont pas été zérotées depuis le dernier démarrage (voir 00116 et 00120).
- **OPTICS MODE** sur CMC pour que R52 positionne les optiques.

## Séquence (cas général, depuis P52 ou P23)

| Étape | Affichage | Action |
|---|---|---|
| 1 | V01 N70 clignotant (code de l'étoile ou du corps, dans R1) | PRO pour accepter, ou V21 E puis code pour corriger. Planète : code 00000, puis V06 N88 clignotant (composantes du vecteur de position, V25 E pour les modifier) |
| 2 | R52 calcule les angles d'arbre et de tourillon, d'après l'attitude du CSM (angles de cardan), la REFSMMAT et la position de la cible | |
| 3 | **V06 N92 non clignotant** : R1 = angle d'arbre, R2 = angle de tourillon | Information seulement. Les optiques sont pilotées vers ces angles |
| 4 | Cible dans le champ | Placer **OPTICS MODE sur MAN** : R52 appelle **R53** (marque). V51 clignote |

## Limites de tourillon

| Angle de tourillon requis | Effet |
|---|---|
| Moins de 49,775° | R52 positionne les optiques normalement |
| Entre 49,775° et 90° | Aucune alarme : le tourillon est amené à 49,775° dans la direction de la ligne de visée voulue ; l'équipage manœuvre le CSM pour acquérir la cible |
| Plus de 90° | Voyant PROG, V05 N09 clignotant avec l'alarme **00404** (cible hors de l'hémisphère de visibilité). Réponses : V34 E (termine R52), ou manœuvrer le CSM jusqu'à ce que la cible soit visible puis PRO pour relancer le positionnement |

## Alarmes

Les codes 00115, 00116, 00117 et 00120 concernent le pilotage des optiques en général (V41 N91 et surveillance T4RUPT), pas R52 seule.

| Code | Signification | Que faire |
|---|---|---|
| 00404 | Tourillon requis supérieur à 90° | Voir ci-dessus |
| 00407 | Demande de positionnement avec un tourillon supérieur à 50° (liste AC Electronics, COLOSSUS 2A) | Le manuel AC Electronics ne donne pas d'action ; voir la limite de tourillon ci-dessus |
| 00115 | Commande des optiques alors que OPTICS MODE n'est pas sur CMC | OPTICS MODE sur CMC, OPTICS ZERO sur ZERO, RSET |
| 00116 | Interrupteur OPTICS ZERO passé de ZERO à OFF avant 15 s | Remettre sur ZERO, RSET, attendre 15 s |
| 00117 | Optiques non disponibles (réservées par le CMC) pour la commande | RSET, ne pas lancer V41 N91 |
| 00120 | Optiques non zérotées au moment de la demande | OPTICS ZERO sur OFF puis sur ZERO, RSET, attendre 15 s |

## Poursuite en rendez-vous (P20)

Pendant P20, R52 tient les optiques pointées vers le LM tant que OPTICS MODE est sur CMC et que TRACKFLG n'est pas remis à zéro. À chaque passage, R52 extrapole les vecteurs d'état du CSM et du LM à l'instant présent plus 2,4 s, lit l'attitude sur les ICDU, calcule le vecteur CSM vers LM, puis les angles d'arbre et de tourillon, et pilote les OCDU. R52 appelle **R61** à chaque passage (options 0 et 4 de P20). Si le tourillon requis dépasse 50°, R52 envoie les OCDU à la butée supérieure (environ 50°) : vérifier alors l'attitude de suivi du CSM.

Pendant P24, R52 recalcule la ligne de visée toutes les 1,3 s et en déduit la vitesse de variation, qui sert à piloter automatiquement l'arbre et le tourillon : le suivi approché est maintenu seul, l'équipage affine à la manette des optiques (OHC).

## Sortir de R52

- **V34 E** termine R52 (et le programme appelant).
- **V94 E** (P23) termine R52 et R53 avant l'acceptation de la marque et ramène à la sélection de la cible. Si V94 est tapé après une marque mais avant son acceptation, la marque est perdue. Selon le guide, V94 en P23 hors de R52 allume OPR ERR.

## Redémarrage

Voir la fiche P52 (P52 est protégé contre les redémarrages) ; le guide ne donne pas de règle propre à R52.

## Programmes et routines liés

**P52, P22, P23, P24, P20** (appelants), **R53** (marque), **R61** (attitude de suivi), **R60**, **V41 N91** (positionnement manuel des optiques), **V37**.

*Remarques :*
- Le guide donne deux seuils : 49,775° (tourillon forcé) dans P52, et « environ 50° » dans P20. Il s'agit probablement de la même limite.
- Selon le guide, R52 ne cherche que des étoiles pour le choix automatique de P52 ; l'équipage peut viser étoiles ou planètes.
- Les tutoriels NASSP (Exploite DSKY) disent de valider la marque avec la touche A, pas avec MARK : voir la fiche R53.
