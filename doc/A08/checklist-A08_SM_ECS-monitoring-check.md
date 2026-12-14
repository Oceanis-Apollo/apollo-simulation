# ECS Monitoring Check

## Ce que contient cette checklist

L'*ECS Monitoring Check* est la ronde de contrôle du système de contrôle d'environnement (ECS, Environmental Control System) : on relève l'oxygène, le circuit de glycol primaire (radiateur, évaporateur), la cabine et les combinaisons, puis l'eau. Chaque ligne donne une valeur ou une plage à lire sur un indicateur.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Oxygène

Débit et pressions d'oxygène.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SUIT CAB dP ind - -1.0 to -3.5 inH2O | 2 |  | La pression différentielle entre le circuit des combinaisons et la cabine doit être comprise entre −1,0 et −3,5 pouces d'eau, soit une pression des combinaisons un peu inférieure à celle de la cabine (la fiche ECS donne environ −2 in H2O une fois la cabine fermée). |
|  | O2 FLOW ind - 0.2-0.45 lb/hr | – |  | Le débit d'oxygène consommé par l'ECS doit être de 0,2 à 0,45 lb/h : c'est la consommation de régime (la fiche ECS donne 0,3 à 0,5 lb/h à l'activation de la boucle primaire). Le système d'alarmes signale un débit élevé au-delà de 1 lb/h pendant plus de 16,5 s. |
|  | O2 PRESS IND sw - SURGE TK | – |  | Le sélecteur O2 PRESS IND choisit la pression que l'indicateur affiche. Il est mis sur SURGE TK, le réservoir tampon d'oxygène du module de commande. |
|  | CRYO O2 PRESS 1 ind - 865-935 psi | – |  | La pression doit être de 865 à 935 psi. Le classeur nomme cet indicateur « CRYO O2 PRESS 1 » alors que le sélecteur est sur SURGE TK ; la plage est cohérente avec une pression d'environ 900 psi, mais ce nom reste à confirmer (interprétation). Attendre 5 s. |
|  | O2 PRESS IND sw - TK 1 | – |  | Le sélecteur O2 PRESS IND passe sur TK 1 : l'indicateur affiche maintenant la pression du réservoir n° 1. |
|  | REPRESS O2 PRESS ind > 865 psi | 602 |  | La pression de l'oxygène du bloc de repressurisation (REPRESS PKG, panneau 602) doit être supérieure à 865 psi. La fiche ECS donne le même seuil de 865 PSIA pour le réservoir d'appoint de la cabine. |

### Circuit de glycol primaire

Radiateurs, évaporateur et pression du circuit de refroidissement.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | ECS RAD tb - gray | 2 |  | Le témoin (tb, talkback) des radiateurs ECS doit être gris : tout gris, l'état est en général normal. Le sens exact de ce témoin n'est pas donné dans les manuels consultés. |
|  | ECS IND sel - PRIM | – |  | Le sélecteur ECS INDICATORS est sur PRIM : les indicateurs de température et de pression affichent la boucle de glycol primaire. |
|  | ECS RAD TEMP PRIM IN ind - 67 deg-97 deg | – |  | La température du glycol à l'entrée du radiateur primaire doit être de 67 à 97 °F. SERVITUDES donne 60 à 97 °F pour la vérification du circuit primaire. |
|  | ECS RAD TEMP PRIM OUT ind - -20 deg to +63 deg | – |  | La température à la sortie du radiateur doit être de −20 à +63 °F : le glycol y est refroidi. SERVITUDES donne 35 à 60 °F pour cette vérification ; la feuille accepte une plage plus large. |
|  | PRIM GLY EVAP TEMP OUT ind - 35 deg-50.5 deg | – |  | La température de sortie du glycol de l'évaporateur primaire doit être de 35 à 50,5 °F (la fiche ECS donne 35 à 75 °F). |
|  | PRIM GLY EVAP STM PRESS ind | – |  | On lit la pression de vapeur de l'évaporateur primaire ; la plage dépend de l'état de l'évaporateur, détaillé aux deux lignes suivantes. |
|  | When boiling - 0.09-0.14 psi | – |  | Si l'évaporateur bout (il évapore de l'eau pour refroidir le glycol), la pression de vapeur doit être de 0,09 à 0,14 psi. |
|  | Not boiling - > 0.14 psi | – |  | Si l'évaporateur ne bout pas, la pression est supérieure à 0,14 psi (le sens de cette valeur est une interprétation : sans ébullition, la pression de vapeur ne retombe pas). |
|  | PRIM GLY DISCH PRESS ind - 40-52 psi | – |  | La pression de refoulement du glycol primaire doit être de 40 à 52 psi (la fiche ECS donne 39 à 51 psi en régime). |

