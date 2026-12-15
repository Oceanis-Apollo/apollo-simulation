# IMU, Inertial Measurement Unit

L'IMU est la plateforme gyroscopique qui mesure l'orientation du vaisseau par rapport à un repère fixe dans l'espace, la REFSMMAT. Elle fait partie du sous-système inertiel (ISS), qui désigne l'ensemble : la plateforme, son électronique et la partie du CDU qui en commande les modes. L'IMU est l'appareil ; l'ISS est le système complet dont il est le cœur. Le CMC lit les angles de ses trois cardans et en tire la navigation et le guidage ; les FDAI affichent l'attitude à l'équipage. Les angles de cardan s'affichent avec V16 N20.

Pour rester fixe dans l'espace, la plateforme doit être alignée sur des repères stellaires. Après trois ou quatre heures sans réalignement, la dérive normale des gyroscopes l'écarte de la REFSMMAT stockée d'environ 0,03° par axe (fiche P52).

## Où commande-t-on

![Panneau 100 (LEB)](img/imu-panneau100-leb.png)

*Panneau 100*

![Panneau 1](img/imu-cage-panneau1.png)

*Panneau 1*

| Commande | Panneau | Rôle |
|---|---|---|
| G/N PWR (AC1, OFF, AC2) | 5 | Envoie le courant alternatif AC1 ou AC2 à la PSA, où il alimente le variateur d'éclairage : voyant d'alarme et voyant STAR ACQUIRED du panneau 122, affichage TPAC, réticules des optiques. Il n'alimente pas la centrale elle-même. |
| cb G/N IMU MNA et MNB | 5 | Alimentation continue de l'IMU, MNA sur MAIN BUS A, MNB sur MAIN BUS B. On les arme et on les coupe ensemble. |
| cb G/N IMU HTR MNA et MNB | 5 | Alimentation du réglage de température de l'IMU. |
| G/N POWER IMU | 100 (LEB) | Fournit le courant continu à la PSA pour l'ISS et les alimentations des CDU. Il est sous capot : on le met sur IMU et on sécurise. |
| G/N POWER OPTICS | 100 (LEB) | Même chose pour les optiques. C'est un commutateur à part. |
| IMU CAGE | 1 (zone ENTRY) | Commutateur sous capot, à rappel. Mesure d'urgence, voir plus bas. |
| IMU TEMP MODE | non précisé dans mes sources | Choisit la régulation de température (voir « Température »). |
| BMAG POWER (1 et 2) | 7 | Alimente les gyroscopes fixés au corps du vaisseau. WARM UP alimente l'électronique et les chauffages, ON met les gyroscopes en fonctionnement. Ce sont eux qui assurent l'attitude du FDAI n°2 (fiche FDAI). |

## Utilisation pendant la mission

### Mise en service

1. **Allumer le CMC en premier** : l'AGC doit être sous tension avant l'enclenchement des disjoncteurs IMU.
2. G/N PWR sur AC1 (panneau 5).
3. Armer les deux disjoncteurs IMU MNA et MNB (panneau 5), et les deux IMU HTR si ce n'est pas fait.
4. G/N POWER IMU sur IMU et sécuriser (panneau 100).
5. **Attendre.** Au démarrage, l'IMU ramène ses cardans à zéro (alignement grossier). Pendant un délai de 90 secondes, les roues des gyroscopes atteignent leur vitesse et il n'y a pas de torquage des accéléromètres (manuel Block II). NO ATT est allumé pendant cette phase. Le manuel d'exploitation donne 15 secondes pour que les boucles de stabilisation stabilisent la plateforme.
6. Laisser fonctionner. L'IMU doit avoir fonctionné au moins une heure avant que ses données inertielles soient considérées valables. Pour P51 et P52, le guide demande l'IMU sous tension depuis environ 15 minutes (et les optiques depuis environ 30 minutes), sinon P51 donne l'alarme 00210.
7. P01 aligne la plateforme avant le lancement (V37 E 01 E), P02 prend ensuite le relais (nivellement, puis gyrocompassage).

### Pendant le vol

