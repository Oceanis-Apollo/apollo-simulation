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
|  | CRYO O2 PRESS 1 ind - 865-935 psi | – |  | La pression doit être de 865 à 935 psi. Le Block II explique le nom : le signal de pression du réservoir tampon utilise le même indicateur que le réservoir cryogénique n° 1 (O2 1 du panneau 2), et on l'obtient avec le sélecteur O2 PRESS IND sur SURGE TANK. Le réservoir tampon est plein à 900 ± 35 psi, c'est-à-dire 865 à 935 psi. Attendre 5 s. |
|  | O2 PRESS IND sw - TK 1 | – |  | Le sélecteur O2 PRESS IND passe sur TK 1 : l'indicateur affiche maintenant la pression du réservoir n° 1. |
|  | REPRESS O2 PRESS ind > 865 psi | 602 |  | La pression de l'oxygène du bloc de repressurisation (REPRESS PKG, panneau 602) doit être supérieure à 865 psi, soit la limite basse de la plage pleine (900 ± 35 psi) du réservoir tampon. Le Block II dit que ce manomètre lit directement la pression du bloc quand la vanne PLSS est fermée, mais qu'on obtient une lecture plus précise en mettant la vanne PLSS sur FILL et en lisant le réservoir tampon. |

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
|  | PRIM ACCUM QTY ind - 30-65% | – |  | On regarde le cadran ACCUM PRIM/SEC du panneau 2 : c'est le cadran rond de droite de la rangée basse, juste à côté de SUIT COMP ΔP. Le « H2O » imprimé au-dessus désigne le mélange eau-glycol (manuel D&C). Il affiche la quantité de ce mélange dans l'accumulateur de la boucle choisie par ECS INDICATORS (ici PRIM). L'accumulateur garde une pression positive à l'entrée des pompes en absorbant les variations de volume du glycol quand sa température change. Lecture sur l'échelle de 0 à 100 % ; la plage de 30 à 65 % vient de la feuille, sans explication dans les manuels. |

### Eau

Quantités d'eau potable et d'eaux usées.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | H2O QTY IND sw - POT | – |  | Le sélecteur H2O QTY IND passe sur POT : l'indicateur affiche la quantité d'eau potable. |
|  | POT H2O QTY ind - 10-100% | – |  | La quantité d'eau potable doit être de 10 à 100 %. |
|  | H2O QTY IND sw - WASTE | – |  | Le sélecteur H2O QTY IND passe sur WASTE : l'indicateur affiche le niveau du réservoir d'eaux usées. |
|  | WASTE H2O QTY ind - 25-85% | – | X | Le niveau d'eaux usées doit être de 25 à 85 %. Ligne manuelle : l'équipage lit et juge la valeur. |
|  | if >85% - dump waste water tank | – | X | Si le niveau des eaux usées dépasse 85 %, on vide le réservoir par la vanne d'eaux usées du panneau 352 (ECS water panel), après avoir mis le réchauffeur WASTE H2O DUMP HTR en chauffe (sélecteur du panneau 101, LEB). D'après le Block II, la vidange n'a lieu qu'une fois le CSM séparé du S-IVB, et le trop-plein est évacué par la soupape de pression du panneau 352. Ligne manuelle. Attention : le Block II dit que le réservoir d'eaux usées est maintenu sous 75 % en vol, par des vidanges manuelles ; la feuille dit 85 %. Les deux seuils ne concordent pas (désaccord non résolu). |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les plages viennent de la feuille. Les fiches ECS et SERVITUDES donnent parfois des plages un peu différentes : elles sont citées dans la ligne quand l'écart est notable.
- Le seuil de pression de l'évaporateur sans ébullition et la plage plus étroite de la température des combinaisons avec évaporateur sont des interprétations. Le nom « CRYO O2 PRESS 1 » est expliqué par le Block II.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
