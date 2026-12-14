# P11, Earth-Orbit-Insertion Monitor

P11 surveille la montée du lanceur, du décollage à l'insertion en orbite terrestre. Il indique à l'équipage que le CMC a reçu le signal de décollage, et prépare le calculateur pour la suite de la mission. Il offre aussi un moyen de pilotage automatique du lanceur par le CMC si la plateforme inertielle de la Saturn tombe en panne.

P11 est sélectionné automatiquement par P02 au décollage. Il n'a pas été conçu comme un programme que l'équipage appelle à volonté. Il tourne à travers les trois étages (S-IC, S-II, S-IVB) jusqu'à ce que l'équipage sélectionne P00 après l'arrêt du S-IVB.

## Ce que fait P11

1. **Signal de décollage.** Il indique à l'équipage que le CMC a reçu le signal de décollage.
2. **Horloge.** Il met l'horloge du CMC à zéro et met à jour l'heure de l'éphéméride de référence. Ces valeurs ne changent plus pour le reste de la mission, sauf mise à jour par P27.
3. **Vecteur d'état.** Il calcule le vecteur d'état du CMC au décollage et démarre les calculs d'AVERAGEG à partir de lui.
4. **REFSMMAT.** Il calcule la REFSMMAT.
5. **Surveillance.** Il surveille les erreurs d'attitude, l'altitude, la vitesse et la vitesse de variation de l'altitude.
6. **Pilotage de secours.** Il donne le moyen de piloter le lanceur automatiquement par le CMC si la plateforme inertielle de la Saturn tombe en panne.

Les sorties de P11 sont l'heure de décollage, l'heure d'éphéméride de référence, la REFSMMAT, l'affichage V06 N62, l'affichage des erreurs d'attitude sur les aiguilles du FDAI, et les signaux de guidage envoyés à l'unité d'instrumentation (IU) de la Saturn en cas de prise de contrôle par le CMC.

## Séquence de touches et affichages

| Moment | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Avant le décollage | P02 en cours | Procédure de secours recommandée : taper V75 pendant P02, sans valider | V75 est un secours pour le cas où le matériel ne positionne pas le bon bit au retrait du cordon ombilical. |
| Décollage | Le mode majeur passe à 11 | Surveiller le DSKY pour voir P11 | P02 sélectionne P11 dans les 0,5 s qui suivent le signal de décollage. |
| Décollage non détecté | P11 non affiché | ENTR, si V75 a été tapé pendant P02 | Lance P11 : c'est le signal de décollage de secours. |
| Pendant la montée | V06 N62 : vitesse inertielle (VI) en R1 en ft/s, vitesse de variation de l'altitude (HDOT) en R2 en ft/s, altitude (H) en R3 en milles marins | Comparer avec les valeurs de la fiche de montée (Launch Phase Cue Card) | Mise à jour toutes les 2 s après le cycle AVERAGEG, à travers les trois étages. |
| Après l'arrêt du S-IVB | | V37 E 00 E (ou autre programme) | P11 se termine. AVERAGEG continue jusqu'à la sélection du nouveau mode. |

*Remarques :*
- Le tutoriel et la fiche COLOSSUS donnent l'affichage V16 N62 en vitesse orbitale (m/s), vitesse verticale (m/s) et altitude (km). Le guide donne V06 N62 en ft/s et milles marins. Les unités du simulateur diffèrent de celles du guide E-2448 ; à confirmer pour chaque version.
- Le guide parle de V06 N62 pendant P11, alors que le tutoriel parle de V16 N62 (affichage dynamique). Les deux sont possibles ; le guide précise que l'affichage se rafraîchit toutes les 2 s.
- V16 N62 E permet de revenir à cet affichage si l'équipage a demandé autre chose.

## Les sous-programmes de P11

- **Heure (Time).** Entré dans les 0,5 s suivant le signal de décollage, il lit l'heure réelle du décollage, met l'horloge à zéro et prépare les autres sous-programmes.
- **État (State).** Exécuté juste après, il calcule le vecteur d'état du CMC et la REFSMMAT, en moins d'une seconde. Il n'a pas d'affichage visible.
- **Erreur d'attitude (Attitude Error).** Il calcule et transmet aux aiguilles du FDAI l'écart entre le profil d'attitude nominal de la Saturn, calculé à partir de coefficients de polynôme chargés au sol, et le profil réel mesuré par l'IMU du CM. Il est cyclé environ toutes les 0,5 s. Le polynôme de tangage définit la bascule de l'axe longitudinal par rapport à la verticale locale du pas de tir. Une fois le programme de tangage terminé, les angles de cardan voulus restent constants. Le sous-programme a deux modes : affichage seul (les aiguilles), ou prise de contrôle de la Saturn (tension continue des ICDU envoyée à l'IU pour commander l'attitude de l'ensemble du véhicule). En prise de contrôle, les aiguilles du FDAI portent un biais constant calculé au moment de la prise.
- **Affichage (Display).** Il calcule la vitesse inertielle, la vitesse de variation de l'altitude et l'altitude au-dessus du rayon du pas de tir, et met à jour V06 N62 toutes les 2 s.

