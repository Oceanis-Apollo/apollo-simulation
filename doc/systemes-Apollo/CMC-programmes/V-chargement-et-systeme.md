# V44, V45, V47, V55, V66, V68, V69, V70 à V75, V78, V97, V99, Verbes étendus : état du système, chargement et pannes

Verbes étendus qui agissent sur le vecteur d'état, l'horloge, la mémoire ou le calculateur lui-même (redémarrage), et verbes que le CMC affiche pendant une poussée (V97, V99). Les règles communes à tous les verbes étendus (verrou, OPR ERR, redémarrage) sont dans la fiche **V-IMU-et-optiques**.

## Résumé

| Verbe | Rôle | Qui l'emploie | Fiche |
|---|---|---|---|
| **V44** | Positionner SURFFLAG : le LM est sur la surface lunaire | Équipage | ci-dessous |
| **V45** | Remettre SURFFLAG à zéro : le LM n'est pas sur la surface | Équipage | ci-dessous |
| **V47** | Copier le vecteur d'état du LM dans celui du CSM | Équipage | ci-dessous |
| **V55** | Incrémenter ou décrémenter l'horloge du CMC (GET) | Équipage | ci-dessous |
| **V66** | Copier le vecteur d'état du CSM dans celui du LM | Équipage | ci-dessous |
| **V68** | Test de course du CSM (AC Electronics seulement) | Sol | ci-dessous |
| **V69** | Provoquer un redémarrage du calculateur | Équipage | ci-dessous |
| **V70** | P27 : mise à jour de l'heure de décollage | Équipage ou sol | P27 |
| **V71** | P27 : mise à jour d'un bloc de mémoire | Équipage ou sol | P27 |
| **V72** | P27 : mise à jour dispersée | Équipage ou sol | P27 |
| **V73** | P27 : mise à jour de l'horloge | Équipage ou sol | P27 |
| **V74** | Vider la mémoire effaçable vers la liaison descendante | Sol | ci-dessous |
| **V75** | Signal de décollage de secours | Équipage (en P02) | P02, P11 |
| **V78** | Changer l'azimut de lancement | Équipage (en P02) | P02 |
| **V97** | « Procédure de panne moteur » (affiché par R40) | Affiché par le CMC | R40 |
| **V99** | « Autoriser l'allumage du moteur » (affiché par les programmes de poussée) | Affiché par le CMC | P40 |

## V44 et V45, drapeau de surface

- **V44 E** positionne **SURFFLAG** : le CMC sait que le LM est sur la surface lunaire. Le vecteur d'état du LM n'est alors plus intégré, et la position du LM est déterminée à partir du rayon du site d'atterrissage (RLS).
- **V45 E** remet SURFFLAG à zéro : le LM n'est pas sur la surface.
- En P00, quand SURFFLAG est positionné, l'extrapolation du vecteur d'état du LM pour le synchroniser avec celui du CSM n'a pas lieu.
- R31 traite autrement le vecteur d'état du LM si SURFFLAG est positionné (voir R31).

