# P33, Constant Delta Altitude (CDH)

P33 cible la manœuvre CDH du CSM actif : une orbite qui reste à une distance radiale à peu près constante de l'orbite du véhicule passif. La CDH est ciblée après la CSI (P32), pour préparer la phase de transfert. Un éventuel changement de plan (P36) se place entre CSI et CDH.

P33 fait deux calculs :
1. **La manœuvre CDH**, purement analytique : un ΔV qui égalise la vitesse H-point (le long de la verticale locale) du véhicule actif à celle de l'orbite du passif, à l'heure de la CDH.
2. **Le temps du TPI**, par la routine pré-TPI : à partir de l'heure de TPI saisie en P32 (estimation de départ), elle cherche l'heure exacte où l'angle d'élévation E voulu existera après la CDH. Cela permet au pilote de planifier ses actions après la CDH.

## Conditions d'emploi

- P33 peut tourner seul (l'IMU n'a pas besoin d'être en fonctionnement) ou avec P20 (options 0 ou 4) en arrière-plan : les marques sont prises en compte pendant tout affichage clignotant sauf une alarme, jusqu'à la demande de calcul final.
- Si P32 n'a pas été terminé (par exemple à cause d'une alarme), il faut charger l'heure du TPI et E au premier affichage V16 N45 : V25 N37 E puis l'heure, et V22 N55 E puis l'angle d'élévation.
- Un calcul préliminaire est fait d'abord pour avoir une idée des caractéristiques de la manœuvre. Le calcul final se fait de 9 à 12 minutes avant l'allumage de la CDH, avec au moins 3 minutes de calcul.
- Les marques optiques prises par lots (optiques et VHF simultanés) : garder P33 sur V16 N45 jusqu'à la fin du lot, puis recycler ou demander le calcul final.
- Avec MINKEY, P33 est appelé automatiquement et règle les valeurs de réinitialisation de la matrice W à 2000 ft et 2 ft/s. L'affichage N75 n'est pas présenté en MINKEY.

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 33 E, puis procédures d'initialisation de P20 | |
| 2 | V06 N13 clignotant : heure d'allumage de la CDH (GET) | L'heure affichée est en général celle calculée en P32 : elle ne vaut que si le CSM a fait la CSI. Si c'est le LM qui l'a faite, charger l'heure de CDH du LM (V25 E). PRO |
| 3 | V16 N45 clignotant : R1 marques (VHF, optiques), R2 temps disponible avant l'allumage, R3 −00001 tant que le calcul final n'est pas fait | Prendre des marques. V32 E : calcul préliminaire. PRO : calcul final |
| 4 | Calcul (COMP ACTY). Les marques ne sont plus prises en compte pendant le calcul | |
| 5 | V06 N75 : R1 différence d'altitude à la CDH, R2 intervalle CDH/TPI, R3 écart entre l'heure du TPI calculée et celle saisie | PRO |
| 6 | V06 N90 : position et vitesses hors plan | Noter pour le LM ; PRO |
| 7 | V06 N81 : composantes du ΔV de la CDH (repère LV) ; R2 reprend la valeur hors plan de N90 (signe inversé) | PRO. V25 E pour modifier. La composante Y produit un anti-nœud à la CDH et un nœud 90° plus tard |
| 8 | V16 N45 : R3 = angle de cardan moyen à la CDH, ou −00002 si l'orientation de l'IMU est inconnue | Si c'était un calcul préliminaire, attendre quelques marques puis demander le final. Après un calcul final, un deuxième PRO termine P33 par R00 |

Après le final, on passe à P34 (ou P35) puis à P40 ou P41 pour exécuter la CDH.

## Lire N75

