# C&WS Operational Check

## Ce que contient cette checklist

Le *C&WS Operational Check* contrôle le système d'alarme et d'avertissement (C&WS, Caution and Warning System). On allume tous les voyants avec le commutateur LAMP TEST (positions 1 puis 2), puis on vérifie que le commutateur CSM-CM coupe bien les voyants du module de service et que l'alarme générale se déclenche et s'acquitte. Voir la fiche C&WS pour le détail du système.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### C/W Operational Check

Test des voyants de gauche (14), puis de droite (20), puis essai de l'alarme générale avec le commutateur sur CM.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | C/W LAMP TEST - 1 (hold) | 2 |  | Le commutateur LAMP TEST (panneau 2) est tenu sur la position 1, à rappel : il revient seul au centre dès qu'on le lâche. La position 1 allume les 14 voyants de gauche et le bouton MASTER ALARM du panneau 1 (fiche C&WS). Le classeur précise « Explain hold with Shift-Key » : dans le MFD checklist, le maintien se fait avec la touche Maj. |
|  | MASTER ALARM pb/lt - on | 1 |  | Le bouton-voyant MASTER ALARM du panneau 1 est allumé. |
|  | lh C/W lt (14) - on | 2 |  | Les 14 voyants de gauche du tableau d'alarme sont allumés. |
|  | C/W LAMP TEST - 2 (hold) | – |  | Le commutateur passe sur la position 2, tenue aussi : elle allume les 20 voyants de droite et le bouton MASTER ALARM du panneau 3. |
|  | MASTER ALARM pb/lt - out | 1 |  | Le MASTER ALARM du panneau 1 est éteint : il ne fait partie que du test de la position 1. |
|  | lh C/W lt (14) - out | 2 |  | Les 14 voyants de gauche sont éteints. |
|  | MASTER ALARM pb/lt - on | 3 |  | Le MASTER ALARM du panneau 3 est allumé. |
|  | rh C/W lt (20) - on | 2 |  | Les 20 voyants de droite sont allumés. |
|  | C/W LAMP TEST - rel | – |  | On relâche le commutateur : il revient à la position centrale et le test s'arrête. |
|  | MASTER ALARM pb/lt - out | 3 |  | Le MASTER ALARM du panneau 3 est éteint. |
|  | rh C/W lt (20) - out | 2 |  | Les 20 voyants de droite sont éteints. |
|  | C/W CSM - CM | – |  | Le commutateur C/W CSM-CM passe sur CM. Le Block II explique que, sur CM, les voyants d'état et les indicateurs d'événements des systèmes du module de service sont désactivés ; seuls ceux du module de commande restent actifs. |
|  | CM RCS lt (both) - on | – |  | Les deux voyants CM RCS s'allument. Le Block II précise que ces voyants ne fonctionnent que lorsque le commutateur est sur CM, et qu'ils s'allument quand la pression du collecteur d'hélium du circuit est inférieure à 260 psia ou supérieure à 330 psia. Avant l'activation du CM RCS, le circuit n'est pas pressurisé (voir la checklist CM RCS Monitoring Check) : la pression est donc sous le seuil et le voyant est allumé (déduction à partir de ces deux sources). |
|  | MASTER ALARM pb/lt (3) & tone - on | 1,3,122 |  | L'alarme générale se déclenche : les trois boutons MASTER ALARM (panneaux 1, 3 et 122) s'allument et la tonalité retentit. |
|  | MASTER ALARM pb/lt - push | – |  | On appuie sur un bouton MASTER ALARM pour l'acquitter. |
|  | MASTER ALARM pb/lt (3) & tone - out | – |  | Les trois boutons s'éteignent et la tonalité s'arrête. Le voyant CM RCS reste allumé tant que la cause persiste (fiche C&WS). |
|  | C/W CSM - CSM | 2 |  | Le commutateur C/W revient sur CSM, sa position normale : le tableau surveille de nouveau le module de commande et le module de service. |
|  | CM RCS lt (both) - out | – |  | Les deux voyants CM RCS sont éteints : sur CSM, ils ne sont plus actifs (Block II). |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes de 5 s ou de 2 s citées dans les explications sont des délais internes du classeur.
- Les nombres de voyants (14 à gauche, 20 à droite) viennent de la feuille de vérification, comme dans la fiche C&WS.
- Le voyant CM RCS s'allume en raison d'un circuit non pressurisé : le seuil de 260 psia vient du Block II ; l'absence de pression avant l'activation est une déduction, la feuille ne donne pas la cause.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
