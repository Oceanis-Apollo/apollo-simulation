# ORDEAL, Orbital Rate Display Earth And Lunar

L'ORDEAL est un petit boîtier ajouté au tableau de bord du CM, près du hublot de gauche. Quand le vaisseau tourne autour de la Terre ou de la Lune, il **fait tourner la sphère des FDAI en tangage, au rythme de l'orbite**. La sphère garde alors une orientation constante par rapport au sol survolé : elle joue le rôle d'un horizon artificiel, et le pilote voit tout de suite si le vaisseau garde la même attitude par rapport à la surface. Il suffit de corriger en tangage pour ramener la sphère à son indication de départ.

Son sigle a deux développements dans nos sources : *Orbital Rate Display Earth And Lunar* (manuel Block II et tutoriels) et *Orbit Rate Drive Electronics* (guide de formation G&C et liste d'abréviations du Block II). Le Block II précise que c'est une unité fournie par la NASA.

Sources : manuel Block II (section 2.3), guide de formation Guidance and Control (planche « ORDEAL panel »), tutoriels CSM 1, CSM 2 et TECHNOLOGIE 2, checklist SERVITUDES (page 47), checklists A08-002 et A08-005.

## À quoi ça sert, et pourquoi il faut s'en méfier

- **L'usage.** Pointer le vaisseau vers le sol de la Terre ou de la Lune pour l'observer. Dans le vol historique, d'après le tutoriel CSM 2, c'était la configuration standard en orbite terrestre ou lunaire, sauf pendant les manœuvres de changement d'orbite et le rendez-vous. Le vaisseau vole alors « toit vers le bas », hublots vers le sol.
- **Ce qu'il modifie.** Uniquement l'**affichage de la sphère en tangage**, sur un FDAI ou sur les deux. Le Block II dit que l'unité est insérée électriquement dans le canal de tangage entre l'électronique d'affichage et le FDAI. Les gyroscopes, l'IMU et le CMC continuent de travailler normalement.
- **Le piège.** Si on l'oublie en service, le FDAI indique un tangage faux : la sphère tourne alors que le vaisseau ne bouge pas par rapport aux étoiles. Le tutoriel CSM 1 consacre un exercice à ce piège (« le Soleil n'est plus dans le hublot »). Pour tout pointage inertiel (étoile, Soleil, orientation de manœuvre), l'ORDEAL doit être coupé.

## Conditions d'emploi

- Orbite **circulaire**. Le système ne fonctionne correctement que si l'orbite est circulaire.
- **Axe de tangage perpendiculaire au plan orbital** : les axes de roulis et de lacet restent dans le plan orbital. Dans ce cas, la compensation en tangage suffit, quelle que soit l'inclinaison de l'axe de roulis par rapport à la verticale locale. Le vaisseau peut être à l'endroit ou inversé, ou pointer directement le sol.
- **Corrections en tangage seulement.** Si l'attitude dérive en roulis ou en lacet, la compensation devient fausse.

## Où sont les commandes

En **mode d'affichage 3D** il faut "monter" le boitier ORDEAL. Dans le module de commande (CM) : Le boîtier était rangé dans la baie d'équipement avant gauche (Left-Hand Forward Equipment Bay - LHFEB), au niveau de la cloison arrière (Aft Bulkhead, sous le siège gauche du commandant). Pour des raisons de sécurité liées aux accélérations et aux vibrations du lancement (ainsi qu'à l'amerrissage), il n'était pas fixé à son poste de travail au décollage. Une fois en orbite, l'équipage le sortait pour le monter sur un support dédié près du siège gauche et le brancher.  
On fait ca en cliquant sur le crochet se trouvant au dessus du hublot gauche (côté CDR).  

Les commandes sont sur le boîtier ORDEAL, le panneau 13 de nos notes (voir MDC.md). Seuls les disjoncteurs d'alimentation sont sur le tableau 8.  

![Panneau ORDEAL : commutateurs FDAI 1 et 2 (ORB RATE / INRTL), EARTH / PWR OFF / LUNAR, LIGHTING, MODE, SLEW et molette ALT SET (guide de formation Guidance and Control)](img/ordeal-panneau.png)

| Commande | Positions | Rôle |
|---|---|---|
| FDAI 1 | ORB RATE / INRTL | Applique la correction orbitale à la sphère du FDAI 1 ou la laisse en référence inertielle |
| FDAI 2 | ORB RATE / INRTL | Idem pour le FDAI 2 |
| EARTH / LUNAR | EARTH / PWR OFF (centre) / LUNAR | Choisit l'astre survolé, qui donne la vitesse de rotation de référence. **Le centre coupe l'alimentation de l'ORDEAL** |
| MODE | OPR/SLOW (haut) / HOLD/FAST (bas) | OPR/SLOW : la correction orbitale est active. HOLD/FAST : pas de correction |
| SLEW | UP / centre / DOWN | Fait tourner les sphères en tangage pour recaler l'horizon |
| ALT SET | molette de 10 à 300 | Altitude de l'orbite circulaire survolée, pour calculer la vitesse de rotation |
| LIGHTING | BRT / OFF / DIM | Éclairage du boîtier |
| Tableau 8 : ORDEAL AC2 et ORDEAL MNB | Armé / coupé | Alimentent le boîtier (courant alternatif 2 et bus principal B) |

La position FAST de MODE vient de l'étiquette du boîtier : le tutoriel ne dit pas à quoi correspond « FAST ». Je suppose que c'est un régime de rotation rapide du SLEW, sans l'avoir vérifié.

## Utilisation

### Mettre l'ORDEAL en service

