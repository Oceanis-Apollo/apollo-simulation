# R22, Rendezvous Tracking Data Processing Routine

R22 traite les mesures de suivi de rendez-vous, **marques optiques** et **distances VHF**, et met à jour le vecteur d'état désigné. Elle est lancée par le mode rendez-vous de **P20** et tourne tant que ce mode n'est pas terminé. Elle n'a pas de commande DSKY propre.

## Ce qu'elle fait

- Traite les marques optiques (SXT par R21, COAS par R23) et les distances VHF.
- Met à jour le vecteur d'état **désigné par l'indicateur de vecteur d'état** : le LM par défaut, le CSM si on a tapé **V81 E** ; **V80 E** reprend le LM.
- Calcule l'écart de mise à jour. S'il est excessif, elle interrompt l'affichage en cours par un **affichage prioritaire V06 N49**.

## Distances VHF

| Commande | Effet |
|---|---|
| **V87 E** | Positionne l'indicateur VHFRFLAG : R22 accepte les distances VHF |
| **V88 E** | Remet VHFRFLAG à zéro : R22 n'accepte plus les distances VHF |

VHFRFLAG est positionné automatiquement pendant MINKEY. Dans les autres cas, il est remis à zéro à chaque V37 E xx E, donc il faut taper V87 E après chaque changement de programme pour reprendre les distances VHF.

## Mise à jour excessive : V06 N49

| Registre | Contenu |
|---|---|
| R1 | Écart de distance ΔR, en n. mi. |
| R2 | Écart de vitesse ΔV, en ft/s |
| R3 | Code de source : 1 = optique, 2 = distance VHF |

Après un délai de 2 s (affichage prioritaire), **PRO** incorpore la donnée ; **V32 E** la rejette.

## Compteur de marques

N45, R1 (affichage V16 N45) : nombre de marques traitées par R22. Les deux chiffres de gauche comptent les marques VHF, ceux de droite les marques optiques.

## Voyant TRACKER (AC Electronics)

Il s'allume quand R22 lit la distance VHF et que le signal DATA GOOD manque, ou que l'indicateur UPDATE est remis à zéro. **V88 E** coupe la partie VHF de R22 (le texte d'AC Electronics sur l'extinction du voyant est partiellement illisible).

## Alarmes

Aucune alarme propre à R22 pour le CSM dans mes sources ; les alarmes 00525 et 00526 de la liste du guide concernent la version LM de P20. Pour la liste générale, voir la fiche P20.

## Redémarrage

Pas de règle propre à R22 dans le guide.

## Programmes et routines liés

**P20** (la lance), **R21** et **R23** (fournissent les marques optiques), **R52, R61**, **V80, V81, V87, V88, V93** (réinitialisation de la matrice W), **V16 N45**.

*Remarques :*
- Le guide indique que pour que les marques soient incorporées, l'indicateur UPDATE doit être positionné ; le texte où il est dit quand il est remis à zéro est incomplet dans mon extraction.
- Je n'ai pas cherché d'organigramme de R22 pour le CSM.
