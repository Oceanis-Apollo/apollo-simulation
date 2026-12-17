# P34, Transfer-phase Initiation (TPI)

P34 cible la manœuvre d'initiation du transfert (TPI) du CSM actif, début de la phase de transfert du rendez-vous. Dans la trajectoire nominale, TPI ouvre le rendez-vous direct (P34 puis P35). Avec le plan de vol concentrique, P34 suit la séquence coelliptique (CSI, CDH), qui donne des orbites coelliptiques et un angle d'élévation E particulier entre la ligne de visée actif-passif et la direction +X du repère de verticale locale.

À l'heure du TPI, la phase de transfert commence ainsi :
- la vitesse de rapprochement est faible ;
- les variations de l'angle de ligne de visée sont prévisibles ;
- la poussée du TPI est presque alignée sur la ligne de visée ;
- le ΔV en ft/s vaut à peu près le double de la différence d'altitude entre les orbites en n. mi.

Cela permet de surveiller facilement le transfert et à l'équipage de reprendre la main si le calculateur tombe en panne.

P34 travaille avec P20 (option 0 ou 4) en arrière-plan et prépare une poussée exécutée par P40 ou P41. Pendant P34, l'équipage peut demander des solutions préliminaires, qui interrompent momentanément l'incorporation des mesures de navigation ; elle cesse définitivement à la demande de la solution finale.

## Deux phases de calcul

1. **Phase 1 :** soit le programme cherche l'heure du TPI où l'angle E voulu existe (option E), soit il calcule l'angle E existant à l'heure donnée (option temps).
2. **Phase 2 :** à partir de E, de l'heure et de CENTANG, un calcul de Lambert donne la manœuvre d'interception. Le vecteur cible est déterminé soit de façon conique (rapide), soit avec un nombre choisi de décalages de précision.

## Conditions d'emploi

- **P20** en arrière-plan : V37 E 34 E le lance si besoin. P20 demande une IMU alignée, mais pas P34.
- **Après P33** : l'heure du TPI affichée est celle calculée par P33 (ou celle saisie en P32 si une alarme 00611 de P33 a été ignorée). Si P34 est le premier programme de ciblage choisi (rendez-vous direct), l'heure doit être chargée.
- Les marques optiques peuvent être prises pendant tout affichage clignotant de P34, les marques VHF s'accumulent pendant tout le programme. Elles ne sont incorporées que pendant les affichages initiaux N55 et N37 et pendant N45 et N81 précédant la demande du calcul final.
- Avec MINKEY, les valeurs de réinitialisation de la matrice W deviennent 2000 ft et 2 ft/s.

## Entrées