### Cabine et combinaisons

Températures, pressions et CO2 de l'atmosphère de l'équipage.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SUIT TEMP ind | – |  | On lit la température de l'air des combinaisons ; la plage dépend de l'évaporateur, détaillée aux deux lignes suivantes. |
|  | Without evap - 45 deg-70 deg | – |  | Évaporateur arrêté : la température doit être de 45 à 70 °F. |
|  | With evap - 45 deg-55 deg | – |  | Évaporateur en service : la température doit être de 45 à 55 °F, plus étroite, parce que l'évaporateur refroidit davantage le glycol (interprétation). |
|  | CAB TEMP ind - 70 deg-80 deg | – |  | La température de la cabine doit être de 70 à 80 °F (la fiche ECS donne environ 70 à 85 °F). |
|  | SUIT PRESS ind - = CAB PRESS ind | – |  | La pression des combinaisons doit être égale à celle de la cabine (la fiche ECS indique une pression des combinaisons légèrement supérieure ; les deux indicateurs ont des échelles différentes). |
|  | CAB PRESS ind - 4.7-5.3 psi | – |  | La pression de la cabine doit être de 4,7 à 5,3 psi : c'est le régime de croisière de 5 psia. |
|  | CO2 PP ind - < 7.6 mmHg | – |  | La pression partielle de CO2 doit rester inférieure à 7,6 mmHg : c'est le seuil du voyant CO2 PRESS du système d'alarmes (fiche ECS). |
|  | SUIT COMP dP ind - 0.3-0.4 psi | – |  | La différence de pression de part et d'autre du compresseur des combinaisons doit être de 0,3 à 0,4 psi. Cette plage est plus basse que celle de la checklist de prélancement (0,7 à 0,9 psi) ; la feuille ne l'explique pas. |
|  | PRIM ACCUM QTY ind - 30-65% | – |  | La quantité de l'accumulateur de glycol primaire doit être de 30 à 65 %. La fiche ECS signale que la plage varie selon les passages. |

### Eau

Quantités d'eau potable et d'eaux usées.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | H2O QTY IND sw - POT | – |  | Le sélecteur H2O QTY IND passe sur POT : l'indicateur affiche la quantité d'eau potable. |
|  | POT H2O QTY ind - 10-100% | – |  | La quantité d'eau potable doit être de 10 à 100 %. |
|  | H2O QTY IND sw - WASTE | – |  | Le sélecteur H2O QTY IND passe sur WASTE : l'indicateur affiche le niveau du réservoir d'eaux usées. |
|  | WASTE H2O QTY ind - 25-85% | – | X | Le niveau d'eaux usées doit être de 25 à 85 %. Ligne manuelle : l'équipage lit et juge la valeur. |
|  | if >85% - dump waste water tank | – | X | Si le niveau dépasse 85 %, on vide le réservoir d'eaux usées. Ligne manuelle. La fiche ECS précise que la vidange des eaux usées ne fonctionne que si le CSM et l'étage S-IVB sont séparés, et qu'il faut d'abord armer et chauffer le réchauffeur de la buse. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les plages viennent de la feuille. Les fiches ECS et SERVITUDES donnent parfois des plages un peu différentes : elles sont citées dans la ligne quand l'écart est notable.
- Le nom « CRYO O2 PRESS 1 » lu avec le sélecteur sur SURGE TK, le seuil de pression de l'évaporateur sans ébullition et la plage plus étroite de la température des combinaisons avec évaporateur sont des interprétations.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
