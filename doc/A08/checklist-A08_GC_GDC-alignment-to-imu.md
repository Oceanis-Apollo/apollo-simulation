# GDC Alignment to IMU

## Ce que contient cette checklist

Le *GDC Alignment to IMU* recale le coupleur de données de gyroscopes (GDC, Gyro Display Coupler) sur la centrale inertielle (IMU). Le GDC fournit l'attitude totale en intégrant des vitesses de rotation, alors que l'IMU la mesure directement : avec le temps ils dérivent l'un par rapport à l'autre et il faut les recaler. On copie les angles de l'IMU sur les molettes ATT SET, puis sur le GDC avec le bouton GDC ALIGN.

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### GDC Alignment to IMU

Calage des molettes sur l'IMU, puis du GDC sur les molettes.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | IMU - on, SCS - operating | – |  | Conditions de départ : la centrale inertielle (IMU) est en service et le SCS fonctionne. Sans IMU alignée, rien ne sert de recaler le GDC sur elle. |
|  | Damp vehicle rates | – |  | On amortit les rotations du vaisseau (le Tutoriel CSM 2 parle de « kill rotation ») : il faut que le vaisseau soit immobile pendant le calage. |
|  | FDAI SEL - 1 | 1 |  | On choisit le FDAI 1 (sélecteur FDAI SEL sur 1) pour observer l'opération. |
|  | ATT SET tw (3) - set to FDAI att | – | X | Ligne manuelle : on règle les trois molettes ATT SET sur l'attitude que montre le FDAI. Cela ramène les aiguilles d'erreur près de zéro pour la suite (interprétation). |
|  | FDAI SOURCE - ATT SET | – |  | Le sélecteur FDAI SOURCE est sur ATT SET : les aiguilles d'erreur affichent l'écart entre l'attitude de référence et les molettes. |
|  | ATT SET - IMU | – |  | L'inverseur ATT SET passe sur IMU : l'écart affiché est la différence entre les molettes et l'attitude de la plate-forme inertielle. |
|  | ATT SET tw (3) null FDAI errors | – | X | Ligne manuelle : on règle les trois molettes jusqu'à ramener les trois aiguilles d'erreur à zéro. Les molettes lisent alors exactement les angles de l'IMU. |
|  | ATT SET - GDC | – |  | L'inverseur ATT SET repasse sur GDC : les molettes sont maintenant comparées au GDC. |
|  | GDC ALIGN pb - push | – |  | On appuie sur GDC ALIGN : le GDC prend les angles des molettes, c'est-à-dire ceux de l'IMU. Le Block II explique que cette opération fait coïncider les angles du GDC avec ceux choisis par les molettes. |
|  | FDAI SOURCE - CMC | – |  | Les aiguilles d'erreur reviennent sous le contrôle du CMC (FDAI SOURCE sur CMC), configuration de vol. Attendre 2 s. |
|  | FDAI SEL - 1/2 | – |  | Les deux horizons sont de nouveau sélectionnés (FDAI SEL sur 1/2). |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- La même séquence figure dans la Prime Crew Prelaunch Checklist (rétablissement de l'alignement du GDC après le réglage du RSI).
- La ligne « ATT SET tw (3) - set to FDAI att » : son but (pré-régler les molettes) est une interprétation.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
