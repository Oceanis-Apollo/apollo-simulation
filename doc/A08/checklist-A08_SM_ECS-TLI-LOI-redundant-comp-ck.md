# ECS TLI LOI Redundant Comp Ck

## Ce que contient cette checklist

L'*ECS TLI LOI Redundant Comp Ck* contrôle les composants redondants de l'ECS (système de contrôle d'environnement) avant les poussées d'injection translunaire (TLI) et d'insertion en orbite lunaire (LOI), où on doit pouvoir compter sur les systèmes de secours : le second compresseur des combinaisons, les deux unités du régulateur principal d'oxygène avec la pression de cabine de secours, et la boucle de glycol secondaire avec son évaporateur.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Compresseur des combinaisons

On bascule sur l'autre compresseur et on contrôle son débit.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Suit Compressor Sw to other compr | 4 | X | Ligne manuelle : on passe le commutateur SUIT COMPRESSOR sur l'autre compresseur (1 ↔ 2), pour vérifier que le compresseur de secours fonctionne. Chaque compresseur a son commutateur et son disjoncteur (fiche ECS). |
|  | SUIT COMPR dP ind - 0.3-0.4 psid | – |  | La différence de pression de part et d'autre du compresseur doit être de 0,3 à 0,4 psi : le second compresseur tourne et l'air des combinaisons circule. La checklist de prélancement demande 0,7 à 0,9 psi ; la feuille ne l'explique pas. Attendre 10 s. |

### Régulateur principal d'oxygène

Test des unités B puis A du régulateur, avec la pression de cabine de secours.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | MAIN REG B vlv - close | – |  | Début du test du régulateur principal d'oxygène. Le Block II décrit un régulateur principal double, avec deux robinets d'entrée qui permettent d'isoler une unité. On ferme ici l'unité B : seule l'unité A reste en service pendant le test. |
|  | EMER CAB PRESS sel - 1 | – |  | Le sélecteur EMER CAB PRESS (pression de cabine de secours) est sur la position 1. |
|  | PUSH TO TEST pb - push | – |  | On appuie sur PUSH TO TEST. |
|  | O2 FLOW ind - incr | 2 |  | L'indicateur O2 FLOW doit augmenter : le classeur indique que ce test n'est pas encore simulé dans NASSP. Attendre 10 s. |
|  | MAIN REG B vlv - open | 351 |  | On rouvre l'unité B. |
|  | MAIN REG A vlv - close | – |  | On ferme l'unité A pour tester l'autre côté, de la même façon. |
|  | EMER CAB PRESS sel - 2 | – |  | Le sélecteur EMER CAB PRESS passe sur 2. |
|  | PUSH TO TEST pb - push | – |  | On appuie sur PUSH TO TEST. |
|  | O2 FLOW ind - incr | 2 |  | L'indicateur O2 FLOW doit augmenter (test non simulé dans NASSP). Attendre 10 s. |
|  | MAIN REG A vlv - open | 351 |  | On rouvre l'unité A. |
|  | EMER CAB PRESS sel - BOTH | – |  | Le sélecteur EMER CAB PRESS revient sur BOTH, sa position de repos (fiche ECS). |

### Boucle de glycol secondaire

Mise en service de la boucle secondaire et de son évaporateur, puis retour à la configuration normale.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Open cool cont atten pnl | – |  | On ouvre le volet du sous-tableau 382 (commandes du refroidissement) pour accéder aux commandes de l'eau des évaporateurs. Le sous-tableau est protégé par un clapet à ouvrir (fiche ECS). |
|  | EVAP H2O CONT SEC - AUTO | – |  | L'arrivée d'eau de l'évaporateur secondaire est sur AUTO : l'alimentation en eau se fait automatiquement. |
|  | ECS IND sel - SEC | 2 |  | Le sélecteur ECS INDICATORS passe sur SEC : les indicateurs affichent la boucle de glycol secondaire. |
|  | SEC COOL PUMP - AC1 | – |  | La pompe de la boucle secondaire est mise sur AC1. La fiche ECS signale que, selon les checklists, elle est alimentée par AC1 ou AC2. |
|  | SEC GLY DISCH PRESS - 39-51 psi | – |  | La pression de refoulement du glycol secondaire doit être de 39 à 51 psi. Attendre 10 s. |
|  | SEC ACCUM QTY - 30-55% | – |  | La quantité de l'accumulateur secondaire doit être de 30 à 55 %. Attendre 10 s. |
|  | SEC COOL EVAP - EVAP | – |  | L'évaporateur secondaire est mis en service (position EVAP) : le glycol secondaire est refroidi par évaporation d'eau. |
|  | SEC GLY EVAP TEMP OUT - 40 deg-50.5 deg | – |  | La température de sortie du glycol de l'évaporateur secondaire doit être de 40 à 50,5 °F, après un délai pour laisser l'évaporateur se stabiliser. Attendre 5 min après la ligne précédente. |
|  | SEC COOL EVAP - RSET for 1 min | – |  | Le commutateur est maintenu sur RSET pendant 1 minute. Le Block II explique que sur RSET la commande ferme la vanne de pression de vapeur de l'évaporateur secondaire (OFF coupe l'alimentation de la commande). L'évaporateur cesse donc de bouillir et la commande repart de zéro. Le classeur place l'attente de 60 s sur la ligne suivante. |
|  | SEC COOL EVAP - off (ctr) | – |  | On remet le commutateur au centre (OFF) : l'évaporateur secondaire est arrêté. Attendre 60 s. |
|  | ECS IND sel - PRIM | – |  | Le sélecteur ECS INDICATORS revient sur PRIM, la boucle primaire. |
|  | SEC COOL PUMP - off (ctr) | – |  | On remet la pompe secondaire au centre (OFF). |
|  | EVAP H2O CONT SEC - OFF | – |  | L'arrivée d'eau de l'évaporateur secondaire est mise sur OFF. |
|  | Close cool cont atten pnl | – |  | On referme le volet du sous-tableau 382. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Le test de l'alimentation de cabine de secours est indiqué « Test not implemented yet » dans le classeur : il n'a pas d'effet dans NASSP. C'est le même test que celui du Main Reg Check de l'Insertion Checklist.
- Le feuillet du classeur « ECS Redundant Component Check » (27 lignes) est une version voisine, qui n'est pas celle appelée par l'Insertion Checklist.
- Le rôle de la position RSET de l'évaporateur secondaire vient du Block II (fermeture de la vanne de pression de vapeur).
- Le tiret « – » signifie que la colonne est vide dans le classeur.
