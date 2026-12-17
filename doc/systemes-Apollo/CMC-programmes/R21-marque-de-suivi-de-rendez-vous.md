# R21, Rendezvous Tracking Sighting Mark Routine

R21 enregistre les **marques optiques** faites au sextant (SXT) sur le LM pendant la navigation de rendez-vous (P20, options 0 et 4). Les marques sont ensuite traitées par **R22**. Il s'agit de la R21 du **CSM** ; la R21 du LM est une autre routine (désignation du radar de rendez-vous).

## Qui l'appelle

- Selon le guide (COLOSSUS 3), **R22** appelle R21 automatiquement. L'équipage peut prendre des marques SXT à tout moment pendant R22, sauf si **R23** (marque avec le COAS) a été choisie.
- Selon AC Electronics (COLOSSUS 2A), le verbe **V57** demande R21 (« Request Rendezvous Sighting Mark routine »).

## Prendre une marque

| Étape | Action |
|---|---|
| 1 | P20 doit être actif (par un programme de ciblage P31 à P36 ou P79 qui le démarre) et le suivi autorisé |
| 2 | **OPTICS MODE sur MAN**, centrer le LM dans le SXT avec la manette des optiques (OHC) |
| 3 | Appuyer sur le bouton **MARK**, à tout moment pendant un affichage clignotant d'un programme compatible (normalement V16 N45) |
| 4 | Si la marque est satisfaisante : attendre le délai prévu par le calendrier de suivi, recentrer le LM dans le SXT, refaire une marque si nécessaire |
| 5 | Si la marque est mauvaise : **MARK REJECT** dans les 15 s environ, ou **V86 E** (rejet), puis refaire la marque |

Quand une marque est acceptée, le CMC stocke les trois angles des ICDU, les deux angles des OCDU et l'heure de la marque dans un tampon, d'où les données sont incorporées automatiquement au vecteur d'état par R22.

## Contraintes

- Plus d'une marque environ toutes les 20 secondes risque de faire perdre des données. Après la dernière marque, laisser environ 15 secondes pour le traitement.
- Pour que les marques soient incorporées, l'indicateur de mise à jour (UPDATFLG) doit être positionné.
- Une marque qui provoque une mise à jour excessive fait apparaître l'**affichage prioritaire V06 N49** (voir R22).

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00406 | Navigation de rendez-vous inactive (AC Electronics l'attribue à R21 et R23) | Sélectionner P20 avant de demander la routine de marque |

## Redémarrage

Pas de règle propre à R21 dans le guide.

## Programmes et routines liés

**P20** (navigation), **P31 à P36, P79** (ciblage de rendez-vous), **R22** (traitement des marques), **R23** (marque avec le COAS), **R52, R61**, **V86**.

*Remarques :*
- **Différence entre versions :** dans le guide (COLOSSUS 3), V57 est un verbe de statut du suivi (FULTKFLG, affichage V04 N12). Dans AC Electronics (COLOSSUS 2A), V57 appelle R21. Je ne sais pas ce que fait V57 dans NASSP ; à tester avec V57 E.
- Je n'ai pas trouvé d'organigramme de R21 pour le CSM ; le guide la cite dans le texte de P20 et dans la description de V86.
