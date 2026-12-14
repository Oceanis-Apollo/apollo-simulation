# P36, Plane Change Maneuver

**Version :** P36 n'apparaît pas dans la liste des programmes de COLOSSUS 2A (manuel AC Electronics). Il figure dans le guide E-2448 (COLOSSUS 3).

P36 cible un changement de plan (PC) du CSM, quand il faut des orbites coplanaires entre le CSM et le LM à la fin de la séquence coelliptique (CSI puis CDH). Le PC est normalement fait 90° après la CSI (trajectoire du CSM) : à ce point, le ΔVY imposé par P32 a créé un nœud.

Le CMC calcule l'heure du PC, 90° après la CSI, extrapole les vecteurs d'état du CSM et du LM à cet instant, puis calcule et affiche :
1. la distance hors plan du CSM par rapport au plan orbital du LM ;
2. la vitesse hors plan du CSM par rapport au plan du LM ;
3. la vitesse hors plan du LM par rapport au plan du CSM ;
4. le changement de vitesse nécessaire pour annuler la vitesse hors plan du CSM et obtenir des orbites coplanaires.

## Conditions d'emploi

- P20 en mode rendez-vous : V37 E 36 E le lance et affiche les procédures d'initialisation de P20 (manuelle ou MINKEY). Voir la fiche P20.
- En MINKEY nominal, P36 est appelé automatiquement par le contrôleur MINKEY (points de remise à zéro décrits dans le guide, paragraphe 4.2.1.2.6.1).
- Quand un PC est nécessaire, il est fait entre la dernière CSI et la CDH. Pour une HAM (P31), le ΔVY de P31 force aussi un nœud 90° après la HAM.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 36 E, puis initialisation de P20 | |
| 2 | V06 N33 clignotant : heure d'allumage du PC (GET), calculée 90° après la CSI affichée en N11 | PRO si correct ; sinon V25 E et charger l'heure, puis PRO |
| 3 | V16 N45 clignotant : marques (VHF, optiques), TFI (− avant l'allumage, + après), R3 = −00001 (pas le dernier passage) | Prendre des marques. V32 E : cycle préliminaire. PRO : cycle final |
| 4 | V06 N90 : R1 position hors plan du CSM (n. mi.), R2 vitesse hors plan du CSM, R3 vitesse hors plan du LM (ft/s) | Noter pour la transmission au LM. PRO |
| 5 | V06 N81 : ΔV (LV). R1 et R3 valent zéro ; R2 contient moins la vitesse hors plan du CSM affichée en N90 | PRO pour accepter |
| 6 | V16 N45 à nouveau | V32 E : recycler (retour à l'étape 4) ; PRO : passer à la solution finale |
| 7 | Affichages finals N90 puis N81 (mêmes formats) | Noter N90 ; PRO. V22 E pour changer la valeur de ΔVY (R2 de N81) |
| 8 | V16 N45 : R3 = angle de cardan moyen au PC (axe +X du CSM aligné sur la poussée initiale), ou −00002 si dernier passage et IMU non alignée | PRO pour quitter P36 |

Si la vitesse hors plan du CSM est inférieure à 0,1 ft/s, le ΔVY de N81 est mis à zéro d'office. Les marques cessent d'être incorporées dès le PRO à V16 N45.

## Pendant MINKEY

- Si le LM est actif, l'équipage remplace le ΔV calculé par zéro : le contrôleur MINKEY saute alors le programme de poussée.
- Un zéro dans les trois registres de N81 fait aussi sauter l'entrée en P52 qui suit P36.
- Un zéro dans le registre ΔVY de N81 peut provoquer l'alarme 01301 (argument d'arcsinus ou d'arccosinus trop grand) à V16 N45. Pour récupérer : RSET, puis PRO sur V16 N45.
- À la sortie de P36, les valeurs de réinitialisation de la matrice W deviennent 2000 ft et 2 ft/s.

## Alarmes

Aucune alarme propre à P36 dans le texte, hors le cas de 01301 ci-dessus.

## Redémarrage

Le texte extrait ne donne pas de règle propre à P36.

## Programmes et routines liés

- **P32, P33** (séquence coelliptique ; P36 s'insère entre CSI et CDH), **P31**, **P34**, **P35**.
- **P20**, **P40, P41** (exécution), **P52** (réalignement après PC selon MINKEY).
- P36 n'a pas de version LM : le même mouvement serait inutile côté LM.

*Remarques :*
- Le détail de la séquence MINKEY est dans le guide (tableau 4.2.1-IV), pas repris ici.
- Les anciens documents ne décrivent pas P36.