| Programme ou verbe | Rôle | Fiche |
|---|---|---|
| P51 | Détermine l'orientation de la plateforme par visée de deux étoiles (sextant ou télescope), après une mise sous tension ou une perte d'orientation | P51 |
| P52 | Réaligne la plateforme sur une orientation voulue, avec quatre options : préférée (00001), nominale (00002), REFSMMAT (00003), site d'atterrissage (00004) | P52 |
| P53, P54 | Mêmes fonctions que P51 et P52, avec le COAS quand le bouton MARK ou les optiques sont en panne | P53, P54 |
| R02 | Vérifie que l'IMU est en marche (alarme 00210) et orientée (alarme 00220) avant certains programmes | R02 |
| R50, R55 | Alignement grossier et alignement fin (torquage des gyros), appelés par P52 et P54 | R50, R55 |
| V40 N20 | Remise à zéro des compteurs CDU ; éteint NO ATT et passe l'ISS en alignement fin | V-IMU-et-optiques |
| V41 N20 | Alignement grossier sur des angles donnés (angles atteints à moins de 2°, sinon alarme 00211) ; NO ATT allumé | V-IMU-et-optiques |
| V42 | Alignement fin : torquage des gyros d'angles donnés (surtout essais au sol) | V-IMU-et-optiques |
| V43 | Charge les aiguilles d'erreur du FDAI (P00, IMU en alignement fin) | V-IMU-et-optiques |
| V16 N20 | Affichage des angles de cardan de l'IMU | Tutoriel CSM, Servitudes |

### Éviter le blocage des cardans

Quand deux axes de cardan s'alignent, la plateforme se bloque (« gimbal lock »). Le manuel d'exploitation demande de ne jamais laisser l'angle du cardan moyen atteindre 70°. Les seuils indiqués par les documents, dans l'ordre :

| Angle du cardan moyen | Ce qui se passe |
|---|---|
| 70° | Le voyant GIMBAL LOCK du DSKY s'allume. Une manœuvre automatique dont l'attitude visée dépasse 70° donne l'alarme 00401. |
| 75° | La zone rouge de la sphère du FDAI commence. En manœuvre automatique, le DAP des RCS arrête la manœuvre et tient l'attitude : on termine à la main avec le manche de rotation, en surveillant la sphère, puis on tape V58 E. |
| 85° | Le guide E-2448 dit que le CMC commande alors automatiquement un alignement grossier, pour éviter l'oscillation des cardans. |
| 90° | Fin des zones rouges de la sphère du FDAI. |

Pendant les manœuvres manuelles, on surveille donc la sphère du FDAI ou on affiche V16 N20 (angles de cardan).

### IMU CAGE (urgence)

Le commutateur IMU CAGE est une mesure de secours : il sert à récupérer une IMU qui « tourne dans tous les sens » en ramenant ses cardans à zéro, ou à établir une référence inertielle quand le CMC n'est pas actif. On le maintient fermé le temps que les cardans se stabilisent à zéro (5 secondes au plus). Le zéro s'observe sur le FDAI. En relâchant, l'ISS passe en mode référence inertielle. Pendant le cage, le CMC cesse toutes ses commandes à l'IMU.

À ne pas utiliser sans nécessité : les gyroscopes poussés contre leurs arrêts subissent des décalages de biais de plusieurs MERU (manuel Block II).

### Mise hors service

1. G/N POWER IMU sur OFF et sécuriser (panneau 100).
2. Couper les deux disjoncteurs IMU (panneau 5).

Le CMC doit être sous tension ou en veille avant de mettre l'IMU en veille.

### Consommation

Selon le manuel d'exploitation (SC012) : 325 W en fonctionnement (disjoncteurs 58 et 59), 61,7 W en veille (60 et 61), et 76,7 W minimum quand le CMC et l'IMU sont tous deux en veille. D'après le manuel Block II, les disjoncteurs IMU HTR alimentent la régulation de température ; je suppose donc que 58 et 59 sont les disjoncteurs IMU MNA et MNB, et 60 et 61 les IMU HTR, mais les manuels ne l'écrivent pas.

### Température

- **Limites :** perte de calibrage au-dessous de 120 °F ou au-dessus de 140 °F, dommages au-dessous de 40 °F ou au-dessus de 160 °F.
- **Régulation :** le mode proportionnel est le mode principal, il tient 135 °F à 0,5 °F près. Le mode auto-override bascule automatiquement vers le mode d'urgence (thermostat à mercure, à 3 °F près) si le mode proportionnel tombe en panne ; en mode proportionnel seul, la bascule se fait à la main. Le sélecteur IMU TEMP MODE choisit le mode. En régulation de secours, l'astronaute ne reçoit pas d'alarme de température.
- **Voyant TEMP du DSKY :** il s'allume quand la température de la plateforme sort de la plage 126,3 à 134,3 °F.
- La procédure des Urgences limite l'IMU à 2 h 30 par surchauffe (voir les remarques).

