# R03, Digital Autopilot (DAP) Data Load

R03 permet à l'équipage de charger et de vérifier les données dont le pilote automatique numérique (DAP) a besoin, et de choisir le pilote automatique de vol libre qui convient. On l'appelle avec **V48 E**. Après le chargement, une seule commande (V46 E) active le DAP approprié.

## Pourquoi l'utiliser

Le DAP ne calcule pas tout seul sa configuration. Il faut lui indiquer :
1. la masse du véhicule ;
2. le calage en tangage et en lacet du moteur SPS (qui dépend de la position du centre de gravité) ;
3. la configuration du véhicule (SIVB, CSM seul, etc.) ;
4. les propulseurs RCS utilisables (quels groupes de tuyères, lesquels servent au roulis et à la translation en X) ;
5. la zone morte et la vitesse de manœuvre.

Aucun pilote automatique n'a besoin de tout. Mais le calage en tangage et en lacet est important pendant les poussées SPS : il oriente la poussée à travers le centre de gravité, ce qui réduit les couples perturbateurs et les écarts d'attitude au départ. Des inerties exactes (calculées par le CMC d'après la masse et la configuration) réduisent la consommation d'ergols du DAP RCS.

Le DAP SPS (TVC) met à jour le calage en tangage et en lacet pendant les poussées SPS. Les manœuvres RCS et les pilotes automatiques de vol libre ne le font pas. De plus, aucun programme de bord ne recalcule automatiquement la masse et le calage quand la configuration change.

**R03 doit donc être exécuté après chaque changement de configuration du véhicule, et on le vérifie généralement avant chaque poussée.**

## Séquence

| Étape | Affichage | Action |
|---|---|---|
| 1 | V48 E | |
| 2 | V04 N46 clignotant : R1 et R2 contiennent les codes octaux de configuration (voir ci-dessous) | Contrôler ou changer (V21 E, V22 E : valeur, E), puis PRO |
| 3 | V06 N47 clignotant : R1 masse du CSM, R2 masse du LM (lb) | Contrôler ou changer, puis PRO. Le sol transmet habituellement ces valeurs |
| 4 | V06 N48 clignotant : R1 calage du moteur en tangage, R2 en lacet (° ; le guide donne des degrés, les anciens documents des degrés ×100) | Contrôler ou changer, puis PRO : R03 se termine |
| 5 | | **V46 E** pour activer le DAP voulu (si on passe d'une configuration à une autre) |

**PRO est obligatoire** sur N46 et sur N47 pour que les données chargées soient converties en paramètres du CMC. V34 E ne déclenche pas la conversion.

Au terme de R03, le CMC passe automatiquement d'un DAP RCS à un autre. En revanche, passer entre **pilote automatique de Saturn, DAP RCS et pas de DAP** exige V46 E.

## Codes de N46

R1 de N46 est un nombre octal de cinq chiffres ABCDE (A est le chiffre le plus à gauche) :

| Chiffre | Signification |
|---|---|
| A | Configuration du véhicule : 0 = pas de DAP ; 1 = CSM ; 2 = CSM + LM (montée + descente) ; 3 = SIVB ; 6 = CSM + LM (montée seule) |
| B | Groupe AC pour la translation en +X : 0 = ne pas l'utiliser, 1 = l'utiliser |
| C | Groupe BD pour la translation en +X : 0 = ne pas l'utiliser, 1 = l'utiliser |
| D | Zone morte : 0 = 0,5°, 1 = 5,0° |
| E | Vitesse de manœuvre : 0 = 0,05 °/s, 1 = 0,2 °/s, 2 = 0,5 °/s, 3 = 2,0 °/s |

Si B et C valent zéro, la translation se fait avec quatre tuyères (4-jet).

R2 de N46 est aussi un nombre de cinq chiffres ABCDE :

| Chiffre | Signification |
|---|---|
| A | Groupe pour le roulis : 0 = BD, 1 = AC |
| B | Groupe A : 0 = non utilisé, 1 = utilisé |
| C | Groupe B : 0 = non utilisé, 1 = utilisé |
| D | Groupe C : 0 = non utilisé, 1 = utilisé |
| E | Groupe D : 0 = non utilisé, 1 = utilisé |

Les groupes A et C ne peuvent pas être désactivés ensemble, ni B et D.

**Exemple** (valeurs données comme exemple par l'Exploite DSKY) : R1 = 11103 correspond à CSM, translation en +X avec AC et BD, zone morte 0,5°, vitesse 2,0 °/s ; R2 = 01111 correspond à roulis avec BD et les quatre groupes utilisés. Les masses de l'exemple : CSM 32 170 lb, LM 0 lb.

## Couper le DAP

Les anciens documents (Exploite DSKY, tutoriel NASSP) décrivent la coupure du DAP : placer CMC MODE sur FREE, puis V34 E, V48 E, V21 E avec la valeur 00000 dans R1 (une valeur nulle désactive le DAP), puis V46 E, puis V34 E. Elle sert par exemple pour orienter le vaisseau à la main. L'ordre exact de ces touches vient de ces seuls documents : à vérifier dans NASSP.

## Alarmes et conditions de refus

R03 n'a pas de code d'alarme propre. Le voyant OPR ERR s'allume, et R03 se termine, si au moment de V48 E :
- le DAP du SPS (TVC) est actif ;
- un verbe étendu est en cours ;
- ou un affichage prioritaire est présent sur le DSKY.

## Redémarrage

R03 **n'est pas protégé** contre les redémarrages. Après un redémarrage, l'équipage doit resélectionner R03 avec V48 E.

## Programmes et routines liés

**P40, P41** (R03 doit être fait avant), **P20** (R03 avant la sélection du programme, puis V46 E avant la première manœuvre), **R63** (R03 requis avant les manœuvres automatiques), **P15** (code de configuration 3 pour le SIVB, voir P15), **V46** (activation du DAP).

*Remarques :*
- Le tableau de codes vient de la page du guide (rendue en image, car le texte extrait est illisible).
- Le guide E-2448 donne N48 en degrés, l'Exploite DSKY en degrés multipliés par 100 : à vérifier à l'affichage dans NASSP.
- Les masses sont en lb dans le guide et dans l'Exploite DSKY.
