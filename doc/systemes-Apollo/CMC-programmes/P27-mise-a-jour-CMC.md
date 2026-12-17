# P27, CMC Update

P27 insère des données de mise à jour dans le CMC, soit par liaison montante numérique depuis le sol, soit par saisie au DSKY. Il sert surtout à mettre à jour le vecteur d'état du CSM et du LM, la REFSMMAT, la poussée externe, ou l'horloge du CMC. Toute séquence de commandes que le sol envoie par la liaison montante peut aussi être saisie par l'équipage au DSKY. Le sol pourrait en principe dicter les données par la voix et l'équipage les saisir, mais c'est improbable. L'emploi le plus probable de la saisie manuelle est la correction de données reçues par liaison montante.

Le programme s'appelle par l'un de quatre verbes étendus, saisis par l'équipage ou envoyés par le sol.

## Les quatre verbes d'entrée

| Verbe | Rôle | Capacité |
|---|---|---|
| V70 E | Mise à jour de l'heure de décollage | Deux nombres octaux de cinq chiffres (double précision) |
| V71 E | Mise à jour d'un bloc contigu de mémoire effaçable | 1 à 18 mots consécutifs, dans la même banque EBANK |
| V72 E | Mise à jour dispersée | 1 à 9 mots individuels, non consécutifs |
| V73 E | Incrément ou décrément de l'horloge du CMC | Deux nombres octaux de cinq chiffres (double précision) |

## Conditions d'emploi

- Le mode majeur du CMC avant d'entrer dans P27 doit être P00, P02, ou P20 (options 1, 2 ou 5).
- Aucun autre verbe étendu, affichage de marquage ou affichage prioritaire ne doit être actif. Sinon, le DSKY n'est pas disponible, le voyant OPR ERR s'allume, et P27 s'arrête ; il faut relancer.
- Pour une mise à jour par liaison montante, l'équipage met l'interrupteur UP TLM sur ACCEPT. Si le programme interrompu n'est pas l'un de ceux ci-dessus, P27 allume OPR ERR, éteint UPLINK ACTY, et l'équipage met l'interrupteur sur BLOCK : le CMC revient automatiquement au programme interrompu.
- La mise à jour manuelle suit la même procédure que celle par liaison montante, avec les fonctions de l'équipage exécutées depuis le sol.

## Mise à jour d'un bloc (V71)

V71 sert surtout à charger :
- le vecteur d'état CSM/LM ;
- la REFSMMAT désirée ;
- la REFSMMAT ;
- le ΔV externe ;
- le ΔV externe de rétrofusée ;
- une mise à jour de rentrée ;
- le vecteur du site d'atterrissage.

### Séquence de touches

| Étape | Affichage DSKY | Action de l'équipage | Remarque |
|---|---|---|---|
| 1 | | V71 E | Appel de P27. |
| 2 | V21 N01 clignotant : R3 contient l'adresse (ECADR) où l'indice sera chargé | Saisir l'indice, soit un nombre octal à 2 chiffres, puis E | L'indice est le nombre total (en octal) de valeurs à charger, entre 3 et 24 octal. Vérifier à l'écran (R1) avant E. En cas d'erreur avant E, CLR et ressaisir. |
| 3 | V21 N01 clignotant | Saisir l'adresse EBANK du premier mot du bloc (AAAA), puis E | Voir le format de l'adresse ci-dessous. |
| 4 | V21 N01 clignotant, une fois par valeur : R3 donne l'adresse de la donnée, R1 la valeur chargée | Saisir chaque donnée octale (xxxxx) puis E | Un compteur s'incrémente à chaque donnée. |
| 5 | V21 N02 clignotant : demande d'acceptation ou de modification | V33 E pour accepter, V34 E pour annuler ; ou un identifiant octal à 2 chiffres puis E pour corriger une donnée | La dernière donnée chargée fait passer à V21 N02. |
| 6 | | Après correction, de nouveau V33 E | P27 transfère alors les données. |

