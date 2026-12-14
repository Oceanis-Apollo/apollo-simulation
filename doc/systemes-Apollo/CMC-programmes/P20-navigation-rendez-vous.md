# P20, Universal Tracking and Rendezvous Navigation

P20 a deux fonctions indépendantes : le suivi (tracking) et la navigation.

- **Suivi.** Il s'applique à toute situation où le CSM doit pointer un corps désigné avec un vecteur de pointage choisi, ou tourner à vitesse constante autour d'un vecteur choisi.
- **Navigation.** Elle n'existe que dans le mode rendez-vous de P20. Le programme y met à jour le vecteur d'état du CSM ou du LM en incorporant des mesures de ligne de visée (optiques) et de distance (VHF) du CSM vers le LM.

P20 peut toujours être lancé par V37 E 20 E. Pour le mode rendez-vous, le plus simple est d'appeler un programme de ciblage de rendez-vous (P31 à P36) ou P79, qui lancent P20 s'il ne tourne pas déjà. Les autres programmes de ciblage, de navigation et d'alignement du tableau ci-dessous le laissent tourner en arrière-plan.

## Les options

L'option se choisit à l'appel, dans le premier affichage de P20.

| Option | Rôle | Navigation |
|---|---|---|
| 0 | Pointer un vecteur du vaisseau sur le LM, sans contrainte d'orientation autour de ce vecteur | Oui (rendez-vous) |
| 1 | Pointer un vecteur du vaisseau sur un corps céleste, sans contrainte autour du vecteur | Non |
| 2 | Tourner à vitesse constante autour d'un vecteur du vaisseau | Non |
| 4 | Comme l'option 0, avec une orientation contrainte autour du vecteur de pointage (angle OMICRON) | Oui (rendez-vous) |
| 5 | Comme l'option 1, avec l'orientation contrainte (OMICRON) | Non |

Les options 1, 2 et 5 forment le mode sans rendez-vous. Les options 0 et 4 forment le mode rendez-vous. La séquence MINKEY (minimum de touches) ne fonctionne qu'avec l'option 4.

*Remarques :*
- Le tableau reprend le tableau du guide, dont le texte extrait est en désordre. L'attribution des options aux descriptions suit le sens du texte et des procédures ; à confirmer sur les pages en image.

## Mode sans rendez-vous : options 1, 2 et 5

### Pointer un vecteur sur un corps (options 1 et 5)

