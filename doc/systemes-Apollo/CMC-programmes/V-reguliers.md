# V01 à V37, Regular Verbs

Les verbes **V01 à V39** sont les verbes réguliers du CMC : afficher, surveiller, charger des données, relancer ou terminer une fonction, tester le DSKY, changer de programme. Au DSKY : **VERB nn ENTR**, parfois suivi de **NOUN nn ENTR** (par exemple V16 N20 E). Les verbes à partir de V40 sont les verbes étendus (voir les fiches V-).

Sources : liste d'AC Electronics (COLOSSUS 2A), carte COLOSSUS et Exploite DSKY. Le guide E-2448 ne contient pas de liste des verbes réguliers : il ne les mentionne qu'à propos de certains programmes (V35, V37, V36, V32, V33, V34, V24, V06, V16).

## Table des verbes

| Verbe | Action | Remarques |
|---|---|---|
| V00 | Non utilisé | |
| V01 | Afficher en octal la composante 1 dans R1 | Avec N01 ou N02, voir « Lire la mémoire » |
| V02 | Afficher en octal la composante 2 dans R1 | |
| V03 | Afficher en octal la composante 3 dans R1 | |
| V04 | Afficher en octal les composantes 1 et 2 dans R1 et R2 | Exemple : V04 N06 (code d'option de P52) |
| V05 | Afficher en octal les composantes 1, 2, 3 dans R1, R2, R3 | V05 N09 E : codes d'alarme |
| V06 | Afficher en décimal dans R1, ou R1 et R2, ou R1, R2 et R3 | Affichage non mis à jour ; ENTR le réactualise (carte COLOSSUS) |
| V07 | Afficher en décimal double précision dans R1 et R2 | Test seulement (AC Electronics) |
| V08 à V10 | Libres (spare) | |
| V11 | Surveiller en octal la composante 1 dans R1 | Affichage mis à jour en continu |
| V12 | Surveiller en octal la composante 2 dans R1 | |
| V13 | Surveiller en octal la composante 3 dans R1 | |
| V14 | Surveiller en octal les composantes 1 et 2 dans R1 et R2 | |
| V15 | Surveiller en octal les composantes 1, 2, 3 dans R1, R2, R3 | |
| V16 | Surveiller en décimal dans R1, ou R1 et R2, ou R1, R2 et R3 | Exemples : V16 N20 (angles IMU), V16 N65 (GET), V16 N45 (suivi de rendez-vous) |
| V17 | Surveiller en décimal double précision dans R1 et R2 | Test seulement (AC Electronics) |
| V18 à V20 | Libres | |
| V21 | Charger la composante 1 dans R1 | Le verbe et le nom clignotent ; saisir la valeur puis ENTR |
| V22 | Charger la composante 2 dans R2 | |
| V23 | Charger la composante 3 dans R3 | |
| V24 | Charger les composantes 1 et 2 dans R1 et R2 | |
| V25 | Charger les composantes 1, 2 et 3 dans R1, R2 et R3 | |
| V26 | Libre (AC Electronics) | La carte COLOSSUS dit « semble identique à V16 » |
| V27 | Afficher la mémoire fixe | Voir « Lire la mémoire » |
| V28, V29 | Libres | |
| V30 | Demander l'EXECUTIVE | Réservé aux spécialistes du logiciel, pas d'usage équipage |
| V31 | Demander la WAITLIST | Idem (la carte dit « affiche une BANK ou demande une Wait List ») |
| V32 | Recycler le programme | Reprend l'étape en cours (voir ci-dessous) |
| V33 | Continuer sans saisie au DSKY | Voir ci-dessous |
| V34 | Terminer la fonction en cours | |
| V35 | Test des voyants | Seulement depuis P00 |
| V36 | Démarrage à froid (FRESH START) | À éviter : réinitialise la mémoire |
| V37 | Changer de programme | V37 E nn E |
| V38, V39 | Libres | |

## Afficher, surveiller, charger

**Affichage ou surveillance.** Les verbes V01 à V07 (affichage) et V11 à V17 (surveillance) s'utilisent avec un nom N qui désigne la donnée : V06 N33 E, V16 N20 E. La surveillance se rafraîchit toutes les secondes ; l'affichage V06 reste figé tant qu'on ne tape pas ENTR. Le nombre de registres utilisés (R1, R1 et R2, ou R1 à R3) dépend du nom.

**Chargement (V21 à V25).** Après V2x E, le CMC efface le ou les registres, puis le verbe et le nom clignotent : taper la valeur et ENTR. V24 et V25 demandent plusieurs registres à la suite. Un chargement est aussi demandé par certains programmes avec un affichage clignotant.

| Type de donnée | Règle de saisie |
|---|---|
| Décimale | Un signe **+** ou **−**, puis cinq chiffres (on ne peut pas abréger) |
| Octale | Pas de signe, pas de chiffre 8 ou 9 ; les zéros de tête sont facultatifs |

- Un signe oublié ou un chiffre 8 ou 9 en octal allument OPR ERR. Une valeur refusée par le programme (par exemple un angle de plus de 360° dans P30, selon le tutoriel d'Exploite DSKY) efface le registre et le CMC redemande la donnée.
- **CLR** efface le registre en cours de saisie tant qu'on n'a pas tapé ENTR. **RSET** éteint le voyant OPR ERR.
- Le tutoriel d'Exploite DSKY donne un exemple : certains programmes (P30) exigent de charger les trois registres ; V21 seul est alors refusé.
- Le voyant **KEY REL** s'allume quand le CMC doit afficher quelque chose alors que l'équipage tient le DSKY ; la touche KEY REL rend le DSKY.

## Lire la mémoire (programmeurs)

| Commande | Effet |
|---|---|
| V01 ou V11 + N01 ou N02 E | Lire la mémoire vive : après le clignotement de V01 N02, saisir l'adresse en octal dans R3. N15 E passe aux adresses suivantes. Adresses de 00000 à 00377 pour la banque E0, jusqu'à 03400 à 03777 pour E7 |
| V27 N02 E | Lire la mémoire fixe : saisir l'adresse octale dans R3 (00000 à 01777 pour la banque 00, 02000 à 03777 pour la banque 01, etc.). Pour une autre adresse, taper ENTR à nouveau |

Exemple de la carte COLOSSUS : V11 N02 E 25 E affiche le registre 25 (TIME1) et se met à jour chaque seconde.

## V32, V33, V34

| Verbe | Effet |
|---|---|
| **V32 E** | Recycle le programme ou la routine : le CMC reprend le calcul ou l'affichage précédent. Utilisé quand un affichage le propose, par exemple pour recalculer les angles de P52 après une manœuvre, rejeter une mise à jour excessive en P20 (V06 N49), ou refaire un R63 plus tard |
| **V33 E** | « Continuer sans saisie au DSKY » (AC Electronics) : poursuit sans ajouter de données, comme un PRO. Exemple du guide : dans V41 N91, V33 E poursuit sans charger d'angles optiques |
| **V34 E** | Termine la fonction ou le programme courant. Selon le cas, il ramène à P00 (R60, R63) ou au V37 clignotant de R00 (P32, par exemple). Dans P06, V33 et V34 ne sont pas pris en compte |

Autres effets de V34 sur les fiches : termine R60 et ramène à P00 ; termine R52 et R53 ; fait quitter V55 sans changer l'horloge.

## V35, test des voyants

- Depuis P00 : tous les voyants du DSKY s'allument pendant environ 5 s, puis V35 se termine.
- Hors de P00, V35 allume seulement OPR ERR.
- La carte COLOSSUS ajoute que les registres passent à 88 et 88 888 et que VERB, NOUN et les voyants clignotent pendant environ 5 s. Quand le clignotement s'arrête et que P00 revient, le test est terminé ; ENTR le recommence.
- Un redémarrage pendant V35 peut mettre l'IMU en alignement grossier : le voyant NO ATT s'allume. La récupération est P51.

## V36, démarrage à froid

V36 réinitialise la mémoire du CMC. Le guide s'en sert dans le cas d'une perte d'alimentation sous le niveau de veille : la mémoire effaçable doit être réinitialisée par V36, puis le vecteur d'état et le GET remis à jour.

Le tutoriel d'Exploite DSKY décrit V36 comme le redémarrage du CMC et de l'initialisation du FDAI n°1. Il liste ensuite la remise en état : mise à jour du vecteur d'état (P27), alignement du GDC, V40 N20 et V41 N20, chargement de la REFSMMAT dans N07, puis P51.

La carte COLOSSUS propose une récupération en cas de V36 tapé par erreur :

```
V25 N07 E 76 E 4000 E 1 E    positionne le drapeau DRIFT
V25 N07 E 77 E 1000 E 1 E    positionne le drapeau REFSMMAT
```

puis V48 pour rétablir les options du DAP et V46 pour l'activer.

## V37, changer de programme

| Commande | Effet |
|---|---|
| V37 E nn E | Sélectionne le programme nn (deux chiffres) |
| V37 E 00 E | P00, le programme d'attente |

**V37 refusé (alarme 01520).** Le guide cite ces cas : IMU en cours de mise sous tension (période de 90 s), en cours de calage ou de mise à zéro ; programme autre que P00 demandé après le démarrage du DAP d'entrée en P62, pendant l'intégration de P76 et P77, en P06, pendant l'intégration du vecteur d'état en P00 et dans P20 options 1, 2 et 5. Correction : attendre que COMP ACTY ne soit plus allumé en continu (ou que l'IMU ait fini), puis ressaisir. En P06 ou en P62 et P67, choisir P00 avant le programme voulu.

P02 ne s'obtient pas par V37 : il est lancé automatiquement quand l'IMU a été calée grossièrement dans P01.

## Alarmes et voyants

| Situation | Effet |
|---|---|
| OPR ERR | Séquence de touches incorrecte ; RSET |
| 01520 | V37 non autorisé (voir ci-dessus) |

## Programmes et routines liés

**P00, P06, P27** (verbes de mise à jour), **R03, R60, R63**, **V40 à V99** (verbes étendus), **V05 N09** (alarmes).

*Remarques :*
- **Version :** les listes de verbes réguliers d'AC Electronics (COLOSSUS 2A) et de la carte COLOSSUS concordent pour V01 à V37 sauf sur V26 et V31 : AC Electronics donne V26 libre, la carte COLOSSUS lui donne un sens ; V30 et V31 sont décrits plus vaguement par la carte.
- **Numéros incertains du CMC.md :** V24 est bien « charger R1 et R2 » (AC Electronics et exemples du guide). V46 est un verbe étendu (voir la fiche V-DAP), et V84 est libre (AC Electronics) ou inutilisé (guide).
- Les procédures de récupération après V36 viennent de la carte COLOSSUS et de l'Exploite DSKY ; je ne les ai pas testées dans NASSP.
- Le texte de la carte COLOSSUS dit que V32 « reprend au début » ; le guide parle de recycler selon le programme. Je n'ai pas de description plus détaillée.