En vol nominal, après la séparation de la tour de sauvetage, l'équipage voit l'aiguille de tangage saturer progressivement. Les aiguilles de lacet et de roulis restent proches de zéro.

## Prise de contrôle de la Saturn

Pendant P11, l'équipage surveille les voyants LV RATE et LV GUID. Si les deux s'allument, ou si LV GUID s'allume seul, l'IU de la Saturn a signalé la défaillance de sa plateforme inertielle au vaisseau. L'équipage met alors l'interrupteur LAUNCH VEHICLE GUIDANCE sur CMC, et le CMC prend le contrôle automatique du lanceur.

| Étage | Contrôle automatique par le CMC |
|---|---|
| S-IC | Guidage par polynôme |
| S-II et S-IVB | Seulement des ordres de maintien d'attitude |

Le contrôle manuel (fonction « stick ») est possible sur les trois étages, avec le RHC qui envoie les ordres à l'IU. Pour accélérer la prise de contrôle manuelle, on charge à l'avance R1 de N46 avec le code de configuration DAP 3, par R03, normalement avant le décollage. Pour commencer :

1. vérifier que l'interrupteur LAUNCH VEHICLE GUIDANCE est sur CMC ;
2. taper V46 E sur le DSKY pour activer le DAP ;
3. donner les ordres au lanceur avec le RHC.

V46 pendant le S-IC arrête le guidage par polynôme et laisse les ordres du RHC piloter la Saturn. Pendant le S-II et le S-IVB, il arrête le sous-programme d'erreur d'attitude et ne laisse que les ordres de l'équipage.

Dans le simulateur, V46 E fait basculer le pilote automatique pendant le lancement. Pour savoir si l'on est en manuel, on essaie les touches du pavé numérique : le tangage et le lacet deviennent actifs.

*Remarques :*
- Le texte extrait est abîmé à cet endroit ; le nom exact des voyants (LV RATE, LV GUID) et celui de l'interrupteur sont lus d'après la forme des mots. À confirmer sur les pages en image.
- Le guide ne dit pas explicitement que la prise de contrôle manuelle est précédée de l'activation de V46 par R03 : il dit que le code 3 doit être chargé avant le décollage pour accélérer l'opération.

## Routine R30 pendant P11

L'équipage peut appeler la routine R30 avec V82 E pendant P11. Elle calcule l'altitude d'apogée, l'altitude de périgée et le temps de chute libre, et les affiche par V16 N44. Si l'altitude du périgée dépasse 300 000 ft (environ 92 km), R30 met le temps de chute libre à −59 min 59 s et calcule le temps depuis le périgée.

| Affichage | Contenu | Comment l'obtenir |
|---|---|---|
| V16 N44 | R1 apogée, R2 périgée, R3 temps de chute libre | V82 E |
| V16 N32 | Temps depuis le périgée : R1 heures, R2 minutes, R3 secondes | N32 E |
| V16 N50 | R1 erreur de point d'amerrissage (SPLERROR, indication approximative de l'écart au point visé), R2 périgée, R3 temps de chute libre | N50 E |

Les calculs sont mis à jour toutes les 2 s environ si AVERAGEG tourne quand R30 est appelé. L'équipage tape PRO pour revenir à l'affichage N62 de P11.

*Remarques :*
- Le tutoriel donne pour V16 N44 l'apogée en km × 10 : le guide, en milles marins. À concilier.
- Le tutoriel ajoute que le seuil de 300 000 ft correspond à une altitude à partir de laquelle l'échauffement cinétique devient significatif, et que la fonction est utile pour planifier un abandon au lancement.

## Alarmes et redémarrage

- Le guide indique qu'aucune alarme de programme n'est associée à P11.
- P11 est protégé contre les redémarrages.

## Programmes et routines liés

- **P02 :** sélectionne P11 automatiquement au décollage.
- **P00 :** sélectionné après l'arrêt du S-IVB pour sortir de P11.
- **P15 :** surveille ensuite l'injection translunaire.
- **R30 :** paramètres orbitaux.
- **R03 :** configuration du DAP, avant le décollage.
- **V75, V46, V82 :** verbes de secours, de contrôle et d'affichage.
