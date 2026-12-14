# Project Apollo MFD (NASSP)

Notes sur le MFD (*Multi-Function Display*) ajouté à Orbiter par NASSP. Ce n'est pas un instrument d'Apollo : il donne accès à des informations et à des commandes du simulateur qui n'existent pas dans le vaisseau réel. Sources : page du wiki NASSP « ProjectApolloMFD » (nassp.space), tutoriels CSM 1 et 2, checklists SERVITUDES, TECHNOLOGIE_1.

## À quoi sert ce MFD

Le wiki le décrit comme un outil qui fournit des informations de mission inaccessibles autrement dans la simulation. Le tutoriel CSM 2 rappelle que les MFD d'Orbiter vont contre l'esprit « Apollo pur et dur » de NASSP : ils servent d'aide à l'apprentissage et de moyen de contrôle, pas de moyen de piloter. Le temps de mission (GET) est affiché en haut de l'écran en permanence.

## Utilisation

- Sur le tableau 2 du CSM, deux écrans accueillent les MFD. On clique sur SEL puis on choisit Project Apollo MFD dans la liste, comme pour tout MFD d'Orbiter. Les deux écrans peuvent l'afficher en même temps, avec des pages différentes.
- Les boutons sont les touches du bord de l'écran, cliquées à la souris. Leurs libellés changent selon la page affichée.
- Le menu principal donne accès aux pages. BCK revient au menu principal et vide l'affichage.
- Pour CRW, PRM et les boutons qui demandent une valeur, un clic ouvre une petite fenêtre de saisie où l'on tape le nombre (les tutoriels parlent de « fenêtre de saisie contextuelle »).
- Les tutoriels n'expliquent pas plus la prise en main. Cette section vient de leurs exemples, pas d'un mode d'emploi officiel.

## Pages et boutons

Liste de boutons relevée par l'utilisateur sur son installation, complétée par le wiki et les tutoriels. Les descriptions marquées « ? » ne sont pas confirmées.

### GNC (Guidance, Navigation and Control)

Affiche vitesse, vitesse verticale, altitude, apogée, périgée, inclinaison, latitude et longitude (wiki).

| Bouton | Rôle |
|---|---|
| BCK | Retour au menu principal |
| EMS | Enregistre le défilé de l'EMS (Save EMS scroll) |
| DMP | Vidage de la mémoire de l'ordinateur virtuel (Virtual AGC core dump), dans un fichier du répertoire d'Orbiter nommé d'après le CMC ou le LGC, qui écrase le précédent (wiki) |
| TLO | Change l'heure de lancement de la fusée Saturn (Change Saturn launch time) |

### ECS (Environment Control System)

CSM : état de l'équipage, circuits de glycol, état du tuyau d'oxygène. LM : s'ajoutent le commandant et le pilote du LM, en cabine, en combinaison ou avec le PLSS (wiki).

| Bouton | Rôle |
|---|---|
| BCK | Retour au menu principal |
| CRW | Nombre d'équipiers dans la cabine, de 0 à 3. Ne déplace pas les équipiers du LM : il faut d'abord les amener dans la cabine |
| CDR | Position du commandant |
| LMP | Position du pilote du LM |
| EVA | Démarre une sortie extravéhiculaire, écoutille avant ouverte, un astronaute à la fois |
| HOS | Raccorde le tuyau d'oxygène du CSM au LM |
| JET | Largage de matériel du LM (Jettison LM equipment) |
| HMT | Deux boutons « HMT » signalés pour le LM seulement, avec le mot « gloves » : rôle non confirmé |
| DBG | Débogage de l'ECS (ECS debug) |
| PRIM, SEC | Charge thermique des circuits de glycol primaire et secondaire, de −3000 à 3000 W (wiki ; PRM dans les tutoriels) |

### IU (Instrument Unit)

Envoi de commandes à l'unité d'instruments de la fusée Saturn (liaison montante).

| Bouton | Rôle |
|---|---|
| BCK | Retour au menu principal |
| SRC | Change la source (le vaisseau qui envoie) |
| TYP | Type de liaison montante vers l'IU |
| IN1, IN2, IN3, IN4 | Données d'entrée 1 à 4 : leur signification dépend du type choisi |
| UPL | Envoie la liaison montante vers l'IU |

