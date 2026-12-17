# FLOAT BAGS, ballons de redressement du module de commande

Après l'amerrissage, le CM peut flotter la tête en bas. Trois ballons gonflés par des compresseurs le retournent. Le manuel les appelle « uprighting flotation bags » (système CM UPRIGHTING SYSTEM), le tableau les appelle **FLOAT BAG**. On ne s'en sert que si le CM est inversé, sinon on ne les touche jamais.

Il ne faut pas les confondre avec les ballons de flottabilité que les plongeurs de récupération fixent sous le vaisseau (tutoriel CSM 2).

Sources : manuel Block II (sections 2.9 et 2.11.4), manuel *Displays and Controls* (tableau 8), tutoriel CSM 2, checklists RETOUR DE MISSION, SERVITUDES, A08-002. Les repères numérotés (8, 278…) sont ceux des panneaux : voir MDC.md.

## Principe

L'effet est mécanique. Les trois ballons sont installés dans le nez du CM, sous les parachutes principaux. Gonflés, ils poussent vers le haut de façon asymétrique et créent un couple de redressement. Le tutoriel donne l'image : les trois efforts s'appliquent autour du centre de pivotement hydrodynamique, et la résultante, décalée, fait tourner la capsule jusqu'à ce qu'elle soit nez en haut.

| Commutateur | Ballon | Axe | Disjoncteur (panneau 8) |
|---|---|---|---|
| FLOAT BAG 1L | 1 | −Y | FLOAT BAG 1, batterie A |
| FLOAT BAG 2R | 2 | +Y | FLOAT BAG 2, batterie B |
| FLOAT BAG 3 CTR | 3 | +Z (centre) | FLOAT BAG 3, bus FLT/PL |

Chaque ballon fait environ **43 pouces** de diamètre et environ **24 pieds cubes** gonflé. Une soupape de décharge à **4,25 psi** est à l'entrée de chaque ballon. Une soupape de secours à **13,5 psi** est à la sortie de chaque compresseur.

Vu de dessus, les trois ballons gonflés ne sont pas symétriques (le tutoriel note qu'un ballon n'a pas de correspondant de l'autre côté), et la poussée est décalée : c'est ce qui donne le sens de rotation.

## Où sont les commandes

| Repère | Contenu |
|---|---|
| Tableau 8 | Trois commutateurs FLOAT BAG (1L, 2R, 3 CTR) et trois disjoncteurs FLOAT BAG 1, 2, 3 |
| Panneau 278 (baie RHEB) | Deux disjoncteurs UPRIGHTING SYSTEM COMPRESSOR 1 et 2 |

![Tableau 8 : commutateurs FLOAT BAG 1L, 2R, 3 CTR (FILL en haut, VENT en bas) et disjoncteurs FLOAT BAG (dessin Apollo 17)](img/floatbags-panneau8-dessin.png)

![Panneau 278 : UPRIGHTING SYSTEM COMPRESSOR 1 et 2 (dessin Apollo 17)](img/floatbags-panneau278.png)

| Commande | Positions | Rôle |
|---|---|---|
| FLOAT BAG 1L, 2R, 3 CTR | FILL (haut) / OFF (centre) / VENT (bas) | FILL : démarre les compresseurs et gonfle le ballon. VENT : arrête les compresseurs et ouvre la ligne de vidange du ballon |
| Disjoncteurs FLOAT BAG 1, 2, 3 | Armé / coupé | Alimentent les relais de commande de chaque ballon |
| Disjoncteurs UPRIGHTING SYSTEM COMPRESSOR 1 et 2 | Armé / coupé | Alimentent les deux compresseurs |

Les commutateurs sont à verrou à levier : il faut tirer le levier pour les déplacer. Le manuel dit qu'ils restent en **VENT jusqu'à l'amerrissage**.

Les relais sont alimentés par le bus d'après-amerrissage, les compresseurs par les bus batteries A et B.

## Utilisation

### Avant l'entrée atmosphérique

La checklist RETOUR DE MISSION demande de vérifier que les trois disjoncteurs FLOAT BAG sont coupés. Elle demande aussi de vérifier les trois commutateurs « sur OFF (centrés) ». Le manuel *Displays and Controls* place ces commutateurs en VENT jusqu'à l'amerrissage : voir les remarques.

### Contrôle de l'ensemble (SERVITUDES, « réserves de flottaison »)

1. Les trois commutateurs sur OFF.
2. Les trois disjoncteurs FLOAT BAG armés.
3. Les trois commutateurs sur **VENT**.
4. Les trois disjoncteurs coupés.

Rien à lire : on vérifie que les circuits répondent, puis on les remet hors tension pour qu'aucun gonflage ne soit possible en vol. La même séquence est dans la checklist A08-002 (« Float Bag Check »).

### Après l'amerrissage : le CM est inversé

1. **Couper les radios VHF** (VHF AM A et B, VHF BCN) : le tutoriel explique que dans l'eau le taux d'ondes stationnaires peut détruire l'étage final des émetteurs.
2. Armer les trois disjoncteurs FLOAT BAG et les deux disjoncteurs UPRIGHTING SYSTEM COMPRESSOR (panneau 278).
3. Les trois commutateurs FLOAT BAG sur **FILL**. Les maintenir 2 secondes après le redressement, puis les remettre sur OFF (centre).
4. Le gonflage complet prend environ **8 minutes**, et le début est peu visible.
5. Attendre la stabilisation du CM nez en haut.
6. Les trois commutateurs sur **VENT** pendant 8 minutes, puis OFF. Les ballons doivent être dégonflés : gonflés, ils offrent une prise au vent et inclinent le vaisseau.
7. Ouvrir les deux disjoncteurs UPRIGHTING SYSTEM COMPRESSOR (panneau 278).
8. Rétablir VHF AM et VHF BCN.

Dans le tutoriel, avant de gonfler on sécurise les circuits pyrotechniques : les commutateurs SEQ EVENTS CONTROL SYSTEM sur OFF et SAFE et leurs disjoncteurs coupés. Le tutoriel largue aussi les parachutes principaux avant de gonfler (MAIN RELEASE : disjoncteurs PYRO A et B du panneau 229 armés, puis commutateur du tableau 2), puis sécurise de nouveau les circuits. La procédure POSTLANDING de la checklist donne l'ordre complet.

## Remarques et points à confirmer

- **VENT ou OFF avant l'amerrissage** : *Displays and Controls* dit que les commutateurs restent en VENT jusqu'à l'amerrissage. La checklist RETOUR DE MISSION demande OFF (centrés) avant l'entrée et OFF après le redressement. Je ne sais pas si c'est une simplification de la checklist ou une différence de version. Le contrôle de la checklist A08-002 termine sur VENT, ce qui est cohérent avec le manuel.
- **Disjoncteurs du ballon 3** : la checklist de retour contient une ligne « FLOAT BAG cb 1, 2 et 3 coupés sauf le 3 si [symbole perdu] ». Je n'ai pas pu lire la condition, qui est perdue dans le texte extrait.
- **Dessins** : ceux du tableau 8 et du panneau 278 sont de la version Apollo 17 (série J).
- Les 8 minutes de gonflage et de dégonflage viennent de la checklist et du tutoriel ; je ne les ai pas retrouvées dans le Block II.
