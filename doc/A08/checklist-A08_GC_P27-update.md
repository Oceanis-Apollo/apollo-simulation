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
|  | UP TLM CM - ACCEPT (up) | 2 |  | UP TLM CM sur ACCEPT (panneau 2) : le Block II explique que cet inverseur à deux positions, situé à côté du DSKY, bloque ou laisse passer les messages du récepteur de liaison montante (UDL) vers le CMC. En ACCEPT, le CMC reçoit la mise à jour du sol. En prélancement et pendant la montée, il était sur BLOCK. |
|  | UP TLM - ACCEPT (up) | 122 |  | UP TLM sur ACCEPT (la feuille note 122). Le Block II liste deux inverseurs ACCEPT/BLOCK de liaison montante : UP TLM-CM (vers le CMC) et UP TLM-IU (vers l'unité instrumentale du lanceur). C'est le second : le dessin du panneau 2 les montre côte à côte et le tutoriel CSM 2 demande « CM et IU sur ACCEPT » (la fiche TELECOM les décrit). |
|  | UP TLM DATA - DATA (up) | 3 |  | UP TLM DATA sur DATA (panneau 3). Le Block II explique : sur DATA, le signal de la sous-porteuse de 70 kHz est envoyé au récepteur de liaison montante pour un traitement normal ; sur VOICE BU, il va aussi aux centres audio, ce qui donne une voie de secours pour la voix en cas de panne du discriminateur de 30 kHz. On laisse donc DATA pour recevoir les données numériques. |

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
- Le rôle des commutateurs UP TLM CM et UP TLM DATA vient du Block II ; le lien avec le menu MCC de NASSP est une interprétation.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