| Étape | Affichage DSKY | Action de l'équipage |
|---|---|---|
| 1 | | V37 E 20 E |
| 2 | V04 N06 clignotant : le code de l'option en R2 (préchargé à zéro) | V22 E, puis le code de l'option, puis E. Quand le contenu est correct, PRO |
| 3 | V06 N78 clignotant : angles du vecteur de pointage, à charger ; R3 : OMICRON (utile seulement aux options 4 et 5) | Charger les angles ; PRO |
| 4 | V06 N79 clignotant : bande morte (R2, préchargée avec la dernière valeur de R03) | Charger la bande morte voulue. La valeur minimale de 0,5° est utilisée si le registre contient zéro. PRO |
| 5 | V01 N70 clignotant : code de l'étoile (STARCODE), entre 00 et 50 octal | Charger R1 avec le code, puis PRO. Si le corps n'a pas de code, charger 00, puis PRO ; V06 N88 clignotant demande alors le vecteur unitaire de l'étoile |
| 6 | V50 N18 clignotant : « effectuez la manœuvre automatique vers l'attitude de suivi » (écart de pointage supérieur à 10° pour l'option 1, ou écart d'angle de cardan supérieur à 10° pour l'option 5) | PRO pour effectuer la manœuvre automatique (V06 N18 s'affiche pendant la manœuvre) ; ENTR pour la refuser |
| 7 | Retour de V50 N18 à la fin de la manœuvre | ENTR : la routine R61 continue ensuite à suivre le corps |

Dans l'option 1, l'angle de pointage est l'angle entre la ligne de visée et le centre de la bande morte. L'option 5 contraint en plus l'angle de rotation autour de la ligne de visée à la valeur d'OMICRON.

**Si le suivi décroche.** Quand l'écart de pointage (option 1) ou d'angle de cardan (option 5) dépasse 10° après une manœuvre manuelle ou un changement de N78, le voyant UPLINK ACTY s'allume pour signaler qu'une manœuvre est nécessaire. L'équipage tape alors V58 E, qui remet la demande V50 N18 en route, et répond comme aux étapes 6 et 7.

**Alarme 00401 en option 5 (blocage de cardan).** Taper V23 N78 E, modifier R3 (OMICRON), puis ENTR pour refuser la manœuvre. Quand UPLINK ACTY s'allume, V58 E pour rétablir la demande de manœuvre.

### Rotation à vitesse constante (option 2)

| Étape | Affichage DSKY | Action de l'équipage |
|---|---|---|
| 1 | | V37 E 20 E |
| 2 | V04 N06 clignotant | Option 2, puis PRO |
| 3 | V06 N78 clignotant : angles du vecteur autour duquel tourner | Charger R1 et R2 (OMICRON ne sert pas) ; PRO |
| 4 | V06 N79 clignotant : vitesse de rotation et bande morte | Charger. 0,5° minimum si R2 contient zéro ; PRO |
| 5 | V06 N34 clignotant : heure (GET) de début de rotation | Charger l'heure. Si elle est dans le passé, la rotation commence tout de suite |

Une fois la rotation commencée, le programme ne relit plus N78 et N79 tant qu'elle n'est pas interrompue puis relancée. Pour changer l'axe, la vitesse ou la bande morte, on charge de nouveaux paramètres dans N78 et N79, on remet le RHC au cran, et on tape V58 E. On peut aussi retaper V37 E 20 E pour réinitialiser, ou appeler un programme incompatible avec l'option 2.

## Programmes qui laissent P20 tourner en arrière-plan

Selon le guide, P20 continue à tourner en arrière-plan quand l'équipage choisit un programme de navigation, de ciblage ou d'alignement de la liste suivante, avec certaines options seulement : P21, P22, P24, P27, P29, P30, P31 à P36, P52, P54, P72 à P75 et P79. Seuls les programmes de ciblage de rendez-vous P31 à P36 et P79 lancent P20 s'il ne tourne pas déjà.

*Remarques :*
- Le tableau des options compatibles avec chaque programme est illisible dans le texte extrait : je n'ai pas repris les compatibilités. À confirmer sur les pages en image.
- P20 s'arrête définitivement par V96 E, V56 E, V37 E 00 E, V37 E 06 E, ou, depuis les options 0 et 4, par V37 E 22 E, 23 E ou 24 E. V34 E en réponse à l'un des affichages de P20 (V04 N06, V06 N78, V06 N79, V06 N34, V01 N70, V06 N88, V06 N49, V50 N18) le termine aussi.

## Mode rendez-vous : options 0 et 4

Le programme met à jour le vecteur d'état du CSM ou du LM en incorporant les mesures optiques et VHF. Pendant le rendez-vous, il tourne en permanence, sauf pendant les poussées. Il devient dormant (le suivi d'attitude continue) quand l'équipage demande un calcul de ciblage final, reste dormant (pas de suivi) pendant la poussée, et se réveille quand l'équipage choisit un programme de ciblage compatible ou retape V37 E 20 E. Si l'équipage appelle un autre programme que P00, P06, P22, P23 ou P24 (par exemple P52), la navigation de rendez-vous cesse jusqu'au retour de P20 ou d'un programme de ciblage compatible.

### Choisir l'option et le mode d'enchaînement

- **Option 0** : orientation non contrainte autour du vecteur de pointage. Elle impose l'enchaînement manuel.
- **Option 4** : orientation contrainte. Elle permet de choisir entre l'enchaînement manuel et la séquence MINKEY.

Pour l'option 4 avec l'appel par V37 E 20 E :
1. V37 E 20 E, V04 N06 clignotant ; V22 E, 4, E ; PRO ;
2. N78 et N79 : vérifier ou modifier les valeurs, PRO à chaque fois ;
3. V50 N18 : PRO pour la manœuvre automatique si l'écart est supérieur à 10° ;
4. prendre des marques à volonté ;
5. appeler le programme de ciblage voulu, V37 E 3x E ; V50 N25 clignotant demande de choisir MINKEY (PRO) ou le mode manuel (ENTR).

Les contenus de N78 et N79 sont conservés si l'équipage choisit MINKEY par PRO. Si l'option 4 n'était pas sélectionnée, elle l'est alors automatiquement.

### Prendre des marques

- **Marque optique.** Dans un affichage clignotant d'un programme compatible (en général V16 N45), l'équipage appuie sur le bouton MARK. Pour les marques de secours, V54 E appelle la routine R23 ; PRO ramène ensuite au point de départ.
- **Distance VHF.** V87 E autorise l'incorporation des distances VHF, V88 E l'interdit. Les distances VHF sont incorporées une fois par minute, les marques optiques jusqu'à une fois toutes les 20 s.
- **Cible suivie.** Les anciens documents donnent V44 E pour suivre le site d'atterrissage et V45 E pour suivre le LM. Pour un marquage optique du LM, V57 E.
- **Vecteur à mettre à jour.** Les anciens documents donnent V80 E pour le vecteur d'état du LM (par défaut) et V81 E pour celui du CSM.
- **W-matrice.** Les anciens documents donnent V76 E pour afficher l'erreur de la matrice W et V93 E pour la réinitialiser (à faire si elle date de plus d'une heure).

