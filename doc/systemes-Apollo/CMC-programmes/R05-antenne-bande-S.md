# R05, S-Band Antenna Routine

R05 est la routine de l'antenne en bande S (communications avec la Terre) du CMC. On l'appelle avec **V64 E**. Le noun N51 affiche les deux angles de l'antenne à grand gain.

**Cette fiche est volontairement courte** : le guide E-2448 rév. 4 ne décrit pas R05. Les deux paragraphes qui lui sont consacrés (CMC et LGC) disent seulement qu'ils seront fournis « dans une révision ultérieure », et la table de sorties de R05 citée dans le sommaire n'est pas fournie dans le texte. Je n'invente pas le déroulement de la routine.

## Ce qu'on sait

| Élément | Contenu | Source |
|---|---|---|
| V64 E | Démarre la routine de l'antenne en bande S (R05) | Guide E-2448 (section des verbes étendus), carte COLOSSUS, AC Electronics |
| N51 | Angles de l'antenne en bande S : R1 tangage (alpha), R2 lacet (bêta), en degrés | AC Electronics ; la carte COLOSSUS dit « angles des deux cardans de l'antenne » |
| Refus | Si un verbe étendu est déjà en cours (verrou des verbes étendus), V64 n'est pas pris en compte et OPR ERR s'allume ; V64 pose lui-même ce verrou | Guide E-2448 |

## Ce qu'on ne sait pas

- Ce que fait exactement R05 (calcul des angles de pointage, commande de l'antenne, affichage continu ou ponctuel).
- Les entrées à fournir, l'enchaînement des affichages, les alarmes et le comportement au redémarrage.
- Si R05 est utile et implémenté dans NASSP : le tutoriel NASSP ne décrit que le réglage de l'antenne par les commutateurs (position C), pas V64.

*Remarques :*
- Pour compléter cette fiche, il faudrait une autre source (manuel d'exploitation du CMC ou GSOP). Dis-moi si tu en as une.
