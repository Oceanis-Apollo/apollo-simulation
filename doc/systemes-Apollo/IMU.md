# IMU, Inertial Measurement Unit

L'IMU est la plateforme gyroscopique qui mesure l'orientation du vaisseau par rapport à un repère fixe dans l'espace, la REFSMMAT. Elle fait partie du sous-système inertiel (ISS, Inertial SubSystem). Le CMC lit les angles de ses cardans et en tire la navigation et le guidage ; les FDAI affichent l'attitude à l'équipage.

## Rôle

La plateforme est suspendue par trois cardans, dont les angles sont lus par le CMC. Ces angles s'affichent avec V16 N20. Pour rester fixe dans l'espace, la plateforme doit être alignée sur des repères stellaires, ce qui se fait avec le sextant, le télescope (SCT) ou le viseur COAS : P51 détermine son orientation, P52 la réaligne, et P53 et P54 sont leurs versions de secours avec le COAS (fiches P51 à P54). Après trois ou quatre heures sans réalignement, la dérive normale des gyroscopes écarte la plateforme de la REFSMMAT stockée d'environ 0,03° par axe (fiche P52).

Un cardan ne doit pas aligner son axe avec un autre : la plateforme se bloque alors, c'est le « gimbal lock ». Le DSKY signale un angle de cardan moyen supérieur à 70 degrés par le voyant GIMBAL LOCK. Le guide place le blocage proprement dit à 85° : au-delà, le CMC commande automatiquement un alignement grossier pour éviter l'oscillation des cardans (fiches P51 et P52). Les manuels de tutoriel insistent sur ce risque pendant les manœuvres, et le FDAI affiche une zone rouge à éviter.

## Alimentation de l'IMU et redondances

L'IMU reçoit son énergie par deux voies, et deux disjoncteurs alimentent la centrale.