Types de liaison montante (wiki) : sélecteur de commutation, mise à jour des bases de temps, abandon du LM (Apollo 5), TD&E, manœuvre de redémarrage (Apollo 9), base de temps 8, manœuvre évasive du S-IVB, manœuvre de communications, impact lunaire du S-IVB, levée de l'inhibition n° 4 (Apollo 9). Selon le wiki, le sélecteur de commutation utilise STA (étage) et CHA (commande), la mise à jour des bases de temps utilise TIM (décalage), l'impact lunaire utilise TIG, BT, PIT et YAW : ce sont probablement les noms que prennent IN1 à IN4 selon le type (déduction, non confirmée).

### TELE (télémesure et liaison montante vers l'ordinateur)

| Bouton | Rôle |
|---|---|
| BCK | Retour au menu principal |
| SV | Mise à jour du vecteur d'état (appuyer deux fois pour lancer l'envoi, d'après le wiki) |
| SRC | Change la source |
| REF | Change le corps de référence (Terre ou Lune) |
| SLT | Emplacement du vecteur d'état |
| CLK | Mise à jour de l'horloge de l'ordinateur |
| AEAA | Armement du moteur d'ascension du LM (Ascent Engine Arming ; le « ? » est de l'utilisateur) |
| SAB | Abandon suborbital de Sunburst (Apollo 5) |
| COI | Abandon par insertion en orbite de secours de Sunburst (Apollo 5) |

### LGC (données d'initialisation du LGC en configuration arrimée)

TEPHEM du CMC, attitudes de l'IMU du CSM et alignement correspondant du LM arrimé (wiki).

| Bouton | Rôle |
|---|---|
| BCK | Retour au menu principal |
| V47 | Appuie sur ENTR sur le DSKY et sur le DEDA (initialisation de l'horloge du système de secours AGS selon le wiki ; « ? » chez l'utilisateur) |
| ENT | Appuie sur ENTR sur le DSKY du CSM et du LM |
| PRO | Appuie sur PRO sur le DSKY du CSM et du LM |
| V42 | Calcule les angles pour l'alignement fin du verbe 42 (« V2 angles » dans la liste de l'utilisateur) |
| REF | Référence LVLH, pour le rendez-vous d'Apollo 9 (wiki) |

Le wiki décrit aussi une procédure V06 N65 qui compare les horloges du CMC et du LGC, déclenchée avec ENT.

### FAIL (simulation de pannes)

Deux pages. Page 1 : pannes du séquenceur SECS. Page 2 : pannes des moteurs des étages S-IB/S-IC et S-II, de la référence de l'IU et de la séparation de l'interétage du S-II (wiki).

| Bouton | Rôle |
|---|---|
| SET | Déclenche la panne choisie |
| RES | Supprime la panne choisie |
| CLR | Supprime toutes les pannes |
| RAN | Génère des pannes aléatoires |
| PAG | Passe d'une page à l'autre |
| SEQ | Sélection des pannes du séquenceur SECS (wiki) |
| BCK | Retour au menu principal |

### SL et DBG (menu principal)

| Bouton | Rôle |
|---|---|
| SL | Page Skylab : inutile si vous ne simulez pas Skylab |
| DBG | Réglages de débogage |

### Boutons des anciens tutoriels

