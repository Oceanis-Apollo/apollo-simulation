# P31, Height Adjustment Maneuver (HAM)

P31 cible une manœuvre d'ajustement de hauteur (HAM) du CSM actif. Dans certains rendez-vous en vol concentrique (CFP), le CSM doit changer d'altitude avant la séquence coelliptique (CSI puis CDH), pour que la différence d'altitude voulue entre CDH et TPI existe après CSI-CDH. La HAM est effectuée 180° avant la dernière manœuvre CSI. Exemple : après un abandon du LM pendant la descente propulsée, quand le LM devient inactif.

P31 fait partie de la séquence de rendez-vous du CSM : P31 (HAM), P32 (CSI), P36 (changement de plan), P33 (CDH), P34 (TPI), P35 (TPM). Tout allumage P40 ou P41 doit être précédé de l'un de ces programmes de ciblage, qui calcule les paramètres de poussée. Le ciblage est d'autant meilleur que la navigation ou la mise à jour du vecteur d'état est récente.

**Attention : deux P31 selon la version.** Le manuel AC Electronics (COLOSSUS 2A) et les anciens documents (Exploite DSKY, carte COLOSSUS) décrivent P31 comme « guidage avec les points de visée de Lambert » : on y accepte des paramètres de ciblage (TIG, vecteur cible, durée de transfert) venant d'une source extérieure et le CMC calcule la vitesse requise. La HAM décrite ci-dessous est celle du guide E-2448 (COLOSSUS 3). Voir la dernière section.

## Conditions d'emploi

- Même entrées que P32, plus la différence d'altitude voulue après CSI-CDH (constante en mémoire effaçable, qui dépend du profil de rendez-vous, donc du type d'abandon du LM).
- P20 en mode rendez-vous (options 0 ou 4) : V37 E 31 E le lance et applique les procédures d'initialisation de P20 (manuelles ou MINKEY). Voir la fiche P20.
- Avec MINKEY, dans un rendez-vous à plusieurs CSI, P31 est appelé automatiquement après l'avant-dernière CSI.

## Séquence (version du guide)

Après V37 E 31 E et l'initialisation de P20 :

