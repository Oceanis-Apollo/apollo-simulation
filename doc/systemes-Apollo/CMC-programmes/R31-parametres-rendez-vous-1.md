# R31, Rendezvous Parameter Display No. 1

R31 calcule et affiche la distance et la vitesse de rapprochement entre le CSM et le LM, ainsi que l'angle thêta (θ). On l'appelle avec **V83 E**. Thêta est l'angle entre l'axe X du CSM et le plan horizontal local, référencé à la direction du vol.

## Utilisation

Aucune saisie.

| Étape | Affichage | Action |
|---|---|---|
| 1 | V83 E | |
| 2 | V16 N54 : R1 distance (n. mi.), R2 vitesse de rapprochement (ft/s, ± signe), R3 thêta (°) | Surveiller. L'affichage se rafraîchit en boucle |
| 3 | | PRO ou V34 E pour terminer R31 |

Si un autre verbe étendu, un affichage de marque ou un affichage prioritaire est actif, le voyant OPR ERR s'allume et R31 ne démarre pas (RSET, puis terminer l'autre fonction et recommencer).

## Calcul

R31 prend les vecteurs d'état du LM et du CSM, les extrapole à l'heure voulue, puis calcule la distance, la vitesse de rapprochement et thêta :
- si AVERAGEG ne tourne pas, l'heure est l'heure présente ;
- si AVERAGEG tourne, c'est l'heure d'AVERAGEG.

Si l'indicateur de surface est positionné (LM sur la Lune), le vecteur d'état du LM est extrapolé différemment ; le guide ne détaille pas ce cas.

## À quoi ça sert

- **ORDEAL :** l'Exploite DSKY présente V83 comme l'affichage servant à régler l'ORDEAL. Thêta indique l'attitude du CSM par rapport à l'horizon.
- **Rendez-vous final :** P79 appelle R31 (V16 N54 toutes les 2 s) pour suivre la distance, la vitesse et thêta.
- **P47 :** V83 est utilisable pendant le moniteur de poussée.

## Redémarrage et alarmes

Le guide n'indique ni alarme ni règle de redémarrage propres à R31.

## Routines liées

**R34** (même principe, angle phi par rapport à la ligne de visée du sextant), **R30**, **P47**, **P79**.

*Remarques :*
- Distance en n. mi., vitesse en ft/s (guide). L'Exploite DSKY donne la distance « NM × 100 » et la vitesse « ft/s × 10 » : ce sont les mêmes valeurs, présentées en entiers.
- L'Exploite DSKY décrit R1 de N54 comme « distance horizon » ; je suis le guide, qui dit distance entre véhicules.
