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
|  | If 0F, SPS LINE HTRS - A/B | – | X | Si l'indicateur lit 0 °F, on met les chauffages de ligne SPS LINE HTRS sur A/B. Ligne manuelle. Le Block II explique le réglage : A/B alimente douze éléments chauffants (les lignes d'alimentation et la vanne bipropulseur), A seulement six ; on les met sur A/B ou A quand l'indicateur lit 45 °F, et sur OFF à 75 °F. La lecture à 0 °F, très en dessous, est une lecture très froide (interprétation). |
|  | If <45F, SPS LINE HTRS - A | – | X | Si la température est inférieure à 45 °F, on met un seul chauffage, A (six éléments, d'après le Block II). Ligne manuelle. |
|  | If >75F, SPS LINE HTRS - off (ctr) | – | X | Si la température dépasse 75 °F, on coupe les chauffages (position centrale, OFF). Ligne manuelle. Le Block II donne le même seuil de 75 °F pour couper les chauffages ; les repères rouges de l'indicateur sont à 27 et 100 °F. |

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
|  | OXID FLOW VLV PRIM - PRIM | – |  | Le sélecteur OXID FLOW VLV est sur PRIM : on utilise la vanne primaire d'utilisation des ergols, qui équilibre la consommation de comburant et de carburant. Le Block II précise que PRIM est la position normale, et qu'on ne passe sur SEC qu'en cas de problème avec la vanne primaire. |
|  | SPS He VLV A - AUTO | – |  | La vanne d'hélium A du SPS est sur AUTO : elle s'ouvrira d'elle-même à l'allumage pour pressuriser les réservoirs. |
|  | SPS He VLV B - AUTO | – |  | Même réglage pour la vanne B : les deux vannes d'hélium sont redondantes. |
|  | SPS He VLV tb (both) - bp | – |  | Les deux témoins (tb) des vannes d'hélium doivent être hachurés (barber pole, « bp »). Le Block II l'explique : le témoin est hachuré quand les vannes sont fermées, ce qui est l'état hors poussée du SPS, et gris quand elles sont ouvertes, pendant les poussées. Avec les inverseurs sur AUTO, les vannes s'ouvrent seules au signal de poussée. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les valeurs maximales d'hélium (3900 psi) et d'azote (2900 psi) viennent de la feuille ; SERVITUDES donne des plages (3300 à 3900 et 2200 à 2800 psia).
- Seule la lecture à 0 °F reste une interprétation ; les chauffages de ligne, la vanne PRIM et les témoins des vannes d'hélium viennent du Block II.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
