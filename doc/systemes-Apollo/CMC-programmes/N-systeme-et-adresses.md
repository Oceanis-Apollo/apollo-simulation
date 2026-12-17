# N01 à N10, N12, N15, N25 à N27, N46, N47, Nouns : système, adresses et configuration

Noms (nouns) qui servent à lire ou charger la mémoire, à lire les alarmes, à passer des codes d'option aux programmes, ou qui décrivent la configuration du calculateur et du pilote automatique. Un nom se tape avec un verbe : **VERB nn NOUN nn ENTR** (voir **V-reguliers**).

## Résumé

| Nom | Contenu | Format | Sources |
|---|---|---|---|
| **N01** | Adresse machine (fractionnaire) | 3 × XXXXX fraction | AC, carte |
| **N02** | Adresse machine (entier) | 3 × XXXXX. entier | AC, carte |
| **N03** | Adresse machine (degrés) | 3 × XXX.XX ° | AC, carte |
| **N04** | Non utilisé (spare) | | AC, carte |
| **N05** | Écart angulaire (R54) | XXX.XX ° | AC, R54 |
| **N06** | Code d'option (identifiant, code) | octal | AC, carte |
| **N07** | Opérateur de drapeau : ECADR, identifiant de bit, action | octal | AC, carte |
| **N08** | Données d'alarme : ADRES, BBANK, ERCOUNT | octal | AC |
| **N09** | Codes d'alarme : premier, deuxième, dernier | octal | guide, AC, carte |
| **N10** | Canal à spécifier | octal | AC, carte |
| **N12** | Code d'option (verbes étendus seulement) | octal | AC, guide |
| **N15** | Incrément d'adresse | octal | AC, carte |
| **N25** | Code de la liste de contrôle (avec V50) | XXXXX. | guide, AC |
| **N26** | PRIO/DELAY, ADRES, BBCON | octal | AC |
| **N27** | Interrupteur d'autotest | XXXXX. | AC, tutoriel |
| **N46** | Configuration du DAP | octal | guide, R03 |
| **N47** | Masses du CSM et du LM | XXXXX. lb | AC, R03 |

## N01, N02, N03, N15 : lire et charger la mémoire

Ces noms désignent une adresse de mémoire dans R3 (la valeur lue ou chargée apparaît selon le format du nom).

| Nom | Format de la donnée |
|---|---|
| N01 | Fractionnaire |
| N02 | Entier |
| N03 | En degrés (XXX.XX) |

- Lecture de la mémoire effaçable : **V01 N02 E**, ou **V11 N02 E** pour surveiller. V01 N02 clignote, on saisit l'adresse en octal dans R3. **N15 E** passe aux adresses suivantes (voir V-reguliers pour les plages E0 à E7).
- Lecture de la mémoire fixe : **V27 N02 E** (voir V-reguliers).
- Le tutoriel donne comme exemple **V15 N01 E** puis 1365 E dans R3 pour afficher les registres des autotests (voir N27).
- AC Electronics désigne N15 comme « increment address » ; la carte COLOSSUS décrit « adresses machine listées en cascade ». Je n'ai pas plus de détail.

## N04, N05, N06 : spare, angle, code d'option

- **N04** n'est pas utilisé en COLOSSUS (carte COLOSSUS, AC).
- **N05** affiche l'écart d'angle en recalage de l'IMU, en degrés. Dans R54 : V06 N05 clignotant, R1 = angle réel − angle mesuré. La carte écrit « degrés ×100 » (valeurs mises à l'échelle) ; le guide donne les degrés.
- **N06** : code d'option. AC Electronics l'affiche avec deux registres (identifiant d'option, code d'option). Exemples d'usage : P20 (V04 N06 clignotant, code d'option en R2, V22 E puis le code, puis PRO) ; voir la fiche P20.

## N07, drapeaux de la mémoire

N07 permet de positionner ou de remettre à zéro un bit de la mémoire effaçable. Trois registres :

| Registre | Contenu |
|---|---|
| R1 | Adresse de la mémoire effaçable (ECADR) |
| R2 | Identifiant du bit (le masque) |
| R3 | Action : 1 pour positionner, 0 pour remettre à zéro |

La séquence **V25 N07 E** puis les trois valeurs, chacune suivie de E, est celle de la carte COLOSSUS. Exemples (carte, utilisés après V36) :

