# R56, Alternate LOS Sighting Mark Routine

R56 remplace **R53** quand le sextant ou le bouton MARK ne sont pas utilisables : l'équipage vise avec le **COAS** (Crew Optical Alignment Sight, viseur collimaté utilisé à travers une fenêtre de rendez-vous) en orientant le CSM lui-même sur la cible. Elle n'a pas de commande DSKY propre.

## Qui l'appelle

- **P53** (détermination de l'orientation de l'IMU avec un instrument de secours) ;
- **P54** (réalignement de l'IMU avec un instrument de secours), qui n'utilise pas R52.

Ne pas confondre avec la R56 du LM, qui est la « Terminate Tracking Routine ».

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V06 N94** clignotant : angles d'arbre (R1) et de tourillon (R2) équivalents du COAS (environ 0° et 57°) | **PRO** si les angles conviennent. Pour les modifier : V24 E, charger R1 et R2 puis PRO |
| 2 | **V53** clignotant : « effectuer la marque sur ligne de visée alternative » | Orienter le CSM pour centrer la cible dans le réticule du COAS, puis taper **ENTR** (c'est ENTR qui joue le rôle du bouton MARK) |
| 3 | Marque faite : le CMC stocke les trois angles de cardan, les angles de N94 et l'heure. **V50 N25**, R1 = **00016** clignotant | **PRO** accepte la marque. **ENTR** efface la marque et ramène à V53 |
| 4 | **V01 N71** clignotant : code du corps visé | PRO, ou V21 E puis le code correct, puis PRO |
| 5 | Planète (code 00000) : **V06 N88** clignotant | PRO, ou V25 E pour corriger les composantes |
| 6 | Suite identique à R53 : un vecteur de ligne de visée est enregistré | |

Suite et fin : voir **P53**/**P54** (V06 N05 de R54, V06 N93 de R55 pour P54, etc.).

## Procédure d'étalonnage du COAS (à faire avant P53)

Les angles de N94 se déterminent en vol avec P52 :

1. OPTICS ZERO sur OFF puis sur ZERO (au moins 15 s) ; V37 E 52 E.
2. P52 : V04 N06 clignotant ; V22 E, 3 E (option REFSMMAT), PRO.
3. V50 N25 00015 : ENTR (acquisition manuelle de l'étoile).
4. V01 N70 : charger le code de l'étoile choisie, OPTICS ZERO sur OFF, OPTICS MODE sur CMC, PRO.
5. V06 N92 : angles d'arbre et de tourillon pour pointer le SXT sur la cible. Centrer la cible dans le réticule du COAS puis marquer avec la touche **VERB** ; cela gèle l'affichage des angles optiques.
6. Noter l'arbre et le tourillon pour les programmes de secours (P53, P54). Pour recommencer : KEY REL. À la fin, OPTICS ZERO sur ZERO.

## Alarmes

Celles de P53 sont celles de P51, sauf 00110, 00114 et 00121 qui ne sont pas générées par P53. Celles de P54 sont celles de P52, sauf 00110, 00114, 00115, 00116, 00117, 00120, 00121 et 00404. Voir les fiches R53 et R52.

## Précision

Le COAS dégrade la précision d'alignement d'environ un ordre de grandeur par rapport au SXT, soit à peu près la précision du télescope SCT.

## Redémarrage

P54 est protégé contre les redémarrages ; voir sa fiche. Le guide ne donne pas de règle propre à R56.

## Programmes et routines liés

**P53, P54** (appelants), **R53** (équivalent avec le SXT), **R54, R55**, **R23** (marque de poursuite de rendez-vous avec le COAS, V54), **V24, V21, V25**, **P52** (étalonnage du COAS).

*Remarques :*
- Selon le guide, ENTR remplace le bouton MARK pendant la visée au COAS, ce qui permet de viser par une fenêtre sans toucher le panneau des optiques.
- Valeurs du tourillon : le texte de P53 dit environ 57°, le guide indique +57470 comme valeur nominale pour R23 (suivi sur l'axe X), l'Exploite DSKY 57,362.
