# C&WS, Caution & Warning System

## Rôle

Le C&WS surveille les paramètres critiques du module de commande et du module de service. Quand une valeur sort de sa plage, il allume un voyant précis et déclenche le MASTER ALARM, qui émet aussi une alarme sonore dans les casques. Le voyant reste allumé tant que l'anomalie persiste, ce qui permet à l'équipage d'identifier la panne sans le bruit de l'alarme.

## Commutateurs

Les quatre commutateurs CAUTION/WARNING sont sur le panneau 2 (centre supérieur de la console, sous le chronomètre de mission), de gauche à droite.

- **Commutateur 1, mode (NORM / BOOST / ACK)**
  - NORM : fonctionnement normal, utilisé pendant la majeure partie de la mission.
  - BOOST : désactive le bouton MASTER ALARM de gauche (panneau 1) pendant le décollage, pour qu'on ne le confonde pas avec le voyant ABORT tout proche.
  - ACK : inhibe les voyants d'état pour éviter l'éblouissement dans la cabine ; les alarmes restent signalées par les boutons MASTER ALARM.
- **Commutateur 2, surveillance (CSM / CM)**
  - CSM : surveille le module de commande et le module de service.
  - CM : après la séparation, ne surveille que le module de commande.
- **Commutateur 3, alimentation (POWER 1 / 2, centre pour couper)** : choisit l'une des deux alimentations redondantes du système (voir la section Alimentation). La position centrale coupe toute l'alimentation. Au pré-lancement, on passe d'abord sur la source 2, puis sur la source 1 ; le manuel SC012 désigne ce commutateur CAUT/WARN POWER, sur le MDC-25.
- **Commutateur 4, test des voyants (LAMP TEST 1 / 2, à rappel)** : la position 1 allume les 14 voyants de gauche et le bouton MASTER ALARM du panneau 1 ; la position 2 allume les 20 voyants de droite et le bouton du panneau 3.

## Disjoncteurs

- **Panneau 5, groupe INSTRUMENTS** : deux disjoncteurs C/W, MNA et MNB, qui alimentent le système depuis les bus principaux A et B.

## Alimentation et redondances

Le C&WS ne reçoit que du courant continu 28 volts. Le manuel d'exploitation du module de commande (SM2A-03-SC012) précise la source selon la phase de mission : avant la séparation CSM/CM, c'est la pile à combustible du module de service ; après la séparation, ce sont les batteries du module de commande.

- **Deux alimentations redondantes :** l'unité de détection contient deux alimentations qui fournissent des tensions régulées de +12 V et -12 V. Le commutateur CAUT/WARN POWER, sur le MDC-25, choisit celle qui est en service. La position centrale OFF coupe toute l'alimentation.
- **Consommation :** 7,5 W pour l'unité de détection au repos.
- **Défaut d'alimentation :** si l'alimentation en service tombe, le voyant CAUT/WARN FAIL s'allume et l'alarme maître s'active, mais la tonalité n'est pas émise. L'équipage sélectionne alors l'alimentation redondante, ce qui éteint CAUT/WARN FAIL, puis réarme l'alarme maître.
- **Passage d'une alimentation à l'autre :** la commutation fait s'allumer CAUT/WARN FAIL à la position OFF, puis l'éteint à la position atteinte. Passer par OFF active l'alarme maître et exige un acquittement.

*Remarques :*
- Le manuel ne donne pas de source « normale » entre les deux alimentations. La règle de pré-lancement « POWER sur 2 puis 1 » reste une procédure de test, et ne dit pas quelle alimentation est la principale.
- Les procédures de pré-lancement donnent deux disjoncteurs C/W, MNA et MNB, sur le panneau 5. Le manuel SC012 désigne les éléments par leur numéro MDC et ne mentionne pas le panneau 5 ; le lien reste à confirmer.
- Le disjoncteur C/W du panneau 229 n'est pas retenu, comme indiqué plus haut.

## Voyants et boutons MASTER ALARM

Le tableau d'alarme regroupe **34 voyants** : 14 à gauche et 20 à droite (d'après la feuille de vérification et la procédure de test). Les seuils ci-dessous sont ceux de la procédure d'urgence.