| Drapeau | Commande | Adresse | Masque |
|---|---|---|---|
| DRIFT | `V25 N07 E 76 E 4000 E 1 E` | 76 | 4000 |
| REFSMMAT | `V25 N07 E 77 E 1000 E 1 E` | 77 | 1000 |

La carte dresse aussi un tableau « adresses des bits d'assignement » : 00076 DRIFT (codage 40000), 00077 REFSMMAT (codage 10000). Les codages 40000 et 10000 de la carte diffèrent des masques 4000 et 1000 de l'exemple de commande : ces deux valeurs viennent de la même carte et je ne les ai pas réconciliées. Il faut vérifier lesquelles NASSP accepte. La carte donne aussi les séquences V21/V22/V23 N07 pour charger chaque registre isolément.

## N08 et N09, alarmes

**N09 (guide, carte, AC).** Pour voir les codes d'alarme : **V05 N09 E**. Le voyant PROG est allumé ; après avoir traité la cause, RSET éteint le voyant et l'alarme.
- R1, R2, R3 : trois codes d'alarme, en octal.
- Si une seule alarme s'est produite, son code apparaît dans R1 et R3 ; si une deuxième s'est produite, dans R2 et R3 ; une troisième ne figure que dans R3. **R3 contient toujours la dernière alarme.**
- RSET efface R1 et R2, pas R3.

**N08 (AC).** Données d'alarme : ADRES, BBANK, ERCOUNT, en octal. Mes sources ne donnent pas de procédure d'emploi.

## N10, canal

Spécification d'un canal du CMC, en octal (carte COLOSSUS, AC). Mes sources ne donnent pas d'exemple d'emploi.

## N12, code d'option des verbes étendus

N12 est utilisé par les verbes étendus pour demander un code d'option : voir **V82** (R1 = 00002, R2 = code du véhicule, 00001 = CM) et **V57** (R1 = 00004, R2 = état du suivi, 00001 = partiel) dans les fiches V-affichages-et-routines et V-marques-et-suivi.

## N25, liste de contrôle

R1 : code de l'action demandée, affiché avec V50 clignotant. Table complète des codes dans **V-marques-et-suivi**.

## N26 et N27

- **N26** : « PRIO/DELAY, ADRES, BBCON », octal (AC Electronics). Je n'ai pas d'usage documenté dans mes sources.
- **N27** : interrupteur d'autotest. Le tutoriel donne la séquence suivante pour les autotests de base :

| Étape | Commande | Effet |
|---|---|---|
| 1 | **V21 N27 E** | V21 N27 clignote : attend une saisie dans R1 |
| 2 | **+10 E** | Lance les autotests de base. Ils continuent jusqu'à leur arrêt ; l'écran semble inactif |
| 3 | **V15 N01 E**, puis **1365 E** (adresse dans R3) | Affichage en boucle des comptes rendus : R1 = tests échoués (doit rester nul), R2 = tests commencés, R3 = tests de division terminés |
| 4 | **V21 N27 E**, **0 E** | Termine les autotests ; KEY REL pour éteindre le voyant |
| 5 | **V34 E**, **V36 E**, **V37 E 00 E** | Arrêter l'affichage, purger, revenir à P00 |

Cette séquence vient du seul tutoriel : à vérifier dans NASSP.

## N46, configuration du DAP

Deux registres octaux de cinq chiffres ABCDE : R1 = configuration du véhicule, groupes de translation +X, zone morte, vitesse de manœuvre ; R2 = groupes RCS. Les tableaux de chaque chiffre et l'exemple sont dans la fiche **R03** (V48 E). Un code 3 en position A de R1 sélectionne la configuration SIVB (pilote automatique de Saturn). PRO est obligatoire pour valider N46.

## N47, masses

R1 = masse du CSM, R2 = masse du LM, en livres (AC : « CSM weight, LM weight », XXXXX.). Chargées avec R03 (V48 E, deuxième affichage) ; PRO est obligatoire pour valider.

*Remarques :*
- **Source :** les formats et intitulés viennent du manuel AC Electronics (COLOSSUS 2A) ; je n'ai pas trouvé de liste de noms exploitable dans le texte extrait du guide ; les usages du guide sont cités quand ils existent.
- **N07 :** voir le point sur les masques ci-dessus.
- **N10, N26, N27 :** peu documentés.
