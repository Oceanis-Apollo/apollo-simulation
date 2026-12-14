# ORDEAL Initialization

## Ce que contient cette checklist

L'*ORDEAL Initialization* met en service l'ORDEAL (Orbital Rate Display Earth And Lunar), le tableau supplémentaire qui fait tourner la sphère du FDAI en tangage d'un tour par orbite, pour qu'elle reste fixe par rapport à la verticale locale. On règle l'altitude de l'orbite, on oriente le vaisseau, on cale la sphère sur l'angle local, puis on active la correction. Dans NASSP, seul l'affichage du FDAI est influencé : le maintien automatique de l'attitude n'est pas émulé (Tutoriel CSM 2).

Cette checklist est appelée depuis l'[Insertion Checklist](./checklist-A08_005_insertion.md).

## Les étapes

### Préparation

Mise en route, tableau ORDEAL, choix du corps et du mode.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | CMC - on, IMU - on, SCS - on | – |  | Conditions de départ : le CMC, l'IMU et le SCS sont en service. L'ORDEAL se branche entre le FDAI et la mesure de tangage, donc il a besoin du SCS et de la plate-forme. |
|  | FDAI SEL - 1/2 | 1 |  | Les deux FDAI sont sélectionnés (FDAI SEL sur 1/2). |
|  | (Display ORDEAL panel on panel 1) | 13 |  | On affiche le tableau ORDEAL (panneau 13 dans le classeur). Dans NASSP il se présente à côté du panneau 1, près du hublot de gauche (Tutoriel CSM 2). Les disjoncteurs ORDEAL AC2 et MNB du panneau 8 doivent être armés (SERVITUDES). |
|  | FDAI 1 (or 2) sw - ORB RATE | – |  | L'inverseur FDAI de l'ORDEAL est sur ORB RATE : le FDAI correspondant reçoit la correction de vitesse orbitale en tangage. Sur INRTL, il affiche l'attitude inertielle (voir la ligne de rappel sur INRTL, en fin de checklist). |
|  | EARTH/LUNAR - Switch to current SOI body | – | X | Ligne manuelle : on choisit EARTH ou LUNAR selon le corps autour duquel on orbite. Le classeur dit « current SOI body » (sphère d'influence en cours). |
|  | MODE - HOLD/FAST | – |  | L'inverseur MODE est sur HOLD/FAST : aucune correction n'est appliquée. Il passera sur SLOW plus loin pour la mettre en route (Tutoriel CSM 2). |

### Réglage de l'altitude

Lecture de l'apogée et du périgée, réglage de ALT SET.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | V82E PRO | DSKY |  | V82 E affiche les paramètres orbitaux (routine R30) : apogée et périgée, dont on déduit l'altitude à régler sur l'ORDEAL. |
|  | Record Ha and Hp (R1/2 XXXX.X nm) | – |  | On note l'apogée (Ha) et le périgée (Hp), en milles marins (R1 et R2). Attendre 10 s. |
|  | Calculate average alt | – |  | On calcule l'altitude moyenne (moyenne de Ha et Hp). L'ORDEAL ne fonctionne bien que si l'orbite est circulaire (Tutoriel CSM 2). |
|  | ALT SET - adj to proper alt | 13 | X | Ligne manuelle : on règle le bouton ALT SET du tableau ORDEAL sur l'altitude moyenne. Il fixe la vitesse de la correction : plus l'orbite est basse, plus elle est rapide. |
|  | PRO | DSKY |  | PRO termine la routine R30 et rend le DSKY. |

### Orientation et activation

Orientation du vaisseau, calage de la sphère et mise en route de la correction.

| Temps (GET) | Text | Panel | Man | Ce qu'on fait et pourquoi |
|---|---|---|---|---|
|  | Mnvr to place +Xsc in orb plane (0 deg yaw) | – |  | On oriente le vaisseau (à la main) pour que l'axe +X (roulis) soit dans le plan de l'orbite, avec 0° de lacet. Le Tutoriel CSM 2 et TECHNOLOGIE 2 précisent que l'ORDEAL ne corrige que le tangage, donc l'axe de tangage doit être perpendiculaire au plan orbital. Le classeur ne marque pas cette ligne comme manuelle (Automatic à 1), mais c'est une manœuvre à faire à la main (interprétation). |
|  | V83E | DSKY |  | V83 E affiche les paramètres de rendez-vous n° 1 (routine R31) ; l'angle thêta (R3) est l'angle de l'axe X du vaisseau avec l'horizontale locale (fiche R31). |
|  | Record pitch angle (R3 XXX.XX deg) | – |  | On note l'angle de tangage par rapport à l'horizon local (R3, en degrés). Attendre 20 s. |
|  | Slew FDAI to pitch angle | 13 | X | Ligne manuelle : avec l'inverseur SLEW de l'ORDEAL, on fait tourner la sphère du FDAI en tangage jusqu'à l'angle relevé. La sphère montre alors l'horizon local. |
|  | MODE - SLOW | – |  | L'inverseur MODE passe sur SLOW : la correction orbitale est active, la sphère tourne d'un tour par période orbitale et reste fixe par rapport à la verticale locale. |
|  | Slew/adj FDAI precisely | – | X | Ligne manuelle : on affine la position de la sphère avec SLEW. |
|  | PRO | DSKY |  | PRO termine la routine R31 et rend le DSKY. |
|  | (FDAI 1/2 sw must be at INRTL to display inertial attitude) | 13 |  | Rappel : l'inverseur FDAI de l'ORDEAL doit être sur INRTL pour que le FDAI affiche l'attitude inertielle, sans la correction orbitale. |
|  | (Hide ORDEAL panel on panel 1) | – |  | On referme l'affichage du tableau ORDEAL. |

---

*Remarques :*
- Colonne Man : X signale une ligne à exécuter manuellement (colonne « Automatic » à 0 dans le classeur) ; sans X, la ligne est déroulée par le MFD checklist. La colonne Panel reprend celle du classeur, « – » quand elle y est vide.
- Cette checklist n'a pas d'heure propre : la colonne Temps est vide. Les attentes en secondes citées dans les explications sont des délais internes du classeur.
- Les altitudes se règlent à partir d'une orbite circulaire ; l'ORDEAL ne corrige que le tangage.
- L'emplacement du tableau (panneau 13) et le rappel sur INRTL ne sont pas détaillés dans les manuels : voir Tutoriel CSM 2 et SERVITUDES (« Procédure pour activer ORDEAL »).
- SERVITUDES demande aussi de vérifier le sélecteur EARTH sur PWR OFF avant de régler l'altitude ; la feuille ne mentionne pas cette vérification.
- Le tiret « – » signifie que la colonne est vide dans le classeur.
