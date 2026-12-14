# P72, LM Coelliptic Sequence Initiation

P72 est la version de P32 pour une manœuvre CSI exécutée par le **LM** : le véhicule actif est le LM, le véhicule passif est le CM. Les entrées, les affichages et la façon de s'en servir sont ceux de P32 ; seule change l'identité du véhicule actif. Voir la fiche P32 pour le détail.

## Quand l'utiliser

Le CMC ne s'en sert que si le radar de rendez-vous du LM est défaillant. Le programme calcule alors les paramètres de poussée du LM ; ils sont transmis par voix au LM et servent d'entrées au programme de ciblage correspondant du LGC (P30 en ΔV externe).

## Séquence

Identique à P32 :

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 72 E, puis initialisation de P20 | |
| 2 | V06 N11 : heure d'allumage CSI | Charger ou valider ; PRO |
| 3 | V06 N55 : N, E, CENTANG (00001 ; 208,30° ; 130,00°) | Valider ; PRO |
| 4 | V06 N37 : heure du TPI | Valider ; PRO |
| 5 | V16 N45 : marques, TFI, MGA | Marques ; V32 E : préliminaire ; PRO : final |
| 6 | V06 N75, N90, N81, N82 (N75 et N82 absents en MINKEY) | Valider ; noter N90 et N81 pour les transmettre au LM |
| 7 | V16 N45 | PRO termine le programme |

Le ΔV de N81 est celui du LM. Pour un calcul final avant l'heure CSI : de 9 à 12 minutes avant, avec au moins 3 minutes de calcul.

## Alarmes

Mêmes codes que P32 (00600 à 00606). Le guide précise que **l'alarme 00600 n'apparaît pas en P72 avec les mêmes entrées** : quand P32 la donne, une solution est de faire faire la CSI par l'autre véhicule, c'est-à-dire de passer en P72. Dans ce cas, des alarmes 00601 ou 00602 sont envisageables, et il faudrait alors une manœuvre ciblée par le sol.

## Mise à jour du vecteur d'état du LM

Après la poussée du LM, appeler P76 (ΔV de la manœuvre voulu par le LM) pour que le CMC mette à jour le vecteur d'état du LM. En MINKEY, le CMC appelle P76 lui-même après chaque manœuvre.

## Redémarrage

Même règle que P32 : le programme est protégé contre les redémarrages (à confirmer pour P72, le guide l'indique pour P32).

## Programmes liés

- **P32** (version CSM), **P73**, **P74**, **P75**, **P76**, **P20**, **P36** et **P31** (qui n'ont pas de version LM).

*Remarques :*
- Le guide ne consacre à P72 à P75 qu'un paragraphe de renvoi : « identiques à P32 à P35, sauf que le véhicule actif est le LM ».
- Le détail de la table de compatibilité avec P20 est illisible dans le texte extrait ; la ligne P72 à P75 semble compatible avec les cinq options.
- Les anciens documents (Exploite DSKY) disent que P72 et P75 sont réalisés par le vaisseau passif (« poursuivi »).
