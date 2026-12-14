# P76, LM Target-ΔV

P76 informe le CMC que le LM a changé d'orbite en exécutant une poussée. Le CMC met à jour le vecteur d'état du LM qu'il garde en mémoire, d'après les paramètres de la poussée. Il s'emploie après chaque manœuvre du LM, pour que P20 travaille avec un vecteur d'état du LM correct.

## Entrées

| Entrée | Affichage | Contenu |
|---|---|---|
| 1 | V06 N33 | Heure d'allumage de la manœuvre du LM (GET). L'heure affichée est celle de la dernière manœuvre ciblée |
| 2 | V06 N84 | ΔV impulsionnel de la manœuvre du LM (X, Y, Z, ft/s) en repère de verticale locale du véhicule en orbite |

Les paramètres viennent du LM par liaison vocale (équipage du LM). Si P76 est appelé par le contrôleur MINKEY, ils sont fournis par le CMC : ils sont à comparer avec les valeurs transmises par le LM. Si c'est le CSM qui a fait la manœuvre, ou si le ΔV de P36 était nul, N84 affiche des zéros.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 76 E (ou appel automatique par MINKEY) | |
| 2 | V06 N33 clignotant : heure d'allumage | PRO si c'est l'heure où le LM a fait la manœuvre. Sinon V25 E, charger l'heure correcte, puis PRO |
| 3 | V06 N84 clignotant : composantes du ΔV | PRO si correctes. Sinon V2x E (V21, V22 ou V23 selon le registre), charger la valeur correcte, puis PRO |
| 4 | Fin | Le vecteur d'état du LM est mis à jour. Toute marque restant dans le tampon est invalidée. Le programme se termine par R00 et V37 clignote : V37 E puis le programme suivant |

## Consignes

- Appeler P76 **le plus près possible** de l'heure de la manœuvre du LM. **Aucune marque ne doit être prise** entre la manœuvre du LM et P76, sinon le vecteur d'état du LM n'est pas valide pour la navigation de P20.
- Après P76 et un nouveau programme, R30 (V82) affiche les nouveaux paramètres orbitaux du LM.
- En MINKEY, P76 est appelé après chaque manœuvre du rendez-vous et après P36 si le ΔV de P36 est nul. Si le SPS ou les propulseurs RCS en translation du CSM ont servi, P76 affiche une mise à jour nulle ; sinon la mise à jour est le ΔV (LM) calculé par P31, P32 (avec la composante hors plan), P36, P73, P74 ou P75 modifiés.

## Redémarrage

P76 est protégé contre les redémarrages.

## Programmes et routines liés

- **P72 à P75** (ciblage des manœuvres du LM), **P20** (navigation), **P77** (équivalent pour le CM), **R30** (V82).

*Remarques :*
- Le texte du guide appelle N84 « ΔV(OV) » ; je l'ai décrit comme un repère de verticale locale (« local vertical axes of the orbiting vehicle »).
- P76 existe aussi dans le LGC (mise à jour du vecteur du CSM), non traité ici.