Si le CMC accepte une marque optique, les trois angles ICDU, les deux angles OCDU et l'heure de la marque sont enregistrés. Si les marques sont plus rapprochées d'une toutes les 20 s, des données peuvent être perdues. Il faut aussi laisser environ 15 s après la dernière marque pour son traitement. Pendant les calculs de pré-poussée, les marques ne sont pas incorporées (en P79, aux affichages de recyclage, d'alarme, etc.).

### Mise à jour du vecteur d'état

Pour chaque mesure, P20 extrapole les deux vecteurs d'état à l'instant de la mesure, calcule une grandeur de suivi estimée et la compare à la grandeur mesurée, avec la variance a priori du capteur. Le résultat est une estimation linéaire optimale de l'écart à ajouter au vecteur d'état choisi.

La précision dépend de la qualité de la connaissance du vecteur de l'autre véhicule. Une matrice de pondération (matrice W) règle le poids donné aux mesures par rapport à l'estimation courante. Avec le temps, cette matrice donne trop peu de poids aux mesures : il faut la réinitialiser. Le plan de mission fournit en principe un calendrier de suivi et de réinitialisation. À défaut, le guide donne comme règle empirique : réinitialiser plus souvent que nécessaire, mais pas assez souvent pour dégrader les performances ; prendre plusieurs marques juste avant, juste après et à mi-chemin entre deux réinitialisations ; réinitialiser avant de prendre des marques après une manœuvre si plus de 60 minutes se sont écoulées depuis la dernière. Les valeurs de réinitialisation typiques en rendez-vous sont de l'ordre de 2000 ft pour la position ; les autres valeurs sont tronquées dans le texte extrait.

### Séquence MINKEY

La séquence MINKEY est la version à minimum de touches du rendez-vous : on part de la fin des procédures d'option 4 et on enchaîne les programmes de ciblage P31 à P36 et P79. Le guide la décrit en détail (initiation, tête en haut ou tête en bas, changement de plan, alignement de l'IMU en changement de plan, mise à jour du vecteur d'état du LM). Cette fiche ne la reprend pas ; elle sera détaillée dans la fiche de chacun des programmes de ciblage.

## Alarmes

Quand le voyant PROG s'allume, V05 N09 E affiche le code. Après correction, RSET éteint le voyant et le programme continue.

| Code | Signification | Que faire |
|---|---|---|
| 00116 | Optiques mises sur OFF depuis ZERO avant les 15 s de remise à zéro | Optics Zero sur ZERO, RSET, attendre 15 s |
| 00120 | Optiques non à zéro lors d'un couple d'optiques | Optics Zero sur OFF puis ZERO, RSET, attendre 15 s |
| 00121 | Marque faite pendant un transitoire de commutation des CDU, ou rotation trop rapide | RSET, refaire la marque |
| 00210 | IMU non en fonctionnement | La mettre sous tension et déterminer l'orientation de la plateforme avant P20 |
| 00220 | IMU non alignée, aucune REFSMMAT stockée | RSET, puis P51 ou P53 |
| 00401 | Les angles voulus conduisent au blocage des cardans | RSET, puis nouveaux angles ou manœuvre du vaisseau |
| 00406 | R23 appelé alors que le mode rendez-vous de P20 ne tourne pas | Sélectionner P20 avant d'appeler la routine de marques |

Les anciens documents ajoutent une alarme 00407 quand l'angle de trunnion dépasse 50° : réorienter le vaisseau et recommencer.

## Routines liées

- **R02 :** contrôle de l'IMU, au lancement.
- **R03 :** chargement des données du DAP, avant P20.
- **R22 :** traitement des données optiques et VHF et mise à jour du vecteur d'état.
- **R23 :** marques de secours (V54 E).
- **R52 et R61 :** positionnement des optiques et contrôle de l'attitude de suivi, à chaque passage. R61 recalcule les angles de cardan nécessaires toutes les quatre passes. Un écart de plus de 10° allume UPLINK ACTY sans appeler R60, et V58 E relance la demande.
- **R60 :** manœuvre d'attitude automatique.

## Redémarrage

Le texte extrait n'indique pas de règle de redémarrage propre à P20.

*Remarques :*
- Ce texte est un résumé de la partie sur le suivi et le rendez-vous. Le guide consacre plus de 3000 lignes à P20 (calendrier de suivi, mise à jour du vecteur d'état, cas anormaux, MINKEY). Seuls les éléments d'usage direct sont repris ici.
- Les affichages de la navigation de rendez-vous (N49, N45, etc.) sont décrits dans les fiches des programmes de ciblage.

## Alarmes supplémentaires d'AC Electronics (COLOSSUS 2A)

Ces alarmes figurent dans la table d'AC Electronics ; la source ne donne pas de consigne de correction.

- 00112 : marque non acceptée (SXTMARK).
- 00113 : pas d'entrées de marque (SXTMARK).
- 00114 : marque faite mais non désirée (SXTMARK).
- 00122 : marque non demandée (SXTMARK).
- 00421 : débordement de la matrice W (intégration).
