# P41, Reaction Control System (RCS) Maneuver

P41 gère une manœuvre aux moteurs de contrôle d'attitude (RCS), courte et contrôlée manuellement. Pendant la poussée, il tient à jour le vecteur d'état du CSM, contrôle l'attitude du vaisseau pour atteindre la vitesse voulue en fin de manœuvre et affiche l'avancement. Il utilise la routine AVERAGEG pour la mise à jour du vecteur d'état, et les routines de guidage (ΔV externe ou point de visée Lambert) pour calculer les affichages.

## Choisir entre P40 et P41

Le premier choix pour une manœuvre guidée par le calculateur est le programme de poussée. Il dépend de la vitesse à gagner :
- **P41** quand la vitesse à gagner est inférieure à celle que fournirait le SPS pendant sa durée de combustion minimale, soit 0,5 s dans la version décrite (poussée du SPS d'environ 20 500 lb, masse du vaisseau avec le LM le cas échéant) ;
- **P40** au-dessus.

La vitesse maximale que l'on peut acquérir aux RCS dépend de la masse d'ergols RCS disponible, de la masse totale du vaisseau et de l'impulsion spécifique, de 276,45 s dans le guide. Le texte extrait ne donne pas la formule lisiblement.

## Avant de l'appeler

- L'IMU est sous tension et alignée ; sinon R02 déclenche les alarmes 00210 (ISS non en marche) ou 00220 (orientation de l'IMU inconnue).
- La routine de chargement du pilote automatique R03 a été exécutée.
- Un programme de ciblage P3x a été exécuté, par exemple P30.
- Après le P3x, ne pas choisir un autre P3x, P7x ou P23 avant la poussée : ils détruiraient les paramètres de poussée. Ne pas accepter non plus de marques optiques ou VHF en P20 (options 0 ou 4) entre le P3x et P41. Si P20 tournait déjà, il peut continuer en arrière-plan.
- P41 peut être appelé par l'équipage ou sélectionné automatiquement par le contrôleur MINKEY.

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 41 E | R02 vérifie l'IMU. P41 calcule la direction de poussée initiale et la matrice d'attitude préférée. |
| Attitude | V50 N18 clignotant : angles de cardan voulus, OGA (roulis) en R1, IGA (tangage) en R2, MGA (lacet) en R3, au 0,01° | PRO pour effectuer la manœuvre d'attitude, ENTR pour la sauter | Routine R60. |
| Pendant la manœuvre | V06 N18 : angles de cardan finaux | Surveiller le FDAI | Pour une manœuvre automatique : SC CONT sur CMC, mode CMC sur AUTO, puis PRO. Si on approche du blocage des cardans, ou pour tout faire à la main, on prend le RHC : l'automatique cesse, et ne repart qu'avec PRO sur le V50 N18 clignotant. |
| Fin de l'attitude | V50 N18 de nouveau | ENTR pour sortir de R60 | |
| Attente | V06 N85, répété chaque seconde : les trois composantes de la vitesse à gagner, en axes de contrôle, en ft/s | Mettre SC CONT sur CMC et le mode CMC sur AUTO ou HOLD | La vitesse à gagner totale est affichée et diminue quand la manœuvre commence. |
| Avant l'allumage | | | R41 intègre le vecteur d'état jusqu'à t_IG − 30 s. Si R41 n'est pas terminé avant t_IG − 42,5 s, alarme 01703 : l'heure d'allumage est décalée. |
| Allumage − 35 s | Affichage vide pendant 5 s | | Début des cycles AVERAGEG et de mise à jour de la vitesse à gagner, toutes les 2 s. |
| Allumage − 30 s | V16 N85 : mêmes données, la surveillance continue | Surveiller | En mode ΔV externe, une variation de plus de 0,4 ft/s sur une composante, entre t_IG − 30 s et t_IG, indique un biais excessif des PIPA. |
| Allumage | V16 N85 clignotant | Annuler la vitesse à gagner avec le RHC et le THC, jusqu'à la valeur du carnet de procédure | La poussée est conduite à la main avec les RCS. |
| Fin de poussée | | PRO | Met fin au programme P41. |
| Après la poussée | | V82 E pour les paramètres orbitaux (R30). V83 E pour les paramètres de rendez-vous (R31) | Voir plus bas. PRO ramène à V37 clignotant. |

*Remarques :*
- Contrairement à P40, il n'y a pas de test du cardan SPS (V50 N25, 00204), ni de demande d'autorisation d'allumage (V99 N40) : aucun moteur SPS n'est utilisé, et l'équipage conduit la poussée à la main.
- Le texte extrait écrit « t_IG − SO » pour l'instant d'intégration de R41. Je l'ai lu comme 30 s, par analogie avec P40 ; à confirmer sur les pages en image.
- Le guide ne donne pas la durée type d'une poussée RCS ni la date de l'écran V50 N18 par rapport à l'allumage.

## Après la poussée

Il faut choisir immédiatement un nouveau programme : AVERAGEG continue à tourner jusqu'à ce choix et accumule les erreurs de biais des PIPA.

Avec V82 E, l'équipage peut contrôler l'apogée, le périgée et le temps de chute libre. Si le périgée (R2) dépasse 49,4 milles marins près de la Terre, ou 5,8 milles marins près de la Lune, le temps de chute libre en R3 doit valoir −59 min 59 s. PRO ramène aux affichages V37 clignotants.

Avec V83 E, l'équipage peut suivre la distance, la vitesse radiale et l'angle entre l'horizontale locale et l'axe X du vaisseau.

## Alarmes

| Code | Signification | Que faire |
|---|---|---|
| 00205 | Mauvaise lecture d'une PIPA, pendant la poussée | Il faut probablement terminer la manœuvre : l'affichage et la mise à jour du vecteur d'état ne sont plus valables. |
| 00210 | ISS non en marche | Voir la fiche P40 : V05 N09 E pour identifier, KEY REL et RSET, puis répondre au V37 clignotant. |
| 00220 | Orientation de l'IMU inconnue | Même démarche, puis P51 ou P52 avant de relancer P41. |
| 01301 | Argument d'arc sinus ou arc cosinus trop grand pendant R60 : la direction initiale de poussée est colinéaire à l'axe Y de la plateforme, la manœuvre mènerait au blocage des cardans | Après V05 N09 E pour vérifier, choisir P52 pour réaligner l'IMU, puis rappeler P41. |
| 01703 | Calcul de R41 non terminé à temps : l'heure d'allumage est décalée | Voir la fiche P40 : aucune action, R1 présente une discontinuité. |

Les alarmes s'affichent ainsi en V05 N09 : R1 contient la première alarme après la dernière réinitialisation d'erreur, R2 la deuxième, R3 la plus récente.

Si l'angle de lacet est trop grand pour éviter le blocage des cardans, l'équipage peut sélectionner P52 pour réaliser l'alignement préféré.

## Redémarrage

Après un redémarrage matériel, le voyant RESTART s'allume. Un redémarrage matériel ou logiciel arrête la manœuvre d'attitude automatique R60. On reprend avec PRO sur le V50 N18 clignotant qui revient à l'écran.

## Routines liées

- **R02 :** vérification de l'état de l'IMU, au début du programme.
- **R03 :** chargement des données du pilote automatique, avant P41.
- **R60 :** manœuvre d'attitude automatique.
- **R41 :** intégration du vecteur d'état jusqu'au moment où AVERAGEG est lancé.
- **R30 et R31 :** consultables après la manœuvre (V82 et V83).