| Étape | Affichage | Action |
|---|---|---|
| 1 | V06 N11 clignotant : heure d'allumage CSI (TIG de CSI), heures, minutes, secondes | Si P31 est le premier programme appelé en MINKEY, charger l'heure de CSI (V25 E). Dans un rendez-vous à plusieurs CSI, l'heure de la dernière CSI est déjà affichée (NN = 1). PRO |
| 2 | V06 N55 clignotant : R1 NN (numéro du passage à l'apside après CSI où CDH aura lieu), R2 E (angle ligne de visée CSM-LM / horizontale locale après CDH), R3 CENTANG (angle central de transfert à TPI) | Valeurs normales : NN = 00001, E = 208,30°, CENTANG = 130,00°. Modifier par V25 E si besoin. PRO |
| 3 | V06 N37 clignotant : heure d'allumage TPI | Comparer avec le bloc-notes (PAD) ; corriger par V25 E ; PRO |
| 4 | V06 N33 clignotant : heure d'allumage de la HAM (calculée 180° avant la CSI finale) | Modifier par V25 E si voulu ; PRO |
| 5 | V16 N45 clignotant : R1 compteur de marques (VHF, optique), R2 temps avant allumage HAM (− avant, + après), R3 −00001 = pas le dernier passage | Prendre des marques comme en P20. V32 E : cycle préliminaire. PRO : calcul final |
| 6 | V06 N90 clignotant : R1 Y du CSM (n. mi.), R2 vitesse hors plan du CSM par rapport au plan du LM (ft/s), R3 vitesse hors plan du LM par rapport au plan du CSM | Noter les valeurs de N90 pour les transmettre au LM. PRO |
| 7 | V06 N81 clignotant : composantes du ΔV de la HAM (repère LV, ft/s) | Voir ci-dessous. PRO pour accepter. V25 E pour modifier les composantes |
| 8 | V16 N45 : marques, TFI, R3 = angle de cardan moyen (MGA) à l'allumage, si l'axe +X du CSM est aligné avec la poussée initiale (−00002 si l'IMU n'est pas alignée au dernier passage) | PRO pour sortir de P31 |

Ordre abrégé : le guide répète les étapes 5 à 7 deux fois, une pour le cycle préliminaire et une pour le final ; V32 E à l'étape 5 revient aux marques et au calcul préliminaire.

### Après P31

- **MINKEY :** P31 remplace les valeurs de réinitialisation de la matrice W par 2000 ft et 2 ft/s, puis continue la séquence MINKEY.
- **Manuel :** le rendez-vous continue comme dans la fiche P20.
- Ensuite, programme voulu parmi P32, P33, etc., puis la poussée par P40 ou P41.

### À propos du ΔV de la HAM

P31 force la composante hors plan (ΔVY, R2 de N81) à moins la vitesse hors plan du CSM (N90 d'origine). Un nœud se produit ainsi 90° après la HAM, où l'on pourrait faire un changement de plan pour avoir des orbites coplanaires. Normalement, on ne fait le changement de plan qu'entre la dernière CSI et CDH.

## Choix du point d'application (N55, option CENTANG)

CENTANG ne sert que comme code d'option :
- **CENTANG différent de zéro** (normal) : P31 calcule l'heure de CDH pour CSI + n × 180°, n étant R1 de N55.
- **CENTANG = 0** : P31 calcule l'heure de CDH pour CSI + n apsides. Ce choix permet une CDH horizontale avec un ΔV plus petit, si le véhicule actif est sur une orbite très elliptique et que les axes d'apsides des deux véhicules sont alignés.

## Alarmes (V05 N09 : 0060x)

| Code | Signification |
|---|---|
| 00600 | Pas de solution de géométrie TPI à la première itération |
| 00601 | Altitude du péricentre après CSI inférieure à 35 000 ft (orbite lunaire) ou 85 n. mi. (orbite terrestre) |
| 00602 | Altitude du péricentre après CDH inférieure à la même limite |
| 00603 | Moins de 10 minutes entre l'heure de CSI et celle de HAM |
| 00604 | Moins de 10 minutes entre CSI et CDH, ou heure de CDH calculée postérieure à l'heure TPI saisie |
| 00605 | Plus de 15 itérations sans solution |
| 00606 | Sur deux itérations consécutives, ΔV de CSI supérieur à 1000 ft/s |

Dans tous les cas, vérifier les paramètres d'entrée puis V32 E, qui revient à V06 N11 (étape 1). V32 E réinitialise les entrées à leurs valeurs préréglées : pour contrôler une valeur modifiée comme cause possible de l'alarme, afficher d'abord le noun voulu avant de recycler.

L'alarme 01301 (argument d'arcsinus ou d'arccosinus trop grand) peut apparaître à l'affichage V16 N45 si une composante ΔVY est mise à zéro ; RSET puis PRO.

## Redémarrage

Le texte extrait ne donne pas de règle de redémarrage propre à P31.

## Programmes et routines liés

- **P20** : navigation de rendez-vous et marques (R22, R23, R61).
- **P32, P33, P34, P35, P36** : suite de la séquence de rendez-vous.
- **P40, P41** : exécution de la poussée.
- **R30** (V82), **R31** (V83) : paramètres orbitaux et ΔV.

## P31 dans COLOSSUS 2A (AC Electronics et anciens documents)

Dans COLOSSUS 2A, P31 est le « Lambert Aim Point Guidance » : il accepte des paramètres de ciblage venant d'une source extérieure au CMC (heure d'allumage TIG, ECSTEER, vecteur cible, durée de transfert jusqu'à la cible) et en déduit la vitesse et les conditions initiales de la manœuvre. Les paramètres sont chargés depuis le sol lors d'une exécution préalable de P27. L'indicateur de ΔV externe est remis à zéro pour que le programme de poussée utilise le guidage de Lambert. L'ISS n'a pas besoin d'être en marche. Le manuel AC Electronics et les anciens documents donnent les mêmes affichages (N33, N81, N42, N45) :

| Étape | Affichage | Action |
|---|---|---|
| 1 | V06 N33 : heure TIG, mémorisée (modification par V25 E seulement) | Prérequis : TIG et ΔV définis par P27 (mise à jour). PRO |
| 2 | V06 N81 après un long calcul (COMP ACTY) : ΔV en X, Y, Z (ft/s ×10) | PRO |
| 3 | V06 N42 : apogée et périgée résultants (n. mi. ×10), ΔV total (ft/s ×10) | PRO |
| 4 | V16 N45 : compteur de marques, temps avant la manœuvre, angle moyen de cardans | PRO, puis V37 E nn E pour le programme suivant |

Le document indique ensuite que P32 (CSI), P33 (CDH), P34 (TPI) et P35 (TPM) sont réalisés par le vaisseau actif (poursuivant), et P72 à P75 par le vaisseau passif (poursuivi).

*Remarques :*
- **Deux P31 selon la version du logiciel.** Le guide E-2448 (COLOSSUS 3) décrit une HAM. Le manuel AC Electronics (COLOSSUS 2A) décrit un guidage de Lambert, comme les anciens documents (carte COLOSSUS, Exploite DSKY) : la description du simulateur reprend donc la numérotation de COLOSSUS 2A. Je ne sais pas laquelle des deux versions tourne chez toi : à confirmer en lançant le programme.
- **Table des affichages illisible par endroits.** Les étapes sont reconstruites d'après le texte ; le guide donne deux séquences d'affichage avec les mêmes noms.
- **Marques et W-matrice.** Les valeurs de réinitialisation de la matrice W pour P31 ne sont connues que pour la séquence MINKEY (2000 ft et 2 ft/s). Les autres détails de la réinitialisation sont dans la fiche P20.
- **Repère de N81.** Le guide indique LV pour N81 ; les anciens documents ne le précisent pas.