La procédure vient de SERVITUDES (page 47). Les phases sont : orienter, alimenter, régler, activer.

**Orienter le vaisseau.**
1. Tableau 1 : les trois commutateurs MANUAL ATTITUDE sur ACCEL CMD, SC CONT sur SCS, CMC MODE sur FREE.
2. Orienter le vaisseau à la main dans l'attitude voulue par rapport au sol : axe de tangage perpendiculaire au plan orbital, orbite circulaire.
3. FDAI : SCALE sur 5/1 et SELECT sur 1/2.
4. Remettre à zéro les trois compteurs ATTITUDE SET, puis appuyer sur GDC ALIGN : on recale la sphère du FDAI 2.

**Alimenter et régler.**
5. Tableau 8 : armer les disjoncteurs ORDEAL AC2 et ORDEAL MNB.
6. Vérifier EARTH / LUNAR sur PWR OFF et MODE sur HOLD/FAST.
7. Régler **ALT SET** à l'altitude de l'orbite (voir plus bas).
8. FDAI 1 et/ou FDAI 2 sur **ORB RATE**.
9. EARTH / LUNAR sur EARTH ou LUNAR selon l'astre survolé.
10. SLEW : recaler la sphère du FDAI 2 pour que la frontière entre sol et ciel soit horizontale.
11. MODE sur **OPR/SLOW** : la correction démarre.

**Utiliser.** Il suffit de corriger régulièrement en **cabrage pur** pour ramener le triple zéro sur le FDAI 2 : le vaisseau retrouve alors son orientation initiale par rapport au sol.

### Valeur d'ALT SET

Pour la Lune, SERVITUDES donne le tableau suivant :

| Altitude réelle (km) | 50 | 100 | 150 | 200 | 250 | 300 | 350 | 400 |
|---|---|---|---|---|---|---|---|---|
| Valeur de la molette | 32 | 63 | 95 | 126 | 158 | 190 | 222 | 253 |

Le tutoriel CSM 2 explique la raison : dans NASSP, la compensation divergeait de 8 à 10 % de la période orbitale, à peu près proportionnellement à l'altitude. Le tableau donne la valeur de la molette à régler à la place de l'altitude réelle pour corriger cet écart. Ce tableau est celui des corrections lunaires : je n'ai pas de table équivalente pour la Terre.

### Combien tourne la sphère

Le taux de tangage est 360° divisé par la période orbitale, que l'on lit sur Orbit MFD. Exemple de SERVITUDES : orbite terrestre à 188 km, période d'environ 5287 s, soit environ 0,068 °/s.

### Couper l'ORDEAL

1. EARTH / LUNAR sur **PWR OFF**.
2. Les deux commutateurs FDAI sur **INRTL**.
3. MODE sur HOLD/FAST.
4. Tableau 8 : couper les disjoncteurs ORDEAL AC2 et ORDEAL MNB.

Quand on sort de ce mode, le tutoriel CSM 1 insiste : FDAI 1 et 2 vers le bas (INRTL), le commutateur EARTH / LUNAR au centre (PWR OFF).

### Lorsque le FDAI et le CMC ne sont plus d'accord

Le tutoriel CSM 1 recommande de vérifier l'ORDEAL à chaque divergence :
- entre l'attitude du FDAI 1 et V16 N20, regarder FDAI 1 et EARTH / LUNAR ;
- entre l'attitude du FDAI 2 et la consigne validée par GDC ALIGN, regarder FDAI 2 et EARTH / LUNAR.

### Avant le lancement et après l'insertion

Avant le lancement, les deux FDAI doivent être sur INRTL et l'ORDEAL éteint : EARTH / LUNAR sur PWR OFF, MODE sur HOLD/FAST, SLEW au centre, LIGHTING sur OFF. C'est le contrôle « ORDEAL switch position check » de la checklist A08-002 (ALT SET reste à volonté, puisque le système est éteint). Après l'insertion en orbite, la checklist A08-005 demande de monter l'ORDEAL puis d'effectuer l'initialisation.

### Affichage DSKY

SERVITUDES renvoie à **V83** pour gérer l'ORDEAL. V83 appelle R31 et affiche en N54 la distance, la vitesse de rapprochement et thêta. Thêta, l'angle entre l'axe X du CSM et l'horizon local, indique l'attitude par rapport à l'horizon. Voir R31-parametres-rendez-vous-1.md.

## Dans NASSP

Le tutoriel CSM 2 note que, d'après ce que son auteur a pu glaner, seul **l'affichage du FDAI** est influencé par l'ORDEAL dans NASSP. Le maintien automatique d'attitude, qui l'utilisait dans le vrai Apollo, ne semble pas émulé : l'orientation du vaisseau reste à la charge de l'équipage. Pour tourner autour de la Lune, l'exemple du tutoriel choisit une orbite circulaire à 150 km ou 50 km et fait un KILL ROTATION avant d'activer l'ORDEAL.

## Remarques et points à confirmer

- **Panneau 13** : l'appellation vient de SERVITUDES et du tutoriel. Le tutoriel CSM 1 situe le boîtier en haut à gauche du CM et le tutoriel CSM 2 près du hublot de gauche. Je n'ai pas de photo du boîtier monté dans la cabine.
- **Position FAST** : voir plus haut.
- **Tableau ALT SET** : valable pour la Lune d'après SERVITUDES, correction propre à NASSP. Je n'ai pas de table pour la Terre.
- **Sigle** : deux développements différents dans nos sources.
- **Seul l'affichage est modifié dans NASSP** : c'est l'avis du tutoriel, qui précise ne pas avoir trouvé mieux comme documentation.
