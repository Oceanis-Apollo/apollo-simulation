# P06, CMC Power Down

P06 fait passer le CMC du fonctionnement à la veille (standby), l'état normal du calculateur quand il ne sert pas. En veille, la consommation moyenne maximale descend de 70 W à 15 W selon le guide. Le programme a été conçu pour les périodes de vol libre et les périodes de repas et de sommeil. En pratique, la mise en veille du CMC n'est pas utilisée en nominal, contrairement à celle du LGC. L'exception est la mise hors énergie d'urgence du CMC pendant Apollo 13.

## Séquence de touches et affichages

| Étape | Affichage DSKY | Action de l'équipage | Ce qui se passe |
|---|---|---|---|
| Appel | | V37 E 06 E | P06 s'affiche. |
| Demande | V50 N25 clignotant, R1 = 00062 | Maintenir PRO enfoncée jusqu'à ce que le voyant STBY s'allume et que l'affichage s'éteigne | 00062 est un code de liste de contrôle : il demande la réponse de l'équipage. |
| Veille | DSKY éteint, STBY allumé | | Le CMC est en veille. |
| Retour au fonctionnement | | Maintenir PRO enfoncée jusqu'à l'extinction du voyant STBY | Le CMC est de nouveau en marche. |

Une fois P06 sélectionné, le CMC se met en veille à moins qu'un redémarrage ne soit effectué (V69 E) avant d'appuyer sur PRO. Après la sélection de P06, le CMC n'accepte plus une nouvelle demande de programme (V37 E xx E), un arrêt (V34 E), V33 E, ni ENTR en réponse à la demande de veille.

*Remarques :*
- Le tutoriel décrit un simple clic sur PRO pour passer en veille puis un autre pour la quitter. Le guide demande de maintenir la touche enfoncée dans les deux cas. Je suis le guide pour le matériel d'origine : le comportement du simulateur peut différer.
- Le tutoriel signale un comportement étrange : parfois le voyant STBY s'allume immédiatement et le DSKY ne s'efface pas. Pour s'en sortir, V37 E 00 E. De même, si P06 est tapé par erreur en P02, le voyant STBY s'allume aussitôt et PRO n'a pas d'effet : V37 E 00 E, puis V37 E 01 E pour revenir à P01 et P02.
- Ce contournement (V37 E 00 E) semble contredire le guide, qui dit que le CMC n'accepte plus de V37 après P06. Les deux informations sont à concilier ; je n'ai pas tranché.

## Restrictions et limites

- Si le CMC descend sous le niveau de puissance de la veille, il faut réinitialiser la mémoire effaçable par V36 E, puis mettre à jour les vecteurs d'état inertiels et le GET.
- La veille peut durer indéfiniment. Au-delà de 23,3 heures, le GET doit être mis à jour.
- L'alimentation de l'ISS ne doit normalement pas descendre sous la puissance de veille. En particulier, les disjoncteurs de chauffage de l'IMU (IMU HEATER) doivent rester fermés, sauf extrême urgence. Si les réchauffeurs sont coupés longtemps, la calibration de l'IMU n'est plus valable.

*Remarques :*
- Le guide donne 70 W en fonctionnement et 15 W en veille. Le manuel SC012 donne 115 W en fonctionnement et 15 W en veille. Les deux chiffres de fonctionnement sont à concilier.
- Le tutoriel recommande, pour économiser au maximum l'énergie, de couper aussi l'alimentation du calculateur avec les deux disjoncteurs du panneau 5 et d'éteindre le DSKY avec le bouton rotatif NUMERICS. C'est une consigne d'exercice du simulateur. Elle va plus loin que ce que permet le guide, qui exige de rester au niveau de la veille sous peine de réinitialisation par V36.

## Coupure d'urgence de l'IMU et du CMC

La procédure d'urgence du carnet coupe d'abord l'IMU, avec les deux disjoncteurs IMU du panneau 5 et le mode CMC sur FREE, puis tape V37 E 06 E pour mettre le CMC en veille. Les économies de courant indiquées dans la procédure sont de l'ordre de 6 A pour l'IMU et 3 A pour le CMC. Le guide cite la mise hors énergie d'urgence du CMC pendant Apollo 13 comme seul emploi réel de P06. Les valeurs en ampères sont celles notées dans la marge de la procédure du carnet ; elles ne sont pas vérifiées dans le guide.

## Redémarrage

Pendant l'initialisation, P06 est protégé contre les redémarrages : le voyant RESTART s'allume, mais le programme continue. Si le redémarrage survient après l'initialisation, l'équipage doit resélectionner P06. Ce point est particulièrement critique pour la mise en veille du LGC.

## Programmes et verbes liés

- **P00 :** attente, à ne pas confondre avec la veille. V37 E 00 E sert à en sortir en cas d'incident.
- **V36 :** redémarrage complet du CMC.
- **V69 :** redémarrage du calculateur.
- **P27 :** mise à jour du vecteur d'état et du GET après une veille longue.