*Remarque :* les anciens documents (voir la fiche P20) présentent V44 et V45 comme choisissant la cible suivie (site d'atterrissage ou LM). Le guide ne dit que ce qui précède.

## V47 et V66, copie d'un vecteur d'état

Les deux verbes servent quand les deux véhicules sont attachés : le vecteur d'état de l'un devient celui de l'autre.

| Verbe | Effet | Interdit pendant |
|---|---|---|
| **V47 E** | Position, vitesse et temps du **LM** sont copiés dans le vecteur d'état du **CSM** | Un vol propulsé (AVERAGEG en marche) : danger de détruire le vecteur d'état du CSM |
| **V66 E** | Position, vitesse et temps du **CSM** sont copiés dans le vecteur d'état du **LM** | Un vol propulsé (AVERAGEG en marche) : c'est la valeur d'avant la poussée qui serait transférée, et le vecteur d'état du CSM pourrait être détruit |

- Si une intégration est en cours quand on tape le verbe, le transfert est retardé jusqu'à la fin de l'intégration.
- AC Electronics résume V66 ainsi : « les véhicules sont attachés ; déplacer le vecteur d'état de ce véhicule vers l'autre ».

## V55, régler l'horloge du CMC

**V55 E** permet d'incrémenter ou de décrémenter l'heure du CMC (GET). La procédure est la même pour le CMC et le LGC.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V55 E** | |
| 2 | **V21 N24** clignotant : R1 heures, R2 minutes, R3 secondes, tous vides | Charger l'incrément (ou décrément, avec le signe moins) en heures, minutes, secondes |
| 3 | Après chargement | L'horloge est changée. Pour la contrôler : V16 N65 |
| 3 bis | | Pour renoncer : **V34 E** ou **V33 E** |

- Si un autre verbe étendu est actif : OPR ERR.
- **V73** (P27) incrémente ou décrémente aussi l'horloge du CMC, par liaison montante ou au DSKY (voir plus bas).

*Remarques :*
- Le guide décrit les registres de N24 au format hh, mm, ss.ss avec signe. Mes sources ne précisent pas la plage maximale.
- Le lien entre V55 et la synchronisation CMC/LGC (R33) reste une hypothèse.

## V68, test de course du CSM

D'après AC Electronics seulement : « CSM stroke test on ». Le guide ne le cite pas (il le range avec les verbes inutilisés en COLOSSUS 3). Je n'ai pas de procédure.

## V69, redémarrage commandé

**V69 E** provoque un redémarrage matériel du calculateur. Tous les travaux et toutes les tâches en cours sont terminés, puis ceux qui sont protégés contre les redémarrages sont relancés. V69 peut être sélectionné à tout moment.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V69 E** | |
| 2 | Voyant **RESTART** allumé ; le DSKY doit rétablir le dernier affichage redémarrable du programme majeur en cours | Observer |
| 3 | | **RSET** pour éteindre le voyant RESTART |

- Seuls les travaux protégés sont relancés : les verbes étendus ne le sont pas en général (voir V-IMU-et-optiques), donc ils doivent être resélectionnés.
- Selon le guide, après la sélection de P06 le CMC s'arrête, sauf si un redémarrage (V69 E) est fait avant d'appuyer sur PRO pour la veille (voir P06).

## V70 à V73, mise à jour par P27

Quatre verbes qui appellent P27 : V70 (heure de décollage), V71 (bloc de mémoire contiguë, 1 à 18 mots), V72 (mots dispersés, 1 à 9 mots), V73 (incrément ou décrément de l'horloge). Séquences, adresses et exemples dans la fiche **P27**.

## V74, vidage de la mémoire effaçable

**V74 E** termine la liste de liaison descendante en cours et commence la descente de toute la mémoire effaçable. Deux vidages complets sont effectués (41,6 s au débit élevé), puis la liste de liaison descendante précédente est rétablie.

## V75 et V78, pré-lancement (P02)

- **V75 E** : signal de décollage de secours, qui lance P11 si le matériel n'a pas positionné le bit de décollage. À utiliser pendant P02. Voir **P02** et **P11**.
- **V78 E** : changer l'azimut de lancement. OPR ERR en dehors de P02. Séquence (V06 N29, V21 E, PRO) dans la fiche **P02**.

## V97 et V99, verbes d'affichage de poussée

Ces verbes ne se tapent pas : le CMC les affiche, clignotants, pour demander une réponse.

| Verbe | Sens | Source | Réponses |
|---|---|---|---|
| **V97 N40** | Procédure de panne moteur : poussée du SPS trop faible | R40 | PRO, ENTR ou V34 E : voir la fiche **R40** |
| **V99 N40** | Autorisation d'allumage du moteur, 5 s avant l'allumage | P40 | PRO autorise, ENTR finit aux RCS, V34 E annule : voir **P40** |

- Éviter les verbes étendus pendant la poussée : un V97 pourrait être masqué.
- En AC Electronics : V97 = « please perform engine-fail procedure (R40) », V99 = « please enable engine ignition ».

## Alarmes et refus

| Cas | Effet |
|---|---|
| Verbe étendu actif quand on tape V55 | OPR ERR |
| V78 en dehors de P02 | OPR ERR |
| V47 ou V66 pendant AVERAGEG | Risque de détruire le vecteur d'état du CSM |

## Programmes et routines liés

**P00** (extrapolation), **P02, P06, P11, P20, P27, P40**, **R31, R33, R40**, **N24, N40, N65**.

*Remarques :*
- **V67 :** le guide lui donne la matrice W (voir V-marques-et-suivi) ; AC Electronics le liste comme spare. AC Electronics liste aussi V76 et V77 (drapeau d'attitude préférée), que le guide dit inutilisés.
- **V44, V45 :** voir la remarque ci-dessus.
- **V68 :** une seule source, sans procédure.
- **V74 :** je n'ai pas de détail sur le débit et les listes de liaison descendante utilisables en vol dans NASSP.