**Tableau de gauche**
- **BMAG 1 TEMP / BMAG 2 TEMP** : température anormale d'un gyroscope BMAG.
- **PITCH GMBL et YAW GMBL** : cardans du SPS (surintensité, d'après la documentation de l'alarme).
- **CM RCS 1 / CM RCS 2** : pression anormale dans les réservoirs d'ergols du module de commande.
- **SM RCS A, B, C, D** : pression hors de 145 à 215 psia dans un groupe de propulseurs.
- **ISS** : problème sur la centrale inertielle (ISS, Inertial SubSystem). Les causes listées dans les codes d'erreur de l'ordinateur sont une défaillance des capteurs PIPA, de l'unité ICDU ou de l'IMU elle-même.
- **CMC** : problème sur l'ordinateur de bord, ou ordinateur hors tension.
- **C/W** : alimentation du système d'alarme coupée.
- **O2 FLOW HI** : débit total d'oxygène de l'ECS à 1 lb/h ou plus pendant plus de 16,5 s.
- **CRYO PRESS, CO2 PP HI, GLYCOL TEMP LOW, SPS FLANGE TEMP HI, HI GAIN ANT SCAN LIMIT** : ces voyants sont cités dans les notes d'origine ; leurs seuils ne figurent pas dans les extraits de manuel consultés.

**Tableau de droite**
- **SPS PRESS** : hélium ou ergols hors de 157 à 200 psia.
- **FC 1 / FC 2 / FC 3** : pile à combustible hors plage. Débit H2 au-delà de 0,171 lb/h, débit O2 au-delà de 1,276 lb/h, température de paroi hors de 360 à 475 °F, température du condenseur hors de 150 à 175 °F.
- **FC TEMP LOW** : radiateur de pile à moins de -30 °F.
- **FC BUS DISCONNECT** : courant continu de pile au-delà de 75 A, ou courant inverse supérieur à 4 A pendant 1 à 4 s.
- **INV 1 / INV 2 / INV 3 TEMP HI** : onduleur au-dessus de 190 °F.
- **AC BUS 1 / AC BUS 2** : tension alternative hors de 95 ± 3 V à 130 ± 2 V.
- **AC BUS 1 / AC BUS 2 OVERLOAD** : surcharge de l'onduleur, 27 à 30 A pendant 10 à 20 s.
- **MN BUS A / MN BUS B UNDERVOLT** : sous-tension sur le bus principal continu.
- **CREW ALERT** : danger pour l'équipage (d'après la procédure d'urgence : pH élevé sur le tableau 3). Voir la remarque ci-dessous.
- **C/W** (rouge) : tension du système d'alarme hors tolérance.
- **SUIT COMPRESSOR** : pression différentielle trop faible au niveau du compresseur des combinaisons.

## Fonctionnement

- **Acquittement** : appuyer sur un MASTER ALARM éteint les voyants et coupe le signal sonore dans les casques. Le voyant de la panne reste allumé tant qu'elle persiste.
- **Alarme sonore** : chaque astronaute peut la couper dans son casque avec l'interrupteur POWER de son panneau audio (9 pour le commandant, 10 pour le pilote du CM, 6 pour le pilote du LM). Les positions sont AUDIO/TONE (tonalité d'alarme audible), AUDIO (voix seules) et OFF.
- **Volume** : la molette MASTER VOLUME règle les voix (intercom et radio). Le niveau de la tonalité d'alarme est préréglé et n'est pas modifiable.

## Remarques et points à confirmer

- **Nombre de voyants** : les notes d'origine indiquent 37 voyants (32 jaunes, 5 rouges). Les procédures de test et les feuilles de vérification donnent 34 (14 et 20). Je retiens 34.
- **Désignation des panneaux** : les manuels disent « panneau 2 », « panneau 1 », « panneau 3 » et « panneau 122 ». Les suffixes « 2A », « 1A » et « 3B » des notes ne figurent pas dans ces documents.
- **Couleurs** : les manuels ne précisent pas la couleur de chaque voyant. Les mentions « jaune » et « rouge » des notes d'origine sont à vérifier.
- **Panneau 229** : écarté. Le disjoncteur C/W de ce panneau n'apparaît pas dans les manuels.
- **CREW ALERT** : les notes disent qu'elle est déclenchée par le sol, et qu'on ne peut l'éteindre que depuis le sol. La procédure d'urgence la décrit comme un danger pour l'équipage (pH élevé sur le tableau 3). Ces deux lectures ne coïncident pas ; il faut trancher avant de publier.
- **Audio** : les positions AUDIO et AUDIO CONTROL BACKUP n'ont pas été vérifiées dans les manuels. La phrase « il y a de grandes chances que ce ne soit pas simulé » a été retirée : elle n'est pas étayée.
- **Notes d'origine** : la phrase « Veux-tu savoir comment est configurée l'alarme sonore… » est une réponse de chat collée par erreur ; elle est retirée.
- **Lien entre sources et bus** : le schéma du manuel SC012 relie l'une des alimentations du C&WS au bus MN A. L'autre n'est pas identifiée dans le texte extrait. Les disjoncteurs C/W MNA et MNB du panneau 5 restent à relier à POWER 1 et POWER 2.
- **Alimentation du module lunaire** : l'introduction d'origine dit que le système surveille aussi le module lunaire. Les extraits consultés ne décrivent que le CM et le SM. Je l'ai retiré.
