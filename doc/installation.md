# Install  
Installation du simulateur Orbiter et des modules.  

## AMSO

## NASSP
Pour l'installation de NASSP on fait référence à la documentation [NASSP Installation Information - Orbiter Forum](https://www.orbiter-forum.com/threads/nassp-installation-information.43603/) — *[archive:](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)*. On retrouve aussi une référence à cette documentation sur [SpaceFlightServer#installation-help - Discord](https://discord.com/channels/735588859366342678/1368305533295136920).  

- [Installation NASSP](./installation-nassp.md)

## Nettoyage et Normalisation
Il y a des fichiers qui sont inutiles dans notre contexte, et qu'on va supprimer. D'autres doivent être maintenus dans des états customisés. Cette opération est gérée par le script `post-install.sh`.  

Dans les scénarios on vire tout ce qui est inutile. Ca évite de fouiller lors du démarrage pour aller à l'essentiel. On utilise en pratique le répertoire `orbiter-2016/as_scenarios`, mais on conserve `orbiter-2016/Scenarios` pour archive.  

Dans `orbiter-2016/` ce qui prend le plus d'espace c'est Textures avec 50G. C'est essentiellement les textures hautes définition qu'on a téléchargé uniquement pour la Terre et la Lune. Donc on fera pas mieux ici.  
Ensuite c'est Modules (323M), Meshes (284M), XRSound (202M), et Sound (117M). Non seulmement face aux 50G des textures, mais aussi le fait que ca ne crée pas de confusion dans l'utilisation. On ne va pas plus loin dans le nettoyage.  

Le fichier `orbiter-2016/Orbiter_NG.cfg` qui contient la configuration de base est versionné dans Git dans version optimale. `post-install.sh` récupère cette version.  
