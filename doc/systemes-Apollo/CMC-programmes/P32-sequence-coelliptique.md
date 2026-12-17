# P32, Coelliptic Sequence Initiation (CSI)

P32 cible la première manœuvre de la séquence coelliptique (CSI) du CSM actif. La séquence coelliptique (P32 puis P33) vise des orbites dont la différence d'altitude est à peu près constante. Elle précède la phase de transfert (P34 puis P35), qui crée la trajectoire d'interception et la manœuvre de freinage avant l'amarrage. Un changement de plan (P36) peut être fait à tout moment de la séquence.

P32 calcule une manœuvre horizontale, parallèle au plan du véhicule passif, à l'heure CSI choisie. Elle dépend de quatre facteurs : les vecteurs d'état des deux véhicules à l'heure CSI, l'heure de TPI choisie, le passage à l'apside de CDH (ou l'option 180°) et l'angle d'élévation E de la ligne de visée.

La composante ΔVY est fixée à l'opposé de la vitesse hors plan du CSM à l'heure CSI : un anti-nœud apparaît alors 90° après la CSI, où un changement de plan (P36) peut rendre les orbites coplanaires. Le TPI a normalement lieu au milieu de la nuit orbitale, pour de bonnes conditions d'éclairage en rendez-vous final.

L'angle E permet au pilote de viser le véhicule passif au TPI : la poussée est alors presque alignée avec la ligne de visée du sextant. En cas de panne du calculateur, l'équipage peut pousser en maintenant l'attitude de la ligne de visée au sextant.

## Conditions d'emploi

- **P20 en arrière-plan** (option 0 ou 4) : V37 E 32 E lance P20 en mode rendez-vous s'il ne tourne pas ; les marques optiques et VHF s'accumulent jusqu'au calcul final. Voir la fiche P20.
- **Calcul final** : de 9 à 12 minutes avant l'heure CSI. Prévoir au moins 3 minutes pour le calcul final, davantage si la configuration orbitale est mauvaise (par exemple LM sur une orbite hors nominal après un abandon). Dans ce cas, faire un calcul préliminaire dès que possible.
- **MINKEY** : P32 est appelé automatiquement par le contrôleur MINKEY ; les valeurs de réinitialisation de la matrice W passent automatiquement à 2000 ft et 2 ft/s. Les affichages N75 et N82 n'apparaissent pas en MINKEY (ils restent accessibles en tapant le noun voulu puis E sur l'affichage V16 N45, en fin de cycle).
- Les marques ne sont plus prises en compte après PRO sur V16 N45.

## Entrées

Elles s'affichent toutes au début de P32, en clignotant. Normalement, elles sont celles du bloc-notes (PAD) lu depuis le sol. À chaque affichage, PRO valide ; pour modifier une valeur, taper d'abord le verbe de chargement (V25 E pour N11 et N37).

| Entrée | Affichage | Contenu | Valeur normale / remarques |
|---|---|---|---|
| 1 | V06 N11 | Heure d'allumage de la CSI (GET) | À charger si P32 est le premier programme appelé. Si P32 vient de P31 en MINKEY à CSI multiples, l'heure de la CSI à venir est déjà affichée |
| 2 | V06 N55 R1 | N : numéro du passage à l'apside après CSI où CDH doit avoir lieu, ou multiple entier de l'angle de transfert de 180° | 00001. Peut changer en cas d'abandon ; pour N supérieur à 1, voir 4.2.1.2.6.1 du guide |
| 3 | V06 N55 R2 | E : angle d'élévation entre la ligne de visée CSM/LM et l'horizontale locale | 208,30° (référencé à la direction de vol). Le modifier peut supprimer certaines alarmes, mais E doit rester constant ensuite |
| 4 | V06 N55 R3 | Option 180° (CENTANG) | 130,00°. Toute valeur non nulle donne une CDH à N × 180° de la CSI. À zéro : CDH à N apsides |
| 5 | V06 N37 | Heure d'allumage du TPI (GET) | À charger. TIG(TPI) − TIG(CSI) doit être d'au moins 70 minutes en orbite lunaire avec l'option 180°. Minimum absolu : 25 minutes. Si N augmente, l'heure du TPI doit augmenter aussi |

## Affichages de sortie

