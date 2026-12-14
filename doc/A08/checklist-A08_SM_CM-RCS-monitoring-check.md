# CM RCS Monitoring Check

## Ce que contient cette checklist

Le *CM RCS Monitoring Check* contrôle le système de propulseurs du module de commande (CM RCS), utilisé seulement à la rentrée : état des vannes d'ergols, température et pression d'hélium, pressions du carburant et de l'oxydant des circuits 1 et 2.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### CM RCS Monitoring Check

Témoins, puis lecture des deux circuits du CM RCS, puis rappel des valeurs attendues après l'activation.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CM RCS PRPLNT tb (both) - bp | 2 |  | Les deux témoins CM RCS PRPLNT (panneau 2) doivent être en « bp » (barber pole, hachurés) : les vannes d'ergols du module de commande sont fermées, comme on l'a réglé dans l'Insertion Checklist. |
|  | RCS IND sel - CM 1 | – |  | Le sélecteur RCS IND est sur CM 1 : on lit le circuit 1 du CM RCS. |
|  | He TEMP - 60 deg-90 deg | – |  | La température de l'hélium doit être entre 60 et 90 °F. Attendre 5 s. |
|  | He PRESS - 4000-4450 psi | – |  | La pression d'hélium doit être entre 4000 et 4450 psi. Le Block II donne un remplissage de 4150 ± 50 psig. Attendre 5 s. |
|  | FUEL PRESS - 15-125 psi | – |  | La pression du carburant doit être entre 15 et 125 psi. Attendre 5 s. |
|  | OXID PRESS - 15-125 psi | – |  | La pression de l'oxydant doit être entre 15 et 125 psi. Attendre 5 s. |
|  | RCS IND sel - CM 2 | – |  | Le sélecteur RCS IND passe sur CM 2 : même contrôle du circuit 2. |
|  | He TEMP - 60 deg-90 deg | – |  | Température de l'hélium entre 60 et 90 °F. Attendre 5 s. |
|  | He PRESS - 4000-4450 psi | – |  | Pression d'hélium entre 4000 et 4450 psi. Attendre 5 s. |
|  | FUEL PRESS - 15-125 psi | – |  | Pression du carburant entre 15 et 125 psi. Attendre 5 s. |
|  | OXID PRESS - 15-125 psi | – |  | Pression de l'oxydant entre 15 et 125 psi. Attendre 5 s. |
|  | After CM RCS activation | – |  | Ce titre n'est pas une commande : les trois lignes suivantes donnent les valeurs attendues après l'activation du CM RCS, c'est-à-dire plus tard, avant la rentrée. Elles ne sont pas à contrôler ici. |
|  | He PRESS - 3700-4150 psi | – |  | Après activation, la pression d'hélium doit être entre 3700 et 4150 psi. Attendre 5 s. |
|  | FUEL PRESS - 285-302 psi | – |  | Après activation, la pression du carburant doit être entre 285 et 302 psi. Attendre 5 s. |
|  | OXID PRESS - 285-302 psi | – |  | Après activation, la pression de l'oxydant doit être entre 285 et 302 psi. Attendre 5 s. |
|  | CM RCS HTRS - OFF | – |  | Le chauffage des propulseurs du CM (CM RCS HTRS) est sur OFF. Le Block II précise que cet inverseur, au panneau 101, alimente les bobines manuelles des injecteurs pour préchauffer les propulseurs, et qu'il doit être sur OFF avant la pressurisation du CM RCS. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes de 5 s ou de 2 s citées dans les explications sont des délais internes du classeur.
- Les plages viennent de la feuille. Le Block II ne confirme que le remplissage d'hélium (4150 ± 50 psig) et le rôle de l'inverseur CM RCS HTRS ; les pressions de 15 à 125 psi et de 285 à 302 psi ne sont pas confirmées.
- Je lis la ligne « After CM RCS activation » comme un titre, parce qu'elle n'a ni panneau ni élément de commande dans le classeur ; c'est une interprétation.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
