# SPS Monitoring Check

## Ce que contient cette checklist

Le *SPS Monitoring Check* est la ronde de contrôle du moteur de service (SPS, Service Propulsion System) : température des ergols, pressions d'hélium et d'azote, pressions des ergols, vannes d'injection, quantités et vannes d'hélium. Le moteur n'est pas allumé : on vérifie qu'il est prêt.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Température des ergols

Lecture, puis réglage des chauffages de ligne si besoin.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SPS PRPLNT TEMP ind - +45F to +75F | – |  | L'indicateur SPS PRPLNT TEMP donne la température des ergols du moteur de service ; elle doit être entre 45 et 75 °F (SERVITUDES : 45 à 75 °F normal, 100 °F au maximum). Attendre 5 s. |
|  | If 0F, SPS LINE HTRS - A/B | – | X | Si l'indicateur lit 0 °F, on met les deux chauffages de ligne SPS LINE HTRS sur A/B. Ligne manuelle. Une lecture à 0 °F est probablement une lecture en butée d'échelle, donc très froide (interprétation). |
|  | If <45F, SPS LINE HTRS - A | – | X | Si la température est inférieure à 45 °F, on met un seul chauffage, A. Ligne manuelle. |
|  | If >75F, SPS LINE HTRS - off (ctr) | – | X | Si la température est supérieure à 75 °F, on coupe les chauffages (position centrale). Ligne manuelle. |

### Pressions

Hélium, azote A et B, puis pressions des ergols.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SPS PRESS IND sw - He | – |  | Le sélecteur SPS PRESS IND choisit la pression que l'indicateur affiche. Il est sur He : hélium de pressurisation. |
|  | SPS He PRESS ind - 3900 psi max | – |  | La pression d'hélium doit rester à 3900 psi au plus. SERVITUDES donne 3300 à 3900 psia ; la feuille ne donne que le maximum. Attendre 5 s. |
|  | SPS PRESS IND sw - N2A | – |  | Le sélecteur passe sur N2A : azote du circuit A. |
|  | SPS N2 PRESS ind - 2900 psi max | – |  | La pression d'azote doit être de 2900 psi au plus. SERVITUDES donne 2200 à 2800 psia. Attendre 5 s. |
|  | SPS PRESS IND sw - N2B | – |  | Le sélecteur passe sur N2B : azote du circuit B. |
|  | SPS N2 PRESS ind - 2900 psi max | – |  | Même contrôle pour le circuit B : 2900 psi au plus. Attendre 5 s. |
|  | SPS PRESS IND sw - He | – |  | Le sélecteur revient sur He, sa position de départ. |
|  | SPS FUEL PRESS ind - 170-195 psi | – |  | La pression du carburant du SPS doit être de 170 à 195 psi. Attendre 5 s. |
|  | SPS OXID PRESS ind - 170-195 psi | – |  | La pression de l'oxydant doit être de 170 à 195 psi, comme celle du carburant. |

### Vannes, quantités et réglages

Vannes d'injection, quantités d'ergols, vannes d'hélium.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SPS INJ VLV ind (4) - CLOSE | – |  | Les quatre indicateurs des vannes d'injection du moteur doivent indiquer CLOSE : le moteur ne reçoit pas d'ergols. |
|  | SPS OXID QTY ind - record | – |  | On relève la quantité d'oxydant restante. Le classeur ne donne pas de valeur : on la note. |
|  | SPS FUEL QTY ind - record | – |  | On relève la quantité de carburant restante. |
|  | SPS OXID UNBAL ind - record | – |  | On relève le déséquilibre entre l'oxydant et le carburant (SPS OXID UNBAL). |
|  | OXID FLOW VLV PRIM - PRIM | – |  | Le sélecteur OXID FLOW VLV est sur PRIM. Il choisit la voie de commande de la vanne de débit d'oxydant ; le rôle de cette voie n'est pas décrit dans les manuels consultés (interprétation). |
|  | SPS He VLV A - AUTO | – |  | La vanne d'hélium A du SPS est sur AUTO : elle s'ouvrira d'elle-même à l'allumage pour pressuriser les réservoirs. |
|  | SPS He VLV B - AUTO | – |  | Même réglage pour la vanne B : les deux vannes d'hélium sont redondantes. |
|  | SPS He VLV tb (both) - bp | – |  | Les deux témoins (tb) des vannes d'hélium doivent être hachurés (barber pole, « bp ») : les vannes sont fermées. C'est l'état de la checklist de prélancement, qui laisse les deux témoins hachurés en attendant l'allumage. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les valeurs maximales d'hélium (3900 psi) et d'azote (2900 psi) viennent de la feuille ; SERVITUDES donne des plages (3300 à 3900 et 2200 à 2800 psia).
- La lecture à 0 °F, la voie PRIM de la vanne de débit d'oxydant et le sens des témoins hachurés des vannes d'hélium sont des interprétations.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