| Entrée | Affichage | Contenu | Valeur normale / remarques |
|---|---|---|---|
| 1 | V06 N37 | Heure d'allumage du TPI (GET) | Valeur de P33 si P33 a tourné. Avec l'option E, c'est la première estimation de la recherche ; avec l'option temps, c'est l'heure réelle du TPI |
| 2 | V06 N55 R1 | NN : nombre de décalages de visée (précision), 0 = conique | 00000 recommandé en orbite lunaire (rapide, aussi précis qu'un décalage dans la sphère lunaire). 00002 recommandé en orbite terrestre (aplatissement). Tout nombre positif donne les décalages de précision |
| 3 | V06 N55 R2 | E : angle d'élévation voulu | 000,00° par défaut, soit l'option temps : P34 calcule la manœuvre pour l'heure saisie. Si E est non nul, P34 cherche l'heure où l'angle E existe, avec l'entrée 1 comme première estimation |
| 4 | V06 N55 R3 | CENTANG : angle central parcouru par le véhicule passif entre le TPI et l'interception | 130,00°, à régler selon les procédures de mission |

Chaque affichage se termine par PRO. Pour modifier une valeur, taper d'abord le verbe de chargement approprié (V25 E pour N37 ; V22 E ou V23 E pour N55, d'après les mentions de l'ordinogramme).

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V37 E 34 E, puis procédures d'initialisation de P20 | |
| 2 | V06 N37 clignotant : heure d'allumage du TPI | Vérifier ou charger ; PRO |
| 3 | V06 N55 clignotant : NN, E, CENTANG | Vérifier ou charger ; PRO |
| 4 | V16 N45 : marques, temps avant l'allumage, R3 = −00001 | Prendre des marques. V32 E : cycle préliminaire. PRO : calcul final |
| 5 | Calcul. Marques non incorporées pendant celui-ci. Si E non nul : recherche de l'heure | Si le calcul échoue : alarme 00611 (voir plus bas) |
| 6 | Option temps : V06 N55 avec E calculé (R1 et R3 reprennent les entrées). Option E : V06 N37 avec l'heure du TPI calculée | PRO |
| 7 | V06 N58 : R1 altitude du périgée (n. mi.), R2 ΔV du TPI (impulsion initiale), R3 ΔV du TPF (impulsion finale), tous en ft/s | PRO |
| 8 | V06 N81 : ΔV du TPI en repère de verticale locale (X, Y, Z, ft/s) | PRO. V25 E pour redéfinir les composantes de la poussée suivante |
| 9 | V16 N45 clignotant : R3 = MGA au TPI | Si le dernier calcul était préliminaire, attendre quelques marques et demander le final ; sinon, PRO termine P34 par R00 |

Pour consulter le ΔV en coordonnées de ligne de visée, taper V06 N59 E sur V16 N45 à la fin d'un cycle de calcul. L'axe X (LOS) est la ligne de visée actif-passif, Y (LOS) est perpendiculaire à X dans le plan de X (LOS) et de Y (LV), et Z (LOS) complète le trièdre direct. Pour le repère de verticale locale, voir la fiche P20 ou le guide (5.1.5).

### Sorties de V16 N45

- **R1** : marques cumulées depuis la dernière réinitialisation de la matrice W (VHF, optiques).
- **R2** : temps restant avant l'allumage du TPI pour la navigation et le calcul final.
- **R3** : −00001 avant le calcul final ; −00002 après, si l'orientation de l'IMU est inconnue ; sinon l'angle de cardan moyen (positif) à l'heure du TPI.

### Rendez-vous MINKEY

Avec MINKEY et l'option temps choisie, le calcul final calcule l'heure du TPI, puis laisse l'équipage la remplacer par l'heure calculée par le LM (LM actif) ou valider (PRO) l'heure calculée (CSM actif). Un calcul de E suit dans les deux cas.

## Alarme 00611 et limites

L'alarme 00611 (V05 N09) est la seule alarme probable de P34 : la routine ne trouve pas l'angle E voulu (par exemple différence d'altitude trop petite). Ses causes sont décrites dans la fiche P33 ; en principe, elle devrait avoir lieu en P33, où l'équipage a plus de temps. Entre CDH et TPI, la recherche itérative est généralement trop longue pour être refaite plus d'une fois.

**Recommandation du guide :** recycler par V32 E, choisir l'option temps (E = 00000) et laisser les autres entrées inchangées. **L'option temps donne toujours une solution de rendez-vous.**

## Redémarrage

P34 est protégé contre les redémarrages. Un redémarrage coûte du temps (au plus celui d'un calcul final), pas de précision.

## Programmes et routines liés

- **P33** (avant), **P35** (correction à mi-transfert), **P74** (version LM), **P36** (changement de plan).
- **P20** (marques), **P40, P41** (exécution), **R30, R31**.

*Remarques :*
- Les tables d'entrées et de sorties ont été lues sur les pages du PDF : l'ordre des affichages vient du texte et du tableau de sorties.
- Le guide mentionne V22 E et V23 E sur l'ordinogramme pour recharger NN et CENTANG ; la règle générale (verbe de chargement approprié) est reprise ici.
- Les anciens documents (Exploite DSKY) décrivent P34 comme début de rendez-vous en orbite lunaire, sans détail.
