# V40, V41, V42, V43, V65, V92, Verbes étendus : IMU et optiques

Verbes étendus qui agissent sur les compteurs de l'IMU, sur la plate-forme elle-même et sur l'arbre et le tourillon des optiques. Ils se tapent par **VERB nn ENTR**, comme les verbes réguliers. Les règles communes à tous les verbes étendus sont rappelées en premier.

## Règles communes des verbes étendus (V40 à V99)

- **Verrou des verbes étendus.** Un verrou empêche deux verbes étendus d'utiliser le DSKY en même temps : si un autre verbe étendu, un affichage de marque (« please mark ») ou un affichage prioritaire est actif, le verbe demandé n'est pas lancé et le voyant **OPR ERR** s'allume.
- **Priorité.** Les affichages lancés par un verbe étendu passent avant les affichages non prioritaires d'un programme. Un affichage prioritaire (par exemple V06 N49 en P20) les remplace sur le DSKY, puis le verbe étendu revient après la réponse.
- **Redémarrage.** Les verbes étendus ne sont pas protégés contre les redémarrages : après un redémarrage, il faut recommencer la procédure. L'exception est P27 (V70 à V73).
- **Surcharge.** Un verbe étendu fait lancer au moins une tâche de plus par l'exécutif. Une alarme 31201 ou 31202 (dépassement de l'exécutif) peut donc se produire s'il est tapé pendant une forte activité du calculateur, et elle termine le verbe. Le retaper fonctionne souvent.
- **Erreurs non récupérables.** Dans un verbe étendu, elles provoquent un redémarrage plutôt qu'un abandon du programme : le verbe est terminé et le mode majeur courant redémarre.
- **Verbes inutilisés dans COLOSSUS 3** (le voyant OPR ERR s'allume si on les tape) : V68, V76, V77, V79, V84, V92, V95 et V98. Les verbes V50, V51, V53, V59, V77 et V99 sont réservés aux affichages des programmes : on ne les tape pas.

## Résumé

| Verbe | Action | Conditions |
|---|---|---|
| **V40 N20** | Mettre à zéro les compteurs CDU de l'IMU | IMU pas en alignement grossier avec blocage de cardan |
| **V41 N20** | Alignement grossier de l'IMU à des angles donnés | Pas d'affichage actif ni de torquage en cours |
| **V41 N91** | Positionner l'arbre et le tourillon des optiques | P00 actif, OPTICS MODE sur CMC |
| **V42** | Alignement fin : torquer les gyros d'angles donnés | Surtout destiné aux essais au sol |
| **V43** | Charger les aiguilles d'erreur du FDAI | P00 actif, IMU en alignement fin |
| **V65** | Passer de P02 à P03 | Pendant P02 seulement |
| **V92** | Test de performance de l'IMU (P07) | Inutilisé dans le CMC de COLOSSUS 3 |

Aucun de ces verbes n'est calculé par un programme : ce sont des outils manuels, qui ne déterminent pas l'orientation de la plate-forme et n'alignent pas sur une option de P52. Pour déterminer ou réaligner l'IMU, voir P51 et P52.

## V40, mise à zéro des compteurs CDU

**But.** Synchroniser les compteurs CDU de l'IMU avec ceux du CMC. Utilisé surtout au sol.

| Étape | Action |
|---|---|
| 1 | **V40 N20 E** (les sources précisent N20 ; le guide écrit « V40 E ») |
| 2 | Le CMC entre en mode mise à zéro des CDU, éteint **NO ATT**, efface les compteurs de lecture des CDU de l'ISS et passe l'ISS en **alignement fin** |

Il termine aussi le mode alignement grossier. L'IMU doit être active et ne pas être en alignement grossier avec blocage de cardan.

| Alarme | Signification | Que faire |
|---|---|---|
| 00206 | Mise à zéro demandée en alignement grossier avec blocage de cardan | RSET ; V41 N20 E et charger 00000 E 00000 E 00000 E ; puis V40 E |

L'Exploite DSKY précise que V40 N20 force la remise à zéro des trois angles de l'IMU et que le CMC doit être actif et pas en alignement grossier.

## V41 N20, alignement grossier de l'IMU

**But.** Amener les angles de cardan de l'IMU à des valeurs choisies par l'équipage (par exemple 0, 0, 0 pour sortir d'un blocage de cardan), sans calcul d'orientation. Ce n'est pas R50, qui est appelée par P52.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V41 N20 E** | Si un autre verbe étendu, un affichage de marque ou un affichage prioritaire est actif, ou si un changement de mode ou un torquage est en cours : OPR ERR |
| 2 | **V21 N22** clignotant, registres vides : angles de cardan voulus | Charger OGA, IGA, MGA dans R1, R2, R3, ou **V33 E** pour reprendre les valeurs mémorisées |
| 3 | **V41** (verbe seul, sans nom) pendant le mouvement ; **NO ATT** allumé. Le CMC attend 1,5 s puis lit les angles | |
| 4 | Fin : les angles atteints doivent être à moins de 2° des angles voulus | Sinon alarme **00211** : V05 N09 E pour la voir, RSET, puis **V41 N20 E** pour refaire |

- Les angles voulus se relisent avec **V16 N22 E**, les angles actuels avec **V16 N20 E**.
- **NO ATT reste allumé** après V41 N20 : la plate-forme n'est plus référencée en inertiel. **V42** ou **V40** rend l'alignement fin.
- À ne pas utiliser pendant un processus qui exige une orientation inertielle constante de la plate-forme : la référence inertielle n'est pas maintenue pendant et après V41 N20.

L'Exploite DSKY donne la même procédure : immobiliser toutes les rotations ; V37 E 00 E, V41 N20 E, charger les angles (valeurs en degrés ×100 selon ce document), la sphère FDAI de l'IMU se positionne, NO ATT s'allume et la sphère reste immobile jusqu'à V42 E. Si l'alarme 211 apparaît, reprendre en V41 N20 E ; si l'erreur est supérieure à 2°, reprendre aussi.

## V41 N91, positionner les optiques

**But.** Amener l'arbre (shaft) et le tourillon (trunnion) à des angles choisis, par exemple pour caler ou vérifier les axes optiques.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V41 N91 E**, avec P00 actif et OPTICS MODE sur CMC | Sinon OPR ERR |
| 2 | **V21 N92** clignotant : R1 = arbre, R2 = tourillon, R3 vide | Charger les deux angles, ou **V33 E** pour reprendre les angles mémorisés |
| 3 | **V41** affiché pendant le déplacement | Observer, c'est tout |

| Alarme | Signification | Que faire |
|---|---|---|
| 00115 | OPTICS MODE pas sur CMC (OPR ERR et PROG) | V05 N09 E, mettre OPTICS MODE sur CMC, RSET |
| 00117 | Optiques non disponibles (par exemple réservées par le CMC) | RSET, choisir un autre moment |

Contrôle : **V16 N91 E** affiche l'arbre et le tourillon (R1 en degrés ×100, R2 en degrés ×1000 selon l'Exploite DSKY). Pour la remise à zéro des optiques, mettre l'interrupteur OPTICS MODE sur ZERO, attendre 15 s : N91 doit afficher 0 et 0.

L'Exploite DSKY propose de contrôler V41 N91 ainsi : charger −12345 en arbre et +54321 en tourillon, puis vérifier avec V16 N91 (valeurs à ±2 près, arbre 23655 pour −12345).

## V42, alignement fin

**But.** Torquer les gyros d'angles donnés par l'équipage, et repasser en alignement fin après un alignement grossier (par exemple V41 N20). Le guide indique que ce verbe est surtout destiné aux essais au sol.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V42 E** (OPR ERR si un autre verbe étendu ou un affichage prioritaire est actif, ou si un changement de mode ou un torquage est en cours) | |
| 2 | **V21 N93** clignotant, registres vides : angles de torquage (extérieur, intérieur, moyen) | Charger R1, R2, R3, ou **V33 E** si on les a chargés avant de taper V42 |
| 3 | **V42** affiché ; NO ATT s'éteint ; après 2 s le CMC pulse les gyros | Attendre : les corrections sont lentes |

En vol, tous les angles doivent rester **inférieurs à 100°**. Pour un angle supérieur à 99,999°, l'organigramme du guide indique : V21 N02 E, adresse 02757 E, puis les valeurs et N15 E pour passer d'une adresse à l'autre. Le format de ces valeurs n'est pas décrit.

L'Exploite DSKY dit de vérifier ensuite avec V16 N20 E que NO ATT n'est pas allumé, et fixe le maximum à 90°. Les angles sont en degrés ×1000.

## V43, aiguilles d'erreur du FDAI

**But.** Charger des angles d'erreur dans les aiguilles du FDAI pour tester leur fonctionnement, surtout au sol. Il ne vérifie pas l'IMU.

| Étape | Affichage | Action |
|---|---|---|
| 1 | **V43 E**, avec P00 actif et l'IMU en alignement fin | OPR ERR si un autre verbe étendu ou un affichage de marque est actif après le décollage, ou si l'IMU est en alignement grossier ou en mise à zéro de CDU |
| 2 | **V21 N22** clignotant : R1 = roulis, R2 = tangage, R3 = lacet, vides | Charger les trois erreurs en centièmes de degré |
| 3 | L'affichage s'efface et V43 se termine ; les aiguilles gardent les valeurs | Pour d'autres valeurs (par exemple zéro), refaire V43 E |

- L'erreur maximale traitée est **±16,88°** ; une valeur plus grande est ramenée à 16,88°. Selon l'échelle de la FDAI, l'indication maximale est de 15° en tangage et lacet et de 50° en roulis.
- Avant le décollage, V43 supplante tout autre verbe étendu.
- **En vol**, pour contrôler les aiguilles : mettre le code de configuration du DAP à zéro via R03 (V48), taper V46 E pour passer sans DAP. Si V43 est lancé pendant que le DAP met à jour les aiguilles, réinitialiser le DAP avec V46 pour supprimer le biais.

L'Exploite DSKY donne une procédure de test pré-lancement : V37 E 00 E, V43 E, charger 01450 E 02050 E 02050 E (valeurs octales), vérifier les déviations sur les deux FDAI, puis V43 E avec 0 E 0 E 0 E pour recentrer.

## V65, optique de pré-lancement

Utilisé pendant P02 pour sélectionner **P03** (vérification optique de l'alignement de la plate-forme avant le lancement). En dehors de P02, OPR ERR. Voir la fiche P03.

## V92, test de performance de l'IMU

- **Guide (COLOSSUS 3) :** V92 est inutilisé dans le CMC. Dans le LGC, V92 lance le test de performance de l'IMU (P07).
- **AC Electronics (COLOSSUS 2A) :** « Start IMU performance tests (ground use) ». La carte COLOSSUS dit de même : « Démarre un test de performance IMU (P07) ».
- Usage au sol, par les spécialistes. Je n'ai pas de procédure équipage.

## Alarmes (récapitulatif)

| Code | Signification | Verbe |
|---|---|---|
| 00115 | OPTICS MODE pas sur CMC | V41 N91 |
| 00117 | Optiques non disponibles | V41 N91 |
| 00206 | Mise à zéro non permise en alignement grossier avec blocage de cardan | V40 |
| 00211 | Angles de cardan à plus de 2° des angles voulus après l'alignement grossier | V41 N20 |

## Programmes et routines liés

**R50** (alignement grossier calculé, appelé par P52 et P54), **R55** (torquage des gyros calculé), **P51, P52, P53, P54**, **P03**, **R03** (DAP), **V46** (activer le DAP), **V16 N20, N22, N91**, **V33**.

*Remarques :*
- **Syntaxe de V40 :** le guide écrit « Verb 40 » (extended verb 10.2.1) et « V40 N20 » dans les tableaux du LM ; l'Exploite DSKY donne V40 N20. Je note donc V40 N20.
- Le guide recommande de ne pas se servir de V41 N20 pour déterminer l'orientation : seules P51 et P53 le font.
