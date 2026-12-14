# P27 Update

## Ce que contient cette checklist

Le *P27 Update* met à jour le CMC par la liaison montante depuis le sol, avec le programme P27 : vecteur d'état, REFSMMAT, ΔV externe ou horloge, selon ce que le sol envoie (fiche P27). L'équipage met le CMC en P00, débloque la liaison montante, laisse passer la mise à jour, puis rebloque la liaison.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Préparation

P00 et déblocage de la liaison montante.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CMC - on | – |  | Condition de départ : le CMC est en service. |
|  | V37E 00E | DSKY |  | V37 E 00 E : on met le CMC en P00. P27 n'est utilisable que depuis P00, P02 ou P20 (fiche P27). Attendre 2 s. |
|  | UP TLM CM - ACCEPT (up) | 2 |  | UP TLM CM sur ACCEPT (panneau 2) : le CMC accepte les données envoyées par la liaison montante. En prélancement et pendant la montée, il était sur BLOCK. |
|  | UP TLM - ACCEPT (up) | 122 |  | UP TLM sur ACCEPT (panneau 122) : la liaison montante est acceptée côté télémesure. Son rôle exact n'est pas détaillé dans les manuels consultés (interprétation). |
|  | UP TLM DATA - DATA (up) | 3 |  | UP TLM DATA sur DATA (panneau 3) : la liaison montante reçoit des données numériques et non de la voix (interprétation). |

### Réception de la mise à jour

Attente du repos du calculateur, envoi par le sol, voyant UPLINK ACTY.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | When COMP ACTY lt - out | DSKY | X | Ligne manuelle : on attend que le voyant COMP ACTY du DSKY soit éteint, c'est-à-dire que le calculateur soit au repos avant de recevoir la mise à jour. |
|  | Ready For Uplink | MCC Menu | X | Ligne manuelle : on signale au sol que le vaisseau est prêt. Dans NASSP, l'envoi se fait depuis le menu du centre de contrôle (MCC) ; ce lien est une interprétation. |
|  | UPLINK ACTY lt - on | 1 |  | Le voyant UPLINK ACTY s'allume : des données arrivent dans le CMC. |
|  | UPLINK ACTY lt - off | – | X | Le voyant UPLINK ACTY s'éteint : la mise à jour est terminée. |

### Fin

Retour en P00 et blocage de la liaison.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | V37E 00E | DSKY |  | V37 E 00 E : on remet le CMC en P00 après la mise à jour. Attendre 5 s. |
|  | UP TLM CM - BLOCK (down) | 2 |  | UP TLM CM repasse sur BLOCK : plus aucune donnée du sol ne peut atteindre le CMC. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Le contenu de la mise à jour n'est pas dans cette checklist : il dépend de ce que le sol envoie (V70 à V73, voir la fiche P27).
- Le rôle des trois commutateurs UP TLM et le lien avec le menu MCC de NASSP sont des interprétations.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