BCK (vider l'affichage), IMF > REQ (équivalences de ∆V en ft/s), TEL > P30 (envoi des données de manœuvre), PRM (charge thermique), KLR (kill rotation), CRW.

## Utilisations relevées dans les documents

**Équipage (CRW).** Le bouton CRW change le nombre d'équipiers dans la cabine. Le wiki précise qu'il ne fait que cela : pour sortir le commandant ou le pilote du LM, il faut d'abord les amener dans la cabine, puis les déplacer. Les tutoriels s'en servent pour simuler les passages CSM/LM : on indique 1 dans la fenêtre de saisie quand les deux équipiers passent dans le LM, 3 quand ils reviennent. SERVITUDES le place dans les procédures de libération et de récupération du LM, avec l'inverseur TUNNEL sur LIGHT pendant le passage. Il permet aussi de vérifier qu'un seul pilote reste à bord (« Crew number : 1 »).

**État de l'équipage (ECS).** NASSP considère que l'équipage respire l'air de la cabine ou non selon l'écoutille et la position de l'équipage. Le tutoriel raconte qu'avec l'écoutille ouverte l'équipage ne consomme pas les ressources du vaisseau, puis qu'à GET −2 h 40 il est supposé à bord et que le MFD le signale. Si la climatisation n'est pas bien réglée, le CO2 monte lentement : le tutoriel conseille de garder la page ECS affichée ou de surveiller l'indicateur de pression partielle de CO2.

**Mort de l'équipage.** Le tutoriel (expérience de la température de cabine) montre la séquence : état OK, puis des télémesures biologiques qui passent de A à B, CRITICAL, puis DEAD (plus de 12 heures de simulation séparent CRITICAL de DEAD dans son exemple). Il avertit que l'état de l'équipage n'est plus visible si on quitte le MFD, et que les indices de température ne montent pas en vue extérieure. En cas d'accélération temporelle forte, le drame arrive brutalement. Une fois DEAD affiché, le vaisseau reste pilotable, ce qui permet d'examiner l'origine du problème.

**Charge thermique (PRM, PRIM/SEC).** Pour tester les circuits de glycol, SERVITUDES et le tutoriel imposent une charge thermique : −2400 pour le minimum, 3000 pour le maximum, 0 pour revenir à une production normale de chaleur. Le wiki donne l'étendue −3000 à 3000 W. Le tutoriel donne une valeur totale proche de 2420 W pour le refroidissement. Voir ECS.md.

**Kill rotation (KLR).** Le bouton KLR annule la rotation du vaisseau. Les tutoriels le présentent comme une méthode « Orbiter » pour figer le vaisseau, utile pour s'entraîner, pour observer la Lune sans que le vaisseau tourne, ou pour arrêter une rotation parasite (par exemple après la vidange des réservoirs du RCS). Il ne figure pas dans le résumé du wiki que j'ai pu consulter.

**Mise à jour de l'ordinateur (TEL, P30).** SERVITUDES utilise un bouton P30 de la page TEL pour envoyer les données d'une manœuvre, puis attendre la fin du transfert (le voyant de liaison montante s'éteint) et vérifier l'affichage DISCONNECTED. La mise à jour automatique du vecteur d'état est un autre usage de la page, cité en renvoi dans les mêmes procédures. Le wiki décrit pour cela le bouton SV, à presser deux fois.

**Équivalences de ∆V (IMF > REQ).** SERVITUDES indique BCK > IMF > REQ pour obtenir les valeurs de ∆V en pieds par seconde sur les trois axes. Cette page n'apparaît pas dans le résumé du wiki.

**Deux MFD côte à côte.** Quand les deux MFD sont tous les deux sur Project Apollo MFD avec des pages différentes, le tutoriel signale que quitter le tableau 2 et y revenir impose à l'écran de gauche la page affichée à droite. Le bouton BCK sert à purger l'affichage et à ne garder que le temps de mission.

## Précautions

- Éviter de passer dans le LM quand le MFD est actif : le tutoriel CSM 1 parle d'un plantage assuré dans la version qu'il utilise. À vérifier avec la version actuelle.
- Les tutoriels sont écrits pour des versions plus anciennes de NASSP : les noms de pages (BCK, IMF, REQ, TEL) diffèrent de ceux du wiki (GNC, ECS, IU, TELE, LGC, FAIL).

*Remarques :*
- Le rôle des deux boutons HMT (« gloves », LM seulement), de CDR, LMP, JET, DBG et TLO vient de la liste de l'utilisateur : je n'ai pas de description plus détaillée.
- Dans la version décrite par le wiki, on accède à la page GNC par le menu principal ; chez l'utilisateur, BCK de GNC ramène à ce menu.
- Les noms des boutons des tutoriels (BCK, IMF, REQ, TEL, P30, KLR, PRM) n'apparaissent pas dans le résumé du wiki que j'ai consulté : je ne sais pas s'ils ont changé de nom ou disparu dans la version actuelle de NASSP.
- Le résumé du wiki que j'ai lu est lui-même abrégé : il ne détaille pas toutes les options de IU, TELE et LGC, ni les pages éventuelles du LM.
- Le contenu exact de la liaison « P30 » (quelles données sont envoyées) n'est pas précisé dans SERVITUDES.
- Je n'ai pas trouvé de documentation officielle plus détaillée dans les documents fournis.
