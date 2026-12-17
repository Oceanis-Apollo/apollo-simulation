# Installation AMSO  
La documentation de référence pour l'installation de AMSO est [AMSO User manual](https://www.acsoft.ch/AMSO/AMSO-User-manual.doc) - *[archive (documentation/tuto/AMSO-User-manual.doc)](https://drive.proton.me/urls/DMB7Z5361M#S4YhrV0IVTiJ)*. C'est une documentation de démarrage s'il est nécessaire d'en disposer d'une. On lui préfèrera la doc livrée avec l'addon lorsqu'il est déployé dans Orbiter.  

## Installation Orbiter
L'installation d'*Orbiter 2016 Beta r90* dans `${__AS_PRJ}/orbiter-2016` est un prérequis. Elle doit être conduite si ca n'a pas été préalablement fait. Cette installation est décrite dans [Installation Orbiter 2016 Beta r90](./installation-orbiter2016-Beta-r90.md)  

## Installation AMSO
On télécharge la [dernière release de AMSO pour Orbiter 2016](https://www.acsoft.ch/AMSO/2016/2016.html) — *[archive (add-ons/AMSO-2016-123-191221.zip)](https://drive.google.com/file/d/14ULiWo2ZGvLPK-phg21O3-61E7ywzjtI/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/AMSO-2016-123-191221.zip -d ${__AS_PRJ}/orbiter-2016 # Pas de collisions en théorie
rm ~/Downloads/AMSO-2016-123-191221.zip
```

## Nettoyage et normalisation
Lancer  
```bash
${__AS_PRJ}/scripts/post-install.sh
```

## Configuration AMSO
La configuration pour AMSO est décrite dans [Configuration AMSO](./configuration-amso.md). A priori elle a été initialisée en grande partie par `post-install.sh`, mais il est d'usage de la contrôler.  