- **R1** : distance radiale à la CDH entre le véhicule actif et l'orbite du véhicule passif juste au-dessus ou en dessous. Elle est critique pour récupérer d'une alarme. Pour E supérieur à 180°, R1 doit être négatif ; pour E inférieur à 180°, positif.
- **R2** : temps entre CDH et TPI. Minutes affichées modulo 60. Une valeur négative (limitée à l'affichage 59:59) signifie que P33 a trouvé un TPI avant la CDH (voir plus bas). P33 accepte des valeurs inférieures à 10 minutes ou négatives sans alarme, alors que P32 exige plus de 10 minutes.
- **R3** : différence entre l'heure du TPI calculée et celle saisie. Une grande valeur indique en général que la navigation de rendez-vous après la CSI a fortement modifié l'estimation des vecteurs d'état, donc que la CSI était mal ciblée ou mal exécutée.

### Si R2 est négatif ou trop court

Le calculateur extrapole l'orbite après CDH en arrière comme en avant et peut accepter une solution où le bon angle E n'existe qu'avant la CDH. Dans ce cas, le guide recommande d'exécuter la CDH comme ciblée (en supposant le CSM actif), puis de sélectionner P34 avec l'option temps (E = 00000), l'heure du TPI étant fixée selon les procédures de mission.

## Alarme 00611

C'est la seule alarme probable de P33 : la routine pré-TPI ne trouve pas l'heure où l'angle E voulu existe. Elle s'affiche en V05 N09, clignotante.

- **PRO** termine le cycle sans nouvelle recherche. Un nouveau recyclage ou un calcul final redonnera probablement la même alarme si rien n'est changé. Le pilote exécute alors la CDH comme ciblée (avec la correction hors plan prévue) et sélectionne P34 avec l'option temps.
- **Corriger l'alarme**, si le temps le permet, rend les solutions des abaques valides, et les vitesses et angles après TPI plus familiers.

Quatre causes possibles : trop d'itérations parce que la différence d'altitude à la CDH est trop petite ; l'heure réelle du TPI est à plus de 30 minutes de l'heure saisie ; la différence d'altitude est incohérente avec E ; le véhicule actif est trop haut. P32 prévient des deux premières : si la différence d'altitude de la sortie 4 de P32 est inférieure à 5 n. mi. ou de mauvais signe, choisir P33 peu après la CSI.

Procédure de diagnostic : regarder d'abord R1 de N75.

| Constat | Action |
|---|---|
| R1 incohérent avec E | Ajouter 180° à E (R2 de N55) si E < 180°, retrancher 180° si E > 180° ; recycler |
| R1 cohérent mais inférieur à 5 n. mi. | V32 E et retrancher 5 minutes à l'heure de CDH (les orbites avant CDH convergent en général). Si l'alarme revient, regarder R1 : plus grand, retrancher encore 5 minutes ; plus petit, les orbites divergent, essayer une CDH plus tardive |
| R1 positif, supérieur à 5 n. mi., cohérent | L'heure réelle du TPI est à plus de 30 minutes de l'heure saisie |
| R1 négatif, supérieur à 5 n. mi., cohérent | Soit l'heure réelle du TPI est à plus de 30 minutes de celle saisie, soit le véhicule actif est trop haut |

Pour distinguer les deux derniers cas, suivre la progression du programme par V16 N38 E (heure associée aux vecteurs d'état utilisés par la routine pré-TPI). Le temps affiché augmente jusqu'à l'heure de TPI saisie, puis augmente encore si le TPI réel est postérieur, ou diminue s'il est antérieur. Si le véhicule est trop haut ou E incohérent, le programme n'itère pas après l'heure saisie. Si la différence d'altitude est trop petite, les heures oscillent vite après l'heure saisie ; si le TPI réel est loin, elles s'en éloignent beaucoup avant d'osciller. La routine avance par pas de 250 s au maximum.

- **Véhicule actif trop haut** : recycler et reculer ou avancer l'heure de CDH pour diminuer R1 (selon que R1 diminue ou augmente en recyclant).
- **TPI réel loin du TPI saisi** : déplacer l'heure du TPI (N37) vers l'heure réelle.

Les causes 2 et 4 viennent d'une CSI mal ciblée (mauvais vecteurs d'état) ou mal exécutée. Le calculateur ne le détecte qu'après un certain temps de navigation de rendez-vous après la CSI. Si les marques de P20 produisent de grandes mises à jour après CSI, s'attendre à une alarme 00611.

## Redémarrage

Un redémarrage pendant P33 ne coûte que du temps (au plus la durée du calcul final), pas la validité de la solution.

## Programmes et routines liés

- **P32** (avant), **P34**, **P35**, **P36** (changement de plan, avant CDH), **P73** (version LM).
- **P20** (marques), **P40, P41** (exécution), **R30, R31**.

*Remarques :*
- Les tableaux d'entrées et de sorties de P33 sont illisibles dans le texte extrait ; la fiche suit le déroulé du texte et de l'ordinogramme. Vérifier sur les pages du PDF si besoin.
- Le texte extrait est abîmé en plusieurs endroits du paragraphe sur les causes de 00611 : le sens de « ajouter ou retrancher 5 minutes » est à confirmer.
- Les anciens documents ne décrivent pas P33 en détail ; ils parlent d'un P33 « de modification d'orbite » qui ajuste périastre et apoastre en deux phases, ce qui n'est pas la CDH du guide.