| Sortie | Affichage | Contenu |
|---|---|---|
| 1 à 3 | V16 N45 | R1 : marques accumulées depuis la dernière réinitialisation de la matrice W (VHF, optiques) ; R2 : temps avant l'allumage disponible pour naviguer et préparer la poussée ; R3 : MGA à l'allumage, ou −00001 (calcul final pas encore demandé), ou −00002 (PRO reçu, orientation de l'IMU inconnue) |
| 4 à 6 | V06 N75 | R1 : altitude du véhicule passif moins celle du véhicule actif à CDH ; R2 : temps entre CSI et CDH ; R3 : temps entre CDH et TPI |
| 7 à 9 | V06 N90 | R1 : position hors plan du CSM à CSI (n. mi.) ; R2 : vitesse hors plan du CSM ; R3 : vitesse hors plan du LM (ft/s) |
| 10 | V06 N81 | ΔV de la CSI, repère LV (X, Y, Z, ft/s). Modifiable par V25 E |
| 11 | V06 N82 | ΔV de la CDH, repère LV. Calcul supposant que le CSM était actif à la CSI |

R2 et R3 de N75 affichent les minutes modulo 60 : un écart apparent de moins de 10 minutes peut cacher une ou deux heures. La somme des deux doit égaler l'intervalle entre CSI et TPI. L'heure d'allumage de la CDH s'obtient par V06 N13 E.

## Séquence

1. **V37 E 32 E**, puis procédures d'initialisation de P20 (voir sa fiche).
2. **Entrées** : valider N11, N55 et N37 (PRO), en corrigeant avant si nécessaire.
3. **V16 N45** : les marques sont acceptées. **V32 E** lance un cycle préliminaire avec le dernier vecteur d'état ; **PRO** termine les marques et lance le calcul final (environ 3 minutes).
4. **N75** (PRO), **N90** (noter les valeurs pour le LM ; PRO), **N81** (ΔV de CSI ; V25 E pour le modifier ; PRO), **N82** (ΔV de CDH ; PRO).
5. **V16 N45** à nouveau, avec le MGA en R3. Un deuxième PRO termine P32 par R00. V32 E est alors inutile : aucun paramètre ne changera.
6. Passer à P40 ou P41 pour exécuter la manœuvre. Remarque : une alarme 00611 en P33 ou P34 est possible si le signe de R1 de N75 est positif et E supérieur à 180°. Dans ce cas, avant le calcul final de P33, changer E avec V06 N55 E puis le verbe de chargement.

## Alarmes (V05 N09)

Le premier suspect est une mauvaise entrée : vérifier par le noun correspondant puis recycler (V32 E). PRO ne fait rien ; V32 E recycle P32 ; V34 E renvoie à R00. Le recyclage réinitialise les entrées à leurs valeurs préréglées : une valeur modifiée ne peut être contrôlée qu'avant.

| Code | Cause | Pistes du guide |
|---|---|---|
| 00600 | La ligne de visée d'élévation E ne coupe pas le cercle du rayon du véhicule passif au TPI (véhicule actif trop haut) | Faire faire la CSI par l'autre véhicule (P72), reculer le TPI d'une orbite et augmenter N de 1 ou 2, ou avancer le TPI par pas de 15 minutes |
| 00601 | Altitude du péricentre après CSI insuffisante | Avancer l'heure du TPI, modifier N, faire faire la CSI par l'autre véhicule, demander une manœuvre de phasage au sol |
| 00602 | Altitude du péricentre après CDH insuffisante | Idem |
| 00603 | Temps insuffisant entre CSI et CDH | Utiliser l'option 180° (entrée 4 non nulle) |
| 00604 | Temps insuffisant entre CDH et TPI | Recycler avec l'option 180° ; si l'alarme revient, reculer le TPI d'une période orbitale en gardant l'option |
| 00605 | Trop d'itérations sans convergence (peu probable) | Autre N (en général N + 1), ou décaler toute la séquence d'une orbite |
| 00606 | Deux itérations successives avec ΔV supérieur à 1000 ft/s | Intervalle CSI/TPI trop court : reculer le TPI |

Si R1 de N75 est petit (moins de 5 n. mi.), une alarme 00611 en P33 (trop d'itérations) est possible : choisir P33 pour un calcul préliminaire peu après la CSI, pour avoir le temps de chercher une solution en jouant sur l'heure de CDH.

## Redémarrage

P32 est protégé contre les redémarrages.

## Programmes et routines liés

- **P31** (avant), **P20** (navigation), **P33** (CDH), **P34**, **P35**, **P36** (changement de plan à 90° après CSI), **P72** (version LM de P32).
- **P40, P41** : exécution. **R30, R31** : paramètres orbitaux et ΔV.

*Remarques :*
- Le tableau des entrées du guide donne « V23 ENTR » comme manière de modifier R3 de N55 ; la fiche utilise la règle générale du guide (verbe de chargement approprié). À confirmer.
- Les anciens documents ne décrivent pas P32 en détail.
