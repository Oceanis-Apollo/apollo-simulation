# SM RCS Monitoring Check

## Ce que contient cette checklist

Le *SM RCS Monitoring Check* contrôle le système de propulseurs du module de service (SM RCS) : témoins des vannes, température du bloc et pression d'hélium de chacun des quatre groupes (A à D), température des réservoirs d'hélium, quantité d'ergols et pression du carburant secondaire.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Témoins des vannes

On vérifie que les 16 témoins sont gris (vannes ouvertes).

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SM RCS He tb (8) - gray | 2 |  | Les huit témoins des vannes d'hélium du SM RCS doivent être gris. Tout gris, l'état est normal : ici les vannes sont ouvertes, comme les mises sur OPEN d'avant le lancement. Un témoin (tb, talkback) est un petit carré à côté des commandes concernées : tout gris, l'état est en général normal ; hachuré de lignes blanches à 45° (barber pole, « bp »), c'est l'autre état. |
|  | SM RCS PRIM PRPLNT tb (4) - gray | – |  | Les quatre témoins des vannes d'ergols primaires (un par groupe de propulseurs) doivent être gris (état normal : vannes ouvertes). |
|  | SM RCS SEC PRPLNT tb (4) - gray | – |  | Même contrôle pour les quatre vannes d'ergols secondaires. |

### SM RCS Status Check

Pour chaque groupe de propulseurs A, B, C, D : température du bloc et pression d'hélium.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | RCS IND sel - SM A | – |  | Le sélecteur RCS IND (panneau 2) est placé sur le groupe de propulseurs A du module de service. |
|  | SM RCS PKG TEMP ind - 115 deg-175 deg | – |  | La température du bloc de propulseurs doit être entre 115 et 175 °F. Les chauffages sont en PRIM (Insertion Checklist) ; le Block II donne en plus l'alarme C&WS au-dessous de 75 °F et au-dessus de 205 °F. Attendre 5 s. |
|  | SM RCS He PRESS ind - 4100-4200 psi | – |  | La pression d'hélium doit être entre 4100 et 4200 psi. Le Block II donne un remplissage de 4150 ± 50 psig à 70 °F. |
|  | RCS IND sel - SM B | – |  | Le sélecteur RCS IND (panneau 2) est placé sur le groupe de propulseurs B du module de service. |
|  | SM RCS PKG TEMP ind - 115 deg-175 deg | – |  | La température du bloc de propulseurs doit être entre 115 et 175 °F. Les chauffages sont en PRIM (Insertion Checklist) ; le Block II donne en plus l'alarme C&WS au-dessous de 75 °F et au-dessus de 205 °F. Attendre 5 s. |
|  | SM RCS He PRESS ind - 4100-4200 psi | – |  | La pression d'hélium doit être entre 4100 et 4200 psi. Le Block II donne un remplissage de 4150 ± 50 psig à 70 °F. |
|  | RCS IND sel - SM C | – |  | Le sélecteur RCS IND (panneau 2) est placé sur le groupe de propulseurs C du module de service. |
|  | SM RCS PKG TEMP ind - 115 deg-175 deg | – |  | La température du bloc de propulseurs doit être entre 115 et 175 °F. Les chauffages sont en PRIM (Insertion Checklist) ; le Block II donne en plus l'alarme C&WS au-dessous de 75 °F et au-dessus de 205 °F. Attendre 5 s. |
|  | SM RCS He PRESS ind - 4100-4200 psi | – |  | La pression d'hélium doit être entre 4100 et 4200 psi. Le Block II donne un remplissage de 4150 ± 50 psig à 70 °F. |
|  | RCS IND sel - SM D | – |  | Le sélecteur RCS IND (panneau 2) est placé sur le groupe de propulseurs D du module de service. |
|  | SM RCS PKG TEMP ind - 115 deg-175 deg | – |  | La température du bloc de propulseurs doit être entre 115 et 175 °F. Les chauffages sont en PRIM (Insertion Checklist) ; le Block II donne en plus l'alarme C&WS au-dessous de 75 °F et au-dessus de 205 °F. Attendre 5 s. |
|  | SM RCS He PRESS ind - 4100-4200 psi | – |  | La pression d'hélium doit être entre 4100 et 4200 psi. Le Block II donne un remplissage de 4150 ± 50 psig à 70 °F. |

### Hélium, ergols et pression secondaire

Température des réservoirs d'hélium, quantité d'ergols et pression du carburant secondaire.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | SM RCS IND sw - He TK TEMP | – |  | Le sélecteur SM RCS IND est sur He TK TEMP : température des réservoirs d'hélium. |
|  | SM RCS He TK TEMP ind - 60 deg-90 deg | – |  | La température des réservoirs d'hélium doit être entre 60 et 90 °F. Attendre 5 s. |
|  | SM RCS IND sw - PRPLNT QTY | – |  | Le sélecteur SM RCS IND passe sur PRPLNT QTY : quantité d'ergols. |
|  | SM RCS PRPLNT QTY ind - record | – |  | On note la quantité d'ergols. Le classeur ne donne pas de valeur. |
|  | SM RCS SEC FUEL PRESS ind - 178-192 psi | – |  | La pression du carburant secondaire doit être entre 178 et 192 psi. Le Block II donne une alarme C&WS au-dessous de 145 psia et au-dessus de 215 psia, par groupe. |
|  | When SM RCS SEC FUEL PRESS ind - < 150 psi | – |  | Condition : si la pression du carburant secondaire tombe sous 150 psi, on passe à la ligne suivante. Le Block II explique ce que mesure cette pression : le capteur est placé en aval du réservoir de carburant primaire, et une chute de pression indique que ce réservoir est vide. L'alarme C&WS se déclenche à 145 psia ; le seuil de 150 psi de la feuille est juste au-dessus. Attendre 5 s. |
|  | SM RCS SEC FUEL PRESS - OPEN | – |  | On met SEC FUEL PRESS sur OPEN (position à rappel). Le Block II décrit cette vanne : elle laisse passer l'hélium régulé vers le réservoir de carburant secondaire, et on ne l'ouvre que lorsque le carburant primaire est épuisé, ce que la chute de pression de la ligne précédente indique. OPEN la verrouille ouverte magnétiquement, CLOSE la déverrouille, et le centre coupe l'alimentation. Aucun témoin ne montre sa position sur le tableau. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes de 5 s ou de 2 s citées dans les explications sont des délais internes du classeur.
- Les plages de température (115–175 °F, 60–90 °F) et de pression (4100–4200 psi, 178–192 psi) viennent de la feuille. Seuls le remplissage d'hélium (4150 ± 50 psig) et les seuils d'alarme (75 / 205 °F, 145 / 215 psia) sont confirmés par le Block II.
- Le rôle des deux dernières lignes (pression secondaire et vanne SEC FUEL PRESS) vient du Block II (section sur le RCS du module de service).
- Le tiret « – » signifie que la colonne est vide dans le classeur.