- **Voie continue :** cb IMU MNA et cb IMU MNB, sur le panneau 5 (Guidance/Navigation). Chaque disjoncteur prend le courant sur un bus principal, MAIN BUS A pour MNA et MAIN BUS B pour MNB. Les chauffages de la plateforme sont sur les mêmes bus, avec cb IMU HTR MNA et MNB.
- **Commutateur G/N POWER (AC1) :** les procédures placent le commutateur G/N POWER du panneau 5 sur AC1. D'après le manuel Block II, il envoie le courant alternatif AC1 ou AC2 à la PSA, où il alimente le variateur d'éclairage (voyant d'alarme et voyant STAR ACQUIRED du panneau 122, affichage TPAC, réticules des optiques) : il n'alimente pas la centrale elle-même (voir CMC.md). AC1 est le bus alternatif n°1, alimenté par un onduleur branché sur MAIN BUS A ou B.

Le commutateur G/N POWER du panneau 100 active la centrale : il doit être sur IMU et sécurisé pour que l'IMU fonctionne. Sa position OPTICS alimente les optiques à la place.

Mise en service (selon les procédures) : le commutateur G/N POWER du panneau 5 sur AC1, les deux disjoncteurs IMU armés sur le panneau 5, puis le commutateur du panneau 100 sur IMU et sécurisé. Selon le manuel Block II, ce commutateur du panneau 100 fournit le courant continu à la PSA pour l'ISS, les optiques et les alimentations des CDU ; le disjoncteur IMU HTR alimente le réglage de température de l'ISS.

Mise hors service : le commutateur du panneau 100 sur OFF et sécurisé, puis les deux disjoncteurs IMU coupés sur le panneau 5.

### Redondances prévues

- **Deux bus continus :** MAIN BUS A et MAIN BUS B sont présentés comme interchangeables. Chaque disjoncteur IMU est sur l'un des deux bus, ce qui permet de continuer si l'un tombe.
- **Deux disjoncteurs :** les deux cb IMU sont armés ensemble et coupés ensemble. Lors de la reprise après erreur 210, on coupe et réarme les deux.
- **Source alternative :** non établie. Le manuel Block II décrit le courant continu comme alimentation de l'ISS par la PSA ; AC1 sur G/N POWER sert au variateur d'éclairage, pas à la centrale.
- **Référence de secours :** les BMAG sont des gyroscopes fixés au corps du vaisseau, alimentés par les bus AC1 et AC2 (SIG COND/DRIVER BIAS POWER et BMAG PWR, panneau 7). Ils assurent l'affichage d'attitude du FDAI n°2 si l'IMU n'est plus utilisable.

*Remarques :*
- Les extraits ne décrivent pas de bascule automatique entre MNA et MNB. La redondance est donc manuelle dans les procédures, à confirmer.
- Seule l'alimentation AC1 est indiquée pour l'IMU ; je n'ai pas trouvé AC2 pour la centrale elle-même.

## Consommation et conditions d'emploi

Le manuel SC012 donne les consommations suivantes. Les disjoncteurs cités sont ceux du manuel, dont le numéro de panneau n'est pas précisé dans les extraits.

- **En fonctionnement :** 325 W (disjoncteurs 58 et 59).
- **En veille :** 61,7 W (disjoncteurs 60 et 61).
- **Minimum :** 76,7 W quand l'AGC et l'IMU sont tous deux en veille.

Conditions d'emploi :
- L'AGC doit être sous tension avant d'enclencher les disjoncteurs IMU, et être en fonctionnement ou en veille avant de mettre l'IMU en veille.
- Après enclenchement, attendre 15 secondes que les boucles de stabilisation stabilisent la plateforme.
- Pour P51 et P52, le guide demande que l'IMU soit sous tension depuis environ 15 minutes (stabilisation des gyroscopes), et le système optique depuis environ 30 minutes. Sinon P51 donne l'alarme 00210 (fiches P51 et P52).
- L'IMU doit avoir fonctionné au moins une heure avant que ses données inertielles soient considérées valables.
- Températures : perte de calibrage au-dessous de 120 °F ou au-dessus de 140 °F ; dommages au-dessous de 40 °F ou au-dessus de 160 °F.
- Ne pas laisser l'angle du cardan médian atteindre 70 degrés. C'est la condition qui déclenche le voyant GIMBAL LOCK.
- Régulation thermique : le mode proportionnel est le mode principal, le mode auto-override bascule automatiquement vers le mode d'urgence en cas de défaut, et le commutateur IMU TEMP MODE choisit le mode. Le manuel précise qu'en mode d'urgence l'astronaute ne reçoit pas d'alarme.

*Remarques :*
- Le rôle de G/N POWER sur AC1 est tranché par le manuel Block II : variateur d'éclairage de la PSA, en accord avec CMC.md.
- Le manuel ne dit pas quel panneau porte les disjoncteurs 58 à 61. Le lien avec les disjoncteurs IMU MNA et MNB du panneau 5 reste à établir.

## Programmes et verbes

| Programme ou verbe | Rôle | Fiche |
|---|---|---|
| P01 | Initialisation avant le lancement : alignement grossier de la plateforme sur l'orientation de lancement, défini par l'azimut de lancement ; P02 suit automatiquement | P01 |
| P02 | Nivellement (640 s), puis gyrocompassage jusqu'au décollage ; V16 N20 contrôle les angles de cardan | P02 |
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

Le détail des séquences de touches et des alarmes est dans les fiches de programmes et de verbes citées.

## Voyants et alarmes

- **NO ATT :** le sous-système inertiel ne peut pas fournir de référence d'attitude. Il s'allume à la mise sous tension, pendant l'alignement grossier de P01 (il s'éteint quand la plateforme est stabilisée), et après un V41 N20. V40 et V42 l'éteignent. Après une alarme 00210 au pré-lancement, la procédure de reprise l'éteint avec IMU CAGE (fiches P01 et V-IMU-et-optiques). RSET n'est pas indiqué pour l'éteindre.
- **TEMP :** la température du sous-système inertiel dépasse les normes.
- **GIMBAL LOCK :** l'angle de cardan moyen dépasse 70 degrés. Le guide place le blocage à 85° : à ce stade le CMC commande un alignement grossier automatique.
- **ISS (procédure des Urgences) :** problème sur la centrale, qu'il soit thermique ou dû au blocage des cardans. La procédure ajoute que le commutateur G/N POWER du panneau 100 n'est pas sur IMU après son RESET.

## Procédures de secours et erreurs

- Erreur 210 au pré-lancement : les disjoncteurs IMU MNA et MNB du panneau 5 sont coupés puis réarmés, après RSET sur le DSKY.
- Procédure des Urgences : l'IMU est limitée à 2 h 30 par surchauffe, et une coupure de l'IMU et du CMC est prévue dans la même série de procédures.

*Remarques :*
- Les manuels n'indiquent pas de disjoncteur IMU sur un autre panneau que le panneau 5 ; je n'ai pas trouvé de trace de la note « panneau 229 » pour l'IMU.
- La limite de 2 h 30 se trouve dans une procédure qui coupe aussi les pompes de glycol. Son rattachement exact à l'IMU reste à confirmer.
- Le sens exact de la coupure de l'IMU et du CMC dans les Urgences est à confirmer, car le contexte de la procédure n'est pas entièrement clair dans le texte extrait.
- Le rôle des BMAG (gyroscopes fixés au corps du vaisseau, alimentés sur le panneau 7) n'est pas traité ici ; il relève d'une autre fiche.
- Les séquences de P51 à P54, R02, R50 et R55 sont détaillées dans les fiches du dossier CMC-programmes.
- Le seuil de blocage à 70° (voyant) et celui de 85° (blocage, alignement grossier automatique) viennent de deux documents différents : manuel du module de commande et guide. Ils ne sont pas contradictoires selon la fiche P51, mais je n'ai pas pu le vérifier ailleurs.
