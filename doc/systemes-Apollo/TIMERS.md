# TIMERS, chronomètres du module de commande

Le CM a **quatre chronomètres** : deux chronomètres de mission et deux chronomètres d'événement. Le **MISSION TIMER** donne l'heure de mission (GET), qui sert de référence pour tout le vol. L'**EVENT TIMER** sert à chronométrer ou à décompter une opération précise : une poussée SPS, une purge, une attente. Ils ne remplacent pas l'horloge du CMC, qui reste la référence : on la lit au DSKY et on recale le MISSION TIMER dessus.

Sources : manuel Block II (section 2.11.2), manuel *Displays and Controls* (panneaux 1B et 2A), tutoriels CSM 1 et CSM 2, checklists de PRÉ-LANCEMENT, SERVITUDES, URGENCES, RETOUR DE MISSION, SYSTÈMES APOLLO et COLOSSUS. Les repères numérotés (306…) sont ceux des panneaux : voir MDC.md.

## Les quatre chronomètres

| Nom | Sigle | Où | Compte | Remarques |
|---|---|---|---|---|
| MISSION TIMER | MT | Tableau 2 (zone 2A) du MDC | Heures, minutes, secondes, **vers le haut seulement** | Référence GET |
| MISSION TIMER (double) | MT | Panneau 306, baie d'équipement avant gauche (LHFEB) | Idem | Même fonction, côté baie |
| EVENT TIMER (« digital event timer ») | DET | Tableau 1 (zone 1B) du MDC | Minutes et secondes, **vers le haut ou vers le bas** | Limité à une heure d'après le tutoriel |
| EVENT TIMER (double) | DET | Panneau 306 | Idem | Même fonction, côté baie |

Le manuel Block II dit que les chronomètres de mission sont électriques et que les chronomètres d'événement sont électriques et mécaniques. Les chiffres du MISSION TIMER sont électroluminescents, réglés par le sélecteur NUMERICS (MDC-8 et LEB-100). L'EVENT TIMER est éclairé par le réglage INTEGRAL.

**Remise à zéro automatique.** Tous les chronomètres se remettent à zéro et démarrent au décollage. Celui du tableau 1 est aussi remis à zéro et relancé si un abort se produit.

## Où sont les commandes

Le panneau 306 réunit les deux chronomètres. C'est le meilleur endroit pour voir tout ce qui compose chacun d'eux.

![Panneau 306 : MISSION TIMER et EVENT TIMER avec leurs commutateurs (dessin Apollo 17, série J)](img/timers-panneau306-dessin.png)

### Chronomètre de mission (tableau 2)

![Tableau 2 : afficheur MISSION TIMER, commutateurs HOURS, MIN, SEC et commutateur MSN TIMER (dessin Apollo 17)](img/timers-mission-timer-panneau2.png)

| Commande | Positions | Rôle |
|---|---|---|
| Afficheur MISSION TIMER | HOURS, MIN, SEC | Affiche l'heure de mission |
| Commutateurs HOURS, MIN, SEC (3) | TENS (haut) / UNITS (bas) | Règlent l'affichage par dizaines ou par unités. **Ils ne font qu'augmenter** : pour obtenir une valeur plus basse, il faut aller jusqu'à zéro |
| Commutateur MSN TIMER | START (haut) / STOP (centre) / RESET (bas, rappel au centre) | Démarre, arrête, remet à zéro |

### Chronomètre d'événement (tableau 1)

![Tableau 1 : afficheur EVENT TIMER et ses quatre commutateurs (dessin Apollo 17)](img/timers-event-timer-panneau1.png)

| Commande | Positions | Rôle |
|---|---|---|
| Afficheur EVENT TIMER | MIN, SEC | Affiche les minutes et les secondes |
| Commutateur RESET / DOWN | RESET / centre / DOWN | RESET met à zéro (rappel au centre). Centre : le chronomètre **compte**. DOWN : il **décompte** |
| Commutateur START / STOP | START / centre / STOP | START démarre, STOP arrête. Le centre n'a pas de fonction |
| Commutateurs MIN et SEC (2) | TENS / UNITS | Règlent les minutes et les secondes par dizaines ou par unités. Dans quel sens le réglage va dépend de la position du commutateur RESET / DOWN |

Le manuel *Displays and Controls* place les commutateurs de l'EVENT TIMER tantôt sur le panneau 1B, tantôt sur le panneau 1D selon le paragraphe. Je retiens 1B, qui correspond au dessin.

## Utilisation

### Régler et lancer le MISSION TIMER

