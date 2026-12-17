# V50 à V54, V56, V57, V59, V67, V80, V81, V86 à V88, V93, Verbes étendus : marques et suivi

Verbes étendus liés aux marques optiques, à la navigation de rendez-vous (P20), à la navigation cislunaire (P23) et à la matrice W du filtre de navigation. Les règles communes à tous les verbes étendus (verrou, OPR ERR, redémarrage) sont dans la fiche **V-IMU-et-optiques**.

## Résumé

| Verbe | Rôle | Qui l'emploie |
|---|---|---|
| **V50** | « Veuillez effectuer » : une action est demandée (avec N25) | Affiché par les programmes |
| **V51** | « Veuillez marquer » | Affiché par R53 |
| **V52** | Marque sur un site d'atterrissage décalé | Tapé par l'équipage en P22 |
| **V53** | « Veuillez effectuer une marque sur ligne de visée alternative » | Affiché par R56 et R23 |
| **V54** | Appeler R23, marque de rendez-vous avec le COAS | Tapé par l'équipage en P20 |
| **V56** | Terminer la poursuite de P20 | Tapé par l'équipage |
| **V57** | Statut du suivi (guide) ou appel de R21 (AC Electronics) | Tapé par l'équipage |
| **V59** | « Veuillez effectuer une marque d'étalonnage » | Affiché par R57 |
| **V67** | Afficher et réinitialiser la matrice W | Tapé par l'équipage |
| **V80, V81** | Choisir le vecteur d'état mis à jour (LM ou CSM) | Tapé par l'équipage en P20 |
| **V86** | Rejeter une marque de rendez-vous | Tapé par l'équipage |
| **V87, V88** | Autoriser ou interdire les distances VHF | Tapé par l'équipage |
| **V93** | Appliquer la réinitialisation de la matrice W | Tapé par l'équipage |

## Verbes d'affichage des programmes : V50, V51, V53, V59

Ces verbes ne se tapent pas : ce sont les programmes qui les affichent, en clignotant, pour demander une action. On répond par PRO (ou ENTR, MARK, selon le cas).

**V50 N25, liste de vérification.** R1 contient un code qui indique l'action demandée :