**Format de l'adresse (AAAA, ECADR).** Les bits 1 à 8 donnent l'adresse relative (0 à 377 octal) dans la banque EBANK, et les bits 9 à 11 le numéro de la banque (0 à 7). Toutes les données d'un chargement doivent tenir dans la même banque : l'adresse relative plus l'indice moins 3 doit être inférieure ou égale à 377 octal. Exemple du guide : banque 3, adresse relative 306 octal : le CMC reçoit 1706.

**Capacité.** 22 octal (18 en décimal) valeurs au plus pour V71, car le tampon d'entrée a une capacité de 24 octal mots, qui doivent inclure l'indice et l'adresse de départ.

### Indices et adresses des mises à jour courantes

Ces valeurs viennent de la fiche COLOSSUS des anciens documents. Elles dépendent de la version du logiciel et ne figurent pas dans le guide E-2448.

| Mise à jour | Indice (octal) | Adresse (octal) |
|---|---|---|
| Vecteur d'état CSM/LM | 21 | 1501 |
| REFSMMAT désirée | 24 | 0306 |
| REFSMMAT | 24 | 1735 |
| ΔV externe | 12 | 3404 |
| ΔV externe de freinage | 16 | 3400 |
| Mise à jour de rentrée | 06 | 3400 |
| Cible Lambert | 15 | 3412 |
| Vecteur du site d'atterrissage | 10 | 2025 |

Pour le vecteur d'état, la fiche signale une donnée supplémentaire dans le tampon, en 306 : 1 pour le vaisseau piloté en sphère d'influence terrestre, 2 pour le vaisseau piloté en sphère d'influence lunaire, 77775 pour l'autre vaisseau en sphère lunaire, 77776 pour l'autre vaisseau en sphère terrestre.

*Remarques :*
- La fiche COLOSSUS place le tampon à partir de l'adresse 304 : l'indice en 304, la première adresse en 305, puis les données à partir de 306. Le tutoriel décrit un transfert de vecteur d'état affiché de 304 à 324.
- Si, pendant le chargement, on saisit 00006 en R1, l'adresse (R3) s'incrémente sans changer la valeur de la cellule : c'est une indication de la fiche COLOSSUS, non du guide.

## Mise à jour dispersée (V72)

Même principe que V71, avec un format différent : l'indice, puis des couples adresse et donnée.

| Étape | Affichage DSKY | Action de l'équipage |
|---|---|---|
| 1 | | V72 E |
| 2 | V21 N01 clignotant | Indice (nombre octal impair, entre 3 et 23 octal), puis E |
| 3 | | AAAA E, xxxxx E, puis les couples suivants |
| 4 | V21 N02 clignotant | V33 E pour accepter, V34 E pour annuler |

L'indice doit toujours être impair, car il inclut l'indice lui-même et les couples adresse et donnée. Si l'indice est pair au contrôle après V33 E, P27 rejette toutes les données et se termine. Le nombre maximal de valeurs est 11 octal (9 en décimal), car les 24 octal mots disponibles doivent inclure l'adresse de chaque donnée et l'indice.

## Heure de décollage (V70) et horloge (V73)

| Verbe | Effet |
|---|---|
| V70 E | Charge l'heure de décollage. Le CMC augmente TEPHEM (heure d'éphéméride) et diminue l'horloge du CMC, l'heure du vecteur d'état du CSM et celle du vecteur d'état du LM. |
| V73 E | Incrémente ou décrémente l'horloge du CMC uniquement. |

Séquence commune : saisir xxxxx E puis xxxxx E (deux données successives en R1). Après E, P27 affiche V21 N02 clignotant avec R1 et R2 vides et R3 contenant l'adresse où l'identifiant serait chargé en cas de correction. Pour corriger, l'équipage saisit l'identifiant octal à 2 chiffres (01 ou 02), puis P27 clignote V21 N01 pour la nouvelle valeur. Un identifiant inacceptable est ignoré et V21 N02 continue de clignoter.

P27 vérifie que le temps en double précision peut être soustrait de l'horloge sans dépassement. Si ce n'est pas possible, le voyant OPR ERR s'allume.

Pour V73, le guide indique qu'aucun retard n'est causé quand la routine d'intégration orbitale est en cours (la phrase est tronquée dans le texte extrait). Pour V70, voir plus bas.

