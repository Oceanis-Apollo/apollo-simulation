# MFD Project Apollo Checklist  

## Ouverture et affichage du MFD
- Activation du module: cocher *ProjectApolloMFD* dans l'onglet Modules du lanceur Orbiter (ainsi que ExternalMFD si on veut ouvrir la checklist dans une fenêtre externe dédiée via le menu Functions > Custom > External MFD).  
- Sélection en cockpit. Appuyez sur la touche SEL d'un écran MFD de votre cockpit et sélectionnez Project Apollo Checklist MFD.  

## Boutons du MFD  

### Colonne de gauche : Gestion, aide et automatisation
| Bouton | Nom complet | Rôle et action |
| :--- | :--- | :--- |
| **`NAV`** | *Navigate / Index* | Ouvre le menu d'index pour changer de checklist ou de phase de mission. |
| **`UNDO`** | *Undo Step* | Annule la validation de la dernière étape et remonte le curseur jaune. |
| **`INFO`** | *Information* | Affiche les remarques complémentaires et détails du panneau de l'étape active. |
| **`AUTO`** | *Auto-Execute* | Active/désactive l'exécution automatique continue de toute la checklist. |
| **`EXEC`** | *Execute Single Step* | Exécute automatiquement **uniquement** l'étape en cours (ligne jaune). |
| **`FLSH`** | *Flash Indicator* | Fait clignoter un encadré jaune autour de l'interrupteur concerné dans le cockpit. |

### Colonne de droite : Défilement et validation
| Bouton | Nom complet | Rôle et action |
| :--- | :--- | :--- |
| **`PgUP`** | *Page Up* | Fait défiler l'affichage d'une page vers le haut (lecture seule). |
| **`UP`** | *Line Up* | Déplace le curseur de sélection d'une ligne vers le haut. |
| **`PRO`** | *Proceed / Validate* | Valide manuellement l'étape active (passe la ligne au vert et avance). |
| **`FAIL`** | *Fail / Branch* | Bascule vers la procédure alternative en cas d'échec d'un test ou d'anomalie. |
| **`DN`** | *Line Down* | Déplace le curseur d'une ligne vers le bas (saute l'étape sans la valider). |
| **`PgDN`** | *Page Down* | Fait défiler l'affichage d'une page vers le bas (lecture seule). |

Les lignes blanches sont les titres de section.  
Les lignes vertes sont les lignes de checklist.  
Les lignes jaunes sont les lignes de checklist dont les actions doivent être accomplies manuellement.  
Les lignes bleues font référence à une autre checklist qui est incluse dans la checklist principale.  

## Sigles et annotations
| Sigle | Signification | Remarque |
| :--- | :--- | :--- |
| **cb** | *circuit breaker* | Disjoncteur. |
| **tb** | *talkback* | Petit affichage carré, situé près des commandes concernées. Tout gris : l'état est en général normal. Hachuré de lignes blanches à 45° (« bp ») : l'autre état. |
| **bp** | *barber pole* | Aspect hachuré (lignes blanches à 45°) d'un témoin tb. |
| **lt** | *light* | Voyant lumineux (affichage lumineux). |
| **pb** | *pushbutton* | Bouton-poussoir (interprétation). « pb/lt » : bouton-poussoir lumineux. |
| **sw** | *switch* | Inverseur ou commutateur. |
| **vlv** | *valve* | Vanne. |
| **ind** | *indicator* | Indicateur (jauge, compteur). |
| **sel** | *selector* | Sélecteur. |
| **tw** | *thumbwheel* | Molette (interprétation). |