| Code | Action | Source |
|---|---|---|
| 00013 | Effectuer l'alignement grossier | Guide, AC |
| 00014 | Saisir l'option d'alignement fin (contrôle d'alignement fin) | Guide, AC |
| 00015 | Effectuer l'acquisition d'un corps céleste | Guide, AC |
| 00016 | Terminer la séquence de marquage (PRO accepte la marque) | Guide, AC |
| 00017 | Effectuer le rendez-vous MINKEY : PRO lance la séquence automatique des programmes de rendez-vous, ENTR l'inhibe et passe en séquence manuelle | Guide (la carte COLOSSUS le décrit comme « terminer la routine MINKEY ») |
| 00020 | Effectuer l'alignement par torquage d'impulsions MINKEY pour changement de plan | Guide, carte COLOSSUS |
| 00041 | Configurer l'interrupteur CM/SM SEP (position 1 ou 2 selon la carte) | Guide, AC |
| 00062 | Mettre le CMC en veille (P06) | Guide, AC |
| 00202 | Effectuer une manœuvre automatique du GNCS | Guide, AC |
| 00203 | Mettre CMC MODE sur AUTO | Guide, carte COLOSSUS |
| 00204 | Effectuer le réglage des cardans du SPS | Guide, AC |
| 00409 | Régler l'interrupteur MODE (carte COLOSSUS ; position non précisée dans mes sources) | Carte COLOSSUS seule |

Le guide cite aussi 00201 et 00205 pour le radar du LM : ils ne concernent pas le CSM.

- **V50 N18** : manœuvre automatique (R60). **V50 N25** : liste de vérification (ci-dessus).
- **V51** : « please mark » ; on marque avec le bouton MARK, ou MARK REJECT pour rejeter. Voir R53.
- **V53 N45** : marque avec le COAS (ENTR joue le rôle de MARK). Voir R56, R23.
- **V59** : marque d'étalonnage des optiques dans P23. Voir R57.

## V52, site d'atterrissage décalé (P22)

À taper après la marque, en P22, pour désigner cette marque comme faite sur un site d'atterrissage décalé. L'indice de décalage prend alors la valeur du compteur de marques et s'affiche dans R2 de N71 (fiche P22). En dehors de P22, OPR ERR (guide).

## V54 et V86, marque de secours COAS en rendez-vous

- **V54 E** appelle **R23** : marques de P20 (options 0 et 4) avec le COAS. Si P20 n'a pas son suivi autorisé : alarme **00406**. Un autre verbe étendu en cours : OPR ERR. Voir la fiche R23 pour la séquence (N94, V53 N45).
- **V86 E** rejette une marque faite avec R23 ou R21 (dans les 15 s environ). Il s'utilise dans les options 0 et 4 de P20.

## V56, terminer la poursuite

V56 termine **P20** (programme universel de poursuite) et aussi MINKEY. Il ne termine pas les autres programmes qui tournent avec P20 : si P20 tournait avec un autre programme, un redémarrage logiciel se produit ; si P20 est seul, R00 est sélectionnée.

À ne pas confondre avec la routine R56 du CSM (marque COAS pour P53 et P54) : V56 n'appelle pas R56 dans le CMC.

## V57, selon la version

| Version | Rôle de V57 |
|---|---|
| Guide E-2448 (COLOSSUS 3) | Affiche et modifie l'état du suivi : V57 E, **V04 N12** clignotant (R1 = 00004, R2 = état de FULTKFLG, R3 vide). 00000 = suivi complet (SXT et VHF), 00001 = suivi partiel (SXT seul ou VHF seul). Pour changer : V22 E puis le code, puis PRO |
| AC Electronics (COLOSSUS 2A), carte COLOSSUS | « Request Rendezvous Sighting Mark routine (R21) » : demande de marque au sextant sur le LM |

Je ne sais pas laquelle des deux NASSP applique. À tester avec V57 E : si V04 N12 s'affiche, c'est le comportement du guide.

Le guide recommande de signaler un suivi à un seul capteur par V57 (R2 de N12 à 00001, FULTKFLG positionné) après TPI : alors la corrélation dans la dimension non mesurée est obligatoire.

## V80 et V81, vecteur d'état mis à jour en P20

| Verbe | Effet |
|---|---|
| **V80 E** | Le vecteur d'état du **LM** est mis à jour (options 0 et 4) |
| **V81 E** | Le vecteur d'état du **CSM** est mis à jour |

La sélection de P20 choisit le LM par défaut : V80 n'est utile qu'après un V81.

## V87 et V88, distances VHF

| Verbe | Effet |
|---|---|
| **V87 E** | Positionne l'indicateur VHFRFLAG : R22 accepte les distances VHF |
| **V88 E** | Remet VHFRFLAG à zéro : R22 n'accepte plus les distances VHF |

VHFRFLAG est positionné automatiquement par MINKEY. Sinon, chaque V37 E xx E le remet à zéro : il faut donc taper V87 E de nouveau. Le compteur d'entrée VHF du CMC est modulo 327,68 n. mi. : au-delà de 327,67 n. mi. estimés, le CMC ne traite plus la distance VHF, et une mise à jour excessive est probable si la distance réelle dépasse un peu cette valeur : V32 E pour la rejeter, puis V88 E ou rejeter jusqu'à ce que les critères soient satisfaits.

## V67 et V93, matrice W

La **matrice W** est la matrice de pondération du filtre de navigation : au fil des mesures, le filtre donne trop de poids à l'estimation courante, et on doit la **réinitialiser** à des valeurs prédéfinies.

**V93 E** applique la réinitialisation aux valeurs prédéfinies d'erreurs RMS en position et en vitesse. Le guide demande de la faire si plus d'une heure s'est écoulée depuis la dernière initialisation ou si le vecteur d'état n'a pas été mis à jour par P27.

**V67 E** affiche l'erreur RSS de la matrice W et permet de la réinitialiser.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V67 E** | |
| 2 | **V06 N99** clignotant : R1 = erreur RSS en position (ft), R2 = erreur RSS en vitesse (ft/s), R3 = code d'option | Contrôler. Codes : 00000 aucune initialisation ; 00001 rendez-vous ; 00002 orbite ; 00003 cislunaire |
| 3 | Pour changer les valeurs : **V25 E**, charger R1, R2, R3 (R3 doit avoir le bon code d'option) | |
| 4 | **PRO** : fin de V67 | Puis **V93 E** : la réinitialisation n'a lieu qu'à ce moment (option 1, rendez-vous) |

- Ne jamais réinitialiser à plus de **328 ft/s** et **51 647 ft**.
- **Règle empirique du guide** (en cas de manque de calendrier de suivi) : réinitialiser toutes les 40 minutes en gardant 10 à 15 minutes de suivi avant une solution de tir finale ; prendre plusieurs marques juste avant, juste après et à mi-chemin entre deux réinitialisations ; réinitialiser avant de marquer après une manœuvre si plus de 60 minutes ont passé depuis la dernière.
- **Valeurs usuelles** en rendez-vous : 2000 ft et 2 ft/s ; après l'insertion en orbite lunaire, 10 000 ft et 10 ft/s (si de grandes incertitudes sont attendues).
- Après un V96 dans P20, la synchronisation entre les vecteurs d'état CSM et LM peut être perdue : la matrice W peut devenir invalide et doit être réinitialisée avant de reprendre la navigation.
- AC Electronics liste une alarme **00421** (débordement de la matrice W, déclenchée par l'intégration) ; le guide ne la décrit pas ici.

## Alarmes

| Code | Signification | Verbe |
|---|---|---|
| 00406 | R23 appelée alors que la navigation de rendez-vous n'est pas active (AC Electronics l'attribue aussi à R21) | V54, V57 (AC) |
| OPR ERR | Verrou actif, ou programme non adapté | V52, V54, V56 (sans P20), V67 |

## Programmes et routines liés

**P20** (suivi de rendez-vous), **P22, P23**, **R21, R22, R23**, **R53, R56, R57, R52**, **P31 à P36, P79**, **V37, V96**, **N12, N45, N99**.

*Remarques :*
- **V67 et V76 :** le guide et la carte COLOSSUS donnent V67 pour la matrice W ; l'Exploite DSKY donne V76 E (en le citant pour afficher l'erreur de W-MATRIX), et le guide dit V76 inutilisé. Je pense à une erreur de l'Exploite DSKY, mais il faut le tester. AC Electronics liste V67 comme spare.
- **V44 et V45** : les anciens documents citent ces verbes (V44 E suivre le site d'atterrissage, V45 E suivre le LM), alors que le guide les décrit comme le drapeau SURFFLAG (LM sur la surface lunaire). Voir la fiche du dernier groupe.
- Les tableaux détaillés (Table 4.2.1-III) qui récapitulent les verbes de P20 sont illisibles dans mon extraction : certains détails ont donc été pris dans le texte du guide.
