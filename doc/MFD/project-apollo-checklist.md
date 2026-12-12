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

## Sigles et annotations
cb=control breaker (disjoncteur)  
