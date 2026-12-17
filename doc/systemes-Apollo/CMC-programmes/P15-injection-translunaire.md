# P15, TLI Initiate/Cutoff

**Version :** P15 n'apparaît pas dans la liste des programmes de COLOSSUS 2A (manuel AC Electronics). Il figure dans le guide E-2448 (COLOSSUS 3) et sur la carte COLOSSUS de NASSP.

P15 permet à l'équipage de surveiller, et au besoin de piloter en secours, l'injection translunaire (TLI) exécutée par le moteur du troisième étage SIVB de Saturn. Normalement, il ne fait que surveiller le début et le déroulement de la TLI, du début de la séquence TB6 à l'arrêt du SIVB. Si l'unité d'instrumentation (IU) de Saturn tombe en panne, P15 fournit une capacité de secours pour déclencher la séquence TB6, l'allumage du SIVB et son arrêt. Il permet aussi d'afficher (N62) la vitesse inertielle, la vitesse d'altitude et l'altitude actuelles, pour que l'équipage serve de source de signaux de pilotage au pilote automatique de l'IU (mode manuel, ou « stick mode »).

## Conditions pour que le CMC commande l'IU

Les signaux du CMC ne parviennent à l'IU que si **les deux conditions suivantes** sont réunies :
1. le commutateur LV GUID est sur CMC ;
2. l'IU de Saturn s'est elle-même déclarée en panne.

En fonctionnement normal, LV GUID reste sur IU, et on ne le met sur CMC qu'après une indication positive de panne de l'IU. Dans ce cas, le CMC prend la responsabilité du guidage du lanceur, et l'équipage doit donner les signaux de pilotage au pilote automatique de Saturn avec le RHC pendant la poussée du SIVB.

## Préparation

| Étape | Action |
|---|---|
| 1 | **V48 E** : routine R03 de chargement des données du DAP. Charger le code de configuration du véhicule 3 (SIVB) dans R1 (position A) de N46, et les autres positions selon les procédures de mission |
| 2 | **V83 E** (R31) : afficher la distance, la vitesse de rapprochement et theta, et régler l'ORDEAL comme prévu par la mission, pour avoir une référence FDAI en cas de reprise manuelle (profil de tangage à vitesse orbitale). Régler la boule de la FDAI à 0° de tangage quand le vaisseau est dans l'attitude initiale de poussée |

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 15 E. V06 N33 clignotant : heure d'initiation de TB6 (GET) | V25 E, charger l'heure voulue, PRO |
| 2 | V06 N14 clignotant : vitesse à la coupure de la TLI (V C/O), ft/s | V21 E pour charger une autre valeur ; PRO |
| 3 | V06 N95 (non clignotant) : R1 temps depuis l'allumage (TFT, jusqu'à 59:59 ; − avant l'allumage nominal, + après) ; R2 vitesse à gagner (Vg) ; R3 vitesse actuelle (VI). Rafraîchi chaque seconde | Surveiller. À l'heure de TB6, les voyants UPLINK ACTY et SII SEP s'allument. Si SII SEP ne s'allume pas, mettre LV GUID sur CMC |
| 4 | À −105 s de l'allumage : l'écran du DSKY s'éteint (verbe, noun, registres) ; à −100 s, il revient : début de AVERAGEG | |
| 5 | Au choix de l'équipage : V16 N62 E : R1 vitesse inertielle (VI), R2 vitesse d'altitude (H-point), R3 altitude (n. mi.) | KEY REL rappelle N95. À l'heure d'allumage + 10 s, R1 de N95 devient le temps avant la coupure (TFC, − avant, + après) |
| 6 | À l'allumage : vérifier que le voyant LV GUID n'est pas allumé. S'il est allumé : LV GUID sur CMC, comparer N62 au tableau du bloc-notes, et se servir du RHC en regardant la boule de la FDAI pour envoyer les signaux de pilotage | |
| 7 | Coupure du moteur. Secours : arrêt du moteur selon les procédures de l'équipage avec le commutateur LV STAGE | |
| 8 | KEY REL quand prêt : V16 N95 clignotant, R1 = temps de coupure (statique, normalement +2 s), R2 Vg, R3 VI | Noter ; PRO (ou V34 E) pour quitter P15 |

Les calculs de coupure sont activés à l'allumage + 10 s ; le TFC se fige environ 2,5 s après la coupure. Les calculs AVERAGEG continuent.

## Alarmes

Aucune alarme de programme n'est associée à P15 dans le guide.

## Redémarrage

P15 est protégé contre les redémarrages.

## Version de NASSP (tutoriel Orbiter)

Le tutoriel décrit un P15 qui enchaîne automatiquement tout le déroulement, avec des différences par rapport au guide :

- **N33 sert de délai** avant la mise à feu (heures, minutes, secondes), et non d'heure absolue. Pas de valeur inférieure à 600 s : sinon, le voyant PROG s'allume (« erreur 603 » selon le tutoriel). Valider N33 déclenche immédiatement le décompte interne : il faut laisser assez de temps pour saisir la valeur suivante. Dans le tutoriel, 25 minutes de délai donnent 21 minutes restantes une fois le ΔV saisi.
- **N14** demande ensuite la valeur du ΔV à fournir (V21 E, valeur, PRO), non acceptée si elle dépasse les ergols disponibles. Le tutoriel donne par exemple +03580 (m/s, unités métriques ; le guide donne des ft/s).
- **N95** affiche alors le délai avant allumage, le ΔV restant et la vitesse orbitale finale attendue. V16 E pour le suivre en continu. Dans l'exemple du tutoriel, 3 580 donne une durée de combustion du SIVB d'environ 358 s.
- Déroulé du compte à rebours, à partir de TFI : orientation automatique du vaisseau vers l'attitude de poussée (voyant LV ENGINES allumé, fin à environ −8:59) ; poussée d'ullage à environ −1:24 (faible accélération visible sur l'indicateur ΔV/RANGE) ; l'écran du DSKY s'éteint à −1:45 et revient à −1:40 ; allumage du SIVB à 0:00. Le ΔV/RANGE (position ΔV, NORMAL) se fige à environ −1000.
- Le tutoriel prévoit de lancer la procédure TLI au moins une demi-heure avant l'allumage.

*Remarques :*
- Le guide indique, en note, que P15 a été modifié pour Colossus 3 afin d'afficher plus d'informations : l'équipage n'a plus besoin de P47 pendant la TLI.
- La carte COLOSSUS appelle P15 « gestion de la T.L.I. ».
- Les conflits sont listés : N33 en heure absolue (guide) contre délai (NASSP), unités ft/s contre m/s, erreur 603 non décrite dans le guide.