1. Commutateur MSN TIMER sur RESET (rappel au centre) : l'affichage revient à zéro.
2. Régler une valeur légèrement **dans le futur** avec les commutateurs HOURS, MIN et SEC. Vers le haut : +10. Vers le bas : +1.
3. Afficher le GET du CMC au DSKY (**V16 N65**). Quand le CMC atteint exactement la valeur préchargée, MSN TIMER sur START.
4. Si le chronomètre n'est pas synchrone, on peut le faire avancer, le mettre sur STOP (centre), puis le relancer au bon moment. On peut le régler pendant qu'il compte.

Avant le lancement, la checklist PRÉ-LANCEMENT demande RESET puis START.

### Vérifier la cohérence des chronomètres (SERVITUDES)

- V34E, puis **V16 N65 E** : le GET du CMC doit être cohérent avec le MISSION TIMER.
- Si c'est cohérent, on peut remettre l'EVENT TIMER à zéro (RESET, 00:00).
- Si le MISSION TIMER diverge, SERVITUDES prescrit de le recaler à l'heure du CMC.
- Dans le tutoriel CSM 2, en cas d'incohérence, on corrige le CMC avec la procédure d'ajustement de l'horloge : noter les différences entre le DSKY et le MISSION TIMER, les saisir avec V55 (noun 24), puis vérifier avec V16 N65. Voir N-temps.md pour N65 et N24.

### Chronométrer une opération

Le MISSION TIMER sert à chronométrer des opérations qui durent : réchauffage des lignes de purge (H2 PURGE LINE HTR), temps de purge des piles à combustible (80 secondes), température des ergols SPS. On le remet à zéro (RESET) puis on le déclenche (START). Le GET n'est pas perdu, puisque le CMC le garde : après la mesure, SERVITUDES demande de recaler le MISSION TIMER à l'heure du CMC.

### Décompter avec l'EVENT TIMER

Le décompte est plus facile à surveiller que le temps qui monte : on surveille un 00:00 près de l'inverseur d'allumage du SPS.

1. START / STOP sur STOP, RESET / DOWN sur RESET (rappel au centre) : zéro.
2. Régler la durée avec les commutateurs MIN et SEC (par exemple 06:45 pour un décompte avant allumage).
3. RESET / DOWN sur **DOWN** : le chronomètre est paré.
4. START au moment voulu (par exemple au GET d'allumage), puis allumer.

Pour une poussée courte, le tutoriel CSM 1 règle une valeur de 22 secondes pour une poussée de 21 secondes, afin de tenir compte du retard entre START et l'inverseur d'allumage.

Le tutoriel CSM 1 appelle « chronomètre de mission » l'instrument qu'il utilise pour décompter la poussée. D'après les commutateurs cités (STOP, RESET, dizaines de secondes et secondes), c'est l'EVENT TIMER : le MISSION TIMER ne sait pas décompter.

Dans la checklist PRÉ-LANCEMENT, la vérification des commutateurs demande l'EVENT TIMER sur RESET (rappel central) : **la position DOWN est incorrecte** à ce moment-là.

### Pendant le lancement et après l'amerrissage

- **Décollage** : le MISSION TIMER passe à zéro et compte. L'EVENT TIMER aussi, mais **à condition que le commutateur RESET / DOWN ne soit pas sur DOWN**, même si START / STOP est sur STOP.
- L'EVENT TIMER **ne peut pas être déclenché avant le lancement** (tutoriel SYSTÈMES APOLLO).
- **Après l'amerrissage** (checklist POSTLANDING) : EVENT TIMER sur RESET puis START (rappel central).

## Remarques et points à confirmer

- **Repères** : les dessins sont ceux de la version Apollo 17 (série J). Le manuel Block II place le MISSION TIMER sur le tableau 2 et le panneau 306, l'EVENT TIMER sur le tableau 1 et le panneau 306. Je n'ai pas de photo du panneau 306 pour la version d'Apollo 8.
- **Commutateurs de l'EVENT TIMER** : le manuel D&C cite le panneau 1B puis le 1D. Voir plus haut.
- **Position des commutateurs HOURS, MIN, SEC** : le tutoriel CSM 2 dit que vers le haut on ajoute 10 et vers le bas 1. Le dessin porte TENS en haut et UNITS en bas, ce qui est cohérent.
- **Limite d'une heure** de l'EVENT TIMER : donnée du tutoriel (affichage en minutes et secondes), non vérifiée dans le Block II.
- Les sigles **MT** (Mission Timer) et **DET** (Digital Event Timer) viennent des listes d'abréviations du Block II et de URGENCES. **GET** (Ground Elapsed Time) et **MET** (Mission Elapsed Time) désignent l'heure de mission affichée.
