# Installation AMSO  
La documentation de référence pour l'installation de AMSO est [AMSO User manual](https://www.acsoft.ch/AMSO/AMSO-User-manual.doc) - *[archive (documentation/tuto/AMSO-User-manual.doc)](https://drive.proton.me/urls/DMB7Z5361M#S4YhrV0IVTiJ)*. C'est une documentation de démarrage s'il est nécessaire d'en disposer d'une. On lui préfèrera la doc livrée avec l'addon lorsqu'il est déployé dans Orbiter. AMSO (release pour Orbiter 2016) fonctionne avec la version *Orbiter 2016 Core*.  

On effectue l'installation de AMSO dans le répertoire `orbiter-AMSO/`

## Prérequis Orbiter
- [Installation VC Redist](./installation-vc-redist.md).
- [Installation Direct X](./installation-direct-x.md)  

## Orbiter 2016 Core  
On a vu que la version d'Orbiter à utiliser avec AMSO était la version 2016 stable (*Orbiter 2016 Core*).  
On télécharge [Orbiter 2016 Core - ZIP edition - Orbiter Forum](https://www.orbiter-forum.com/resources/orbiter-beta-r90.954/) — *[archive (software/Orbiter2016.zip)]()*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
mkdir -p ${__AS_PRJ}/orbiter-AMSO
unzip ~/Downloads/Orbiter2016.zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/Orbiter2016.zip
```
- Créer un raccourci 'orbiter-AMSO' -> `${__AS_PRJ}/orbiter-AMSO/Orbiter_ng.exe`
- Lancer *orbiter-AMSO*. On ouvre une fenêtre d'Orbiter qu'on appelle le *Launchpad*.  
- Scenarios / Start Paused: checked

## Installation D3D9Client
Le logiciel Orbiter qu’on vient d’installer dispose d’un moteur de rendu graphique embarqué. Cependant, il existe un moteur graphique de bien meilleure qualité appelé *D3D9*. Il est indispensable de l’installer.  
**NOTA BENE**: AMSO (dans le contexte Orbiter 2016 Core) n'utilise pas le même client D3D9 que NASSP.  
Téléchargement [D3D9 for Orbiter 2016 R4.26 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-for-orbiter-2016.5493/) — *[archive (add-ons/D3D9ClientR4.26-Orbiter2016.zip)](https://drive.google.com/file/d/1Z3CaWxBaMZSFpOhohFuXllPjQWmfp48M/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/D3D9ClientR4.26-Orbiter2016.zip -d ${__AS_PRJ}/orbiter-AMSO # Ay On accepte toutes les surcharges
rm ~/Downloads/D3D9ClientR4.26-Orbiter2016.zip
```
- Lancer *orbiter-AMSO*.  
- Modules / Graphic engines / D3D9Client: checked  
- Visual effects / Planetary Effects / surface elevation: checked, using 'linear interpolation'  
- Visual effects / Planetary Effects / Max resolution level: 19  
- Video / Advanced / Graphics options / Enable absolute animation handling: checked  
- Video / Advanced / Graphics options / Antialisasing: 4x  
- Video / Advanced / Graphics options / Anisotropic filtering: 16x  
- Video / Advanced / Terrain resolution / Texture Bias: default  
- Video / Advanced / Terrain resolution / Mesh resolution: 32  
- Video / Advanced / Reflections and Custom camera settings / Reflection Mode: Full Scene  
- Video / Advanced / Surface texture load options / Load on demand: checked   
- Video / Advanced / Surface texture load options / Max load frequebncy: 100Hz   
- Video / Advanced: cliquer sur le bouton 'Create symbolic links'    
  Ca crée un lien de `${__AS_PRJ}/orbiter-AMSO/Modules/Server/Config` vers `${__AS_PRJ}/orbiter-AMSO/Config`.  

## Installation des micro textures
Pour considérablement améliorer la texture du sol lunaire, et la rendre réaliste lorsqu’on est proche du sol, on utilise un add-on qui va produire des textures procédurales. Il s’agit du MicroTexture pack.  
Téléchargement [D3D9 MicroTexture Pack 1.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-microtexture-pack.5496/) — *[archive](https://drive.google.com/file/d/1g5bSexWCFi0I45VFrObc4ygP-yzyyAhl/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/MicroTextures.zip -d ${__AS_PRJ}/orbiter-AMSO # Ay On accepte toutes les surcharges
rm ~/Downloads/MicroTextures.zip
```
- Lancer *orbiter-AMSO*.  
- Video / Advanced / Surface micro textures / Render Mode: Enabled  
- Video / Advanced / Surface micro textures / Texture filter: Anisotropic 16x  
- Video / Advanced / Surface micro textures / Blend Mode: Normal light  
- Video / Advanced / Surface micro textures / Mipmap bias: default  
- On vérifie la présence des micro textures en observant que le sol lunaire est bien granuleux sur le scénario *Delta Glider/Brighton Beach*.  

## Installation XRSound  
Téléchargement [XRSound Official 2.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/xrsound-official.5455/) — *[archive](https://drive.google.com/file/d/1PJs5xh0R5OjjRoJSbsj-GMJ-PaUO1BRr/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/XRSound-2.0.zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/XRSound-2.0.zip
```
- Lancer *orbiter-AMSO*.  
- Modules / Sound module for Orbiter / XRSound: checked

## Installation AMSO
On télécharge la [dernière release de AMSO pour Orbiter 2016](https://www.acsoft.ch/AMSO/2016/2016.html) — *[archive (add-ons/AMSO-2016-123-191221.zip)](https://drive.google.com/file/d/14ULiWo2ZGvLPK-phg21O3-61E7ywzjtI/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/AMSO-2016-123-191221.zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/AMSO-2016-123-191221.zip
```

## Nettoyage et normalisation
Lancer  
```bash
${__AS_PRJ}/scripts/post-install.sh
```

## Configuration AMSO
La configuration pour AMSO est décrite dans [Configuration AMSO](./configuration-amso.md). A priori elle a été initialisée en grande partie par `post-install.sh`, mais il est d'usage de la contrôler.  