## Voyants et alarmes

| Signal | Il indique | Que faire |
|---|---|---|
| NO ATT (DSKY) | L'ISS ne peut pas servir de référence d'attitude : mise sous tension, alignement grossier (P01, V41 N20). | Attendre la fin de l'alignement. V40 et V42 l'éteignent. Après une alarme 00210 au pré-lancement, la procédure de reprise l'éteint avec IMU CAGE. RSET n'est pas indiqué pour l'éteindre. |
| TEMP (DSKY) | Température de la plateforme hors plage. | Voir « Température ». |
| GIMBAL LOCK (DSKY) | Cardan moyen au-delà de 70°. | Voir « Éviter le blocage des cardans ». |
| ISS (voyant rouge, tableau d'alarmes) | Défaut d'une des unités clés de l'ISS : IMU (erreur de servo supérieure à 2,9 mrad pendant 2 s sur un axe, alimentations de 3200 cps ou 800 sous 50 %), PIPA ou CDU (erreur fine supérieure à 1 V). | Voir la fiche C&WS. Les Urgences ajoutent de vérifier que le commutateur G/N POWER du panneau 100 n'est pas retombé hors de IMU après son RESET. |
| Alarme 00210 | L'IMU n'est pas en marche. | Au pré-lancement : RSET, couper puis réarmer les deux disjoncteurs IMU du panneau 5, et reprendre avec V37 E 01 E. |
| Alarme 00220 | L'IMU n'est pas orientée. | Aligner (P51 ou P52). |
| Alarme 00211 | Alignement grossier non atteint à moins de 2°. | Voir V41. |
| Alarme 00401 | Attitude visée au-delà de 70° de cardan moyen. | Voir « Éviter le blocage des cardans ». |

## Remarques

- **Alimentation :** les extraits ne décrivent pas de bascule automatique entre MNA et MNB ; la redondance est donc manuelle dans les procédures, à confirmer. Je n'ai pas trouvé d'alimentation AC2 pour la centrale elle-même.
- **BMAG :** les deux commutateurs BMAG POWER ont les positions OFF, WARM UP et ON (panneau 7).
- **Disjoncteurs 58 à 61 :** leur lien avec IMU MNA/MNB et IMU HTR est une supposition (voir « Consommation »).
- **Panneau 100 :** *Displays and Controls* et l'index du manuel Block II montrent deux commutateurs séparés, G/N POWER IMU (sous capot) et G/N POWER OPTICS. L'ancienne version de cette fiche parlait d'une position OPTICS du même commutateur : c'était inexact.
- **Panneau 229 :** les manuels n'indiquent pas de disjoncteur IMU ailleurs que sur le panneau 5, et je n'ai pas trouvé de trace de la note « panneau 229 ».
- **Délais de mise en service :** 15 secondes (manuel d'exploitation, boucles de stabilisation) et 90 secondes (manuel Block II, roues des gyroscopes et blocage des accéléromètres) ne se contredisent pas : le second est plus long.
- **Température :** le manuel Block II donne le voyant TEMP pour la plage 126,3 à 134,3 °F, mais le manuel d'exploitation règle le mode proportionnel à 135 °F. Je n'ai pas résolu cet écart. J'ignore où se trouve le commutateur IMU TEMP MODE.
- **Blocage à 75° ou 85° :** le DSKY du manuel PGNCS indique 75° pour le voyant GIMBAL LOCK, les autres documents 70°. Le guide E-2448 place le blocage à 85° ; les zones rouges du FDAI s'arrêtent à 90°. Je les ai rangés dans l'ordre, sans pouvoir les recouper davantage.
- **Urgences :** la limite de 2 h 30 se trouve dans une procédure qui coupe aussi les pompes de glycol. Son rattachement exact à l'IMU reste à confirmer, comme le sens exact de la coupure de l'IMU et du CMC dans cette série de procédures.
- **Panneau 100 de 1972 :** le dessin vient d'une édition de 1972 de *Displays and Controls*, postérieure à Apollo 8. Les commutateurs y sont ceux des derniers vaisseaux.
- Les séquences de P51 à P54, R02, R50 et R55 sont détaillées dans les fiches du dossier CMC-programmes.