## Après V33 E

- **V71 et V72.** P27 vérifie si les données du vecteur d'état sont utilisées par la routine d'intégration orbitale. Si oui, les instructions de P27 sont retardées jusqu'à la fin de l'intégration. Un écran affichant P27, une inversion du bit VERIFLAG de FLAGWRD7 confirmée par le sol et l'absence d'OPR ERR indiquent que la fin de P27 est retardée. Pendant le transfert, l'usage du vecteur d'état est inhibé pour éviter d'utiliser un vecteur partiellement mis à jour.
- **Fin.** P27 débloque les routines, éteint le voyant UPLINK ACTY et rétablit le programme interrompu. Au DSKY, on revient à P00 ou P02.

*Remarques :*
- Dans le guide, V33 E équivaut d'habitude à PRO. Pour V21 à V23, PRO n'est pas accepté même pour un chargement manuel, mais PRO l'est pour le verbe V33.
- Le guide ne donne pas la durée du retard possible.

## Mise à jour par liaison montante

Dans le simulateur, le tutoriel décrit la procédure suivante, activée depuis le Project Apollo MFD :

1. mettre le CMC en attente (V37 E 00 E) ;
2. mettre les interrupteurs UP TLM sur ACCEPT (les documents les placent sur les panneaux 2 et 122) et UP VOICE BU (panneau 3) sur DATA ;
3. régler PCM BIT RATE sur HIGH en bonnes conditions de réception ;
4. déclencher le transfert dans le MFD (bouton SV, deux fois) : le voyant UPLINK ACTY s'allume, COMP ACTY indique l'activité du CMC, et le DSKY affiche P27 V21 N01 avec la référence en R3 (de 304 à 324) et la valeur en R1 ;
5. à la fin, le CMC revient en P00 ; remettre PCM BIT RATE sur LOW et UPTLM sur BLOCK.

Le CMC reçoit des caractères de clavier encodés en mots de liaison montante, avec triple redondance. Si le CMC reçoit un mot mal codé pendant le chargement, il prévient le sol par le bit 4 de FLAGWRD7, transmis par la liaison descendante. Le sol envoie alors un mot de correction, puis ERROR RESET (RSET au DSKY n'aurait aucun effet), éventuellement suivi de CLEAR, puis reprend l'envoi au premier chiffre des cinq chiffres octaux en cours. Il est bon de finir chaque message par KEY RELEASE.

## Alarmes et erreurs

Aucune alarme de programme n'est associée à P27. Le voyant OPR ERR s'allume dans trois cas :
- l'équipage tente d'entrer dans P27 alors qu'un autre verbe étendu, un affichage de marquage ou un affichage prioritaire est actif ;
- le programme interrompu n'est pas P00, P02 ou P20 (options 1, 2, 5) ;
- l'incrémentation (V73) ou la décrémentation (V70) provoquerait un dépassement de l'horloge du CMC.

P27 éteint alors UPLINK ACTY et rétablit le programme interrompu.

Pour une saisie erronée de l'indice déjà validé par E, le seul remède est de terminer la mise à jour (V34 E) et de relancer le verbe.

## Redémarrage

P27 est protégé contre les redémarrages après la vérification des données par le sol, sauf dans deux petites fenêtres : pendant les mises à jour d'horloge (V70 et V73), et juste après la vérification. Les consignes du guide :
- si un redémarrage survient pendant une mise à jour de l'horloge, vérifier l'horloge avec soin à la fin de P27 ;
- si le redémarrage survient avant la vérification des données, l'équipage doit resélectionner P27 ;
- si le redémarrage survient juste après la vérification par le sol, l'équipage vérifie que les données de la liaison montante ont été traitées.

## Programmes et verbes liés

- **P00, P02, P20 :** les seuls programmes d'où P27 peut être appelé.
- **P30 :** le ΔV externe et l'heure d'allumage peuvent venir de P27.
- **V33 :** acceptation des données ; **V34 :** annulation.
- **V36 :** redémarrage du CMC, suivi de P27 pour remettre à jour le vecteur d'état.
