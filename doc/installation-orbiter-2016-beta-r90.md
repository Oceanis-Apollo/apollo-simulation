# Installation Orbiter 2016 Beta r90

## Prérequis Orbiter
- [Installation VC Redist](./installation-vc-redist.md)  
- [Installation Direct X](./installation-direct-x.md)  

## Installation d'Orbiter
On télécharge [Orbiter 2016 Beta r90 - Orbiter Forum](https://www.orbiter-forum.com/resources/orbiter-beta-r90.954/) — *[archive (software/Orbiter_beta_r90.zip)](https://drive.google.com/file/d/1jPltDpbUneQ_Y5bQB6LJUrmq_uQOBGQF/view?usp=drive_link)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
if [ -z "${__AS_ORBITER_HOME}" ] ; then  echo "ERROR: set __AS_ORBITER_HOME"  ; else echo "install ${__AS_ORBITER_HOME}" ; fi
mkdir -p ${__AS_ORBITER_HOME}
unzip ~/Downloads/Orbiter_beta_r90.zip -d ${__AS_ORBITER_HOME}
rm ~/Downloads/Orbiter_beta_r90.zip
```
- Créer un raccourci 'orbiter-XXXX' (NASSP ou AMSO) -> `${__AS_ORBITER_HOME}/Orbiter_ng.exe`
- Lancer *orbiter-XXXX*. On ouvre une fenêtre d'Orbiter qu'on appelle le *Launchpad*.  
- Scenarios / Start Paused: checked

## Installation des textures de base
On télécharge les textures lores [Low Res Textures.rar - Orbiter File](https://drive.google.com/file/d/1EQU9hUbt-XXvEvixUAMbo6oGgzsTQJc1/view?usp=drive_link) — *[archive (orbiter-files/Low Res Textures.rar)](https://drive.google.com/file/d/1HkzFQ_K92vK0f7h3hRjjboqGYBLpUuYs/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`.  
Avec 7Zip on fait *Extract to "Low Res Textures/"*.  
Puis on exécute:  
```bash
cp -Trv ~/Downloads/Low\ Res\ Textures/Textures/ ${__AS_ORBITER_HOME}/Textures/
rm -rf ~/Downloads/Low\ Res\ Textures/
rm ~/Downloads/Low\ Res\ Textures.rar
```

## Installation D3D9Client
Le logiciel Orbiter qu’on vient d’installer dispose d’un moteur de rendu graphique embarqué. Cependant, il existe un moteur graphique de bien meilleure qualité appelé *D3D9*. Il est indispensable de l’installer.  
Téléchargement [D3D9 for Orbiter Beta 30.7 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-for-orbiter-beta.5495/) — *[archive (add-ons/D3D9ClientBeta30.7-forBETA r90(r1436).zip)](https://drive.google.com/file/d/11fAgheXnXIVAtXk5TR2Ftk6VWwALJV1C/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip -d ${__AS_ORBITER_HOME} # Ay On accepte toutes les surcharges
rm ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip
git checkout -- ${__AS_ORBITER_HOME}/Orbiter_NG.cfg
git checkout -- ${__AS_ORBITER_HOME}/D3D9Client.cfg
```
NOTE: A priori les commandes `git checkout` antérieures restituent une configuration stable conforme à ce qui suit. La liste ci dessous permet de comprendre comment la configuration a été initialement établie.  
- Lancer *orbiter-XXXX*.  
- Modules / Graphic engines / D3D9Client: checked  
- Visual effects / Planetary Effects / Cloud Shadows: libre  
- Visual effects / Planetary Effects / Specular ripples: libre  
- Visual effects / Planetary Effects / surface elevation: checked, using 'linear interpolation'  
- Visual effects / Planetary Effects / Max resolution level: 19  
- Video / 3DDevice: libre  
- Video / Advanced / Graphics options / Enable absolute animation handling: checked  
- Video / Advanced / Graphics options / Antialisasing: 4x  
- Video / Advanced / Graphics options / Anisotropic filtering: 16x  
- Video / Advanced / Terrain resolution / Texture Bias: default  
- Video / Advanced / Terrain resolution / Mesh resolution: 32  
- Video / Advanced / Reflections and Custom camera settings / Reflection Mode: Full Scene  
- Video / Advanced / Surface texture load options / Load on demand: checked   
- Video / Advanced / Surface texture load options / Max load frequebncy: 100Hz   
- Video / Advanced: cliquer sur le bouton 'Create symbolic links'    
  Ca crée un lien de `${__AS_PRJ}/orbiter-XXXX/Modules/Server/Config` vers `${__AS_PRJ}/orbiter-XXXX/Config`.  

## Installation des micro textures
Micro textures sont installées avec la version ci dessus de D3D9Client.  
~~Pour considérablement améliorer la texture du sol lunaire, et la rendre réaliste lorsqu’on est proche du sol, on utilise un add-on qui va produire des textures procédurales. Il s’agit du MicroTexture pack.~~  
~~Téléchargement [D3D9 MicroTexture Pack 1.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-microtexture-pack.5496/) — *[archive](https://drive.google.com/file/d/1g5bSexWCFi0I45VFrObc4ygP-yzyyAhl/view?usp=sharing)*.~~  
~~Idéalement on télécharge dans `~/Downloads/`.~~  
```bash
#### unzip ~/Downloads/MicroTextures.zip -d ${__AS_ORBITER_HOME} # Ay On accepte toutes les surcharges
#### rm ~/Downloads/MicroTextures.zip
```
NOTE: A priori les commandes `git checkout` antérieures restituent une configuration stable conforme à ce qui suit. La liste ci dessous permet de comprendre comment la configuration a été initialement établie.  
- Lancer *orbiter-XXXX*.  
- Video / Advanced / Surface micro textures / Render Mode: Enabled  
- Video / Advanced / Surface micro textures / Texture filter: Anisotropic 16x  
- Video / Advanced / Surface micro textures / Blend Mode: Normal light  
- Video / Advanced / Surface micro textures / Mipmap bias: default  
- On vérifie la présence des micro textures en observant que le sol lunaire est bien granuleux sur le scénario *Delta Glider/Brighton Beach*.  

## Installation XRSound  
Téléchargement [XRSound Official 2.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/xrsound-official.5455/) — *[archive (add-ons/XRSound-2.0.zip)](https://drive.google.com/file/d/1PJs5xh0R5OjjRoJSbsj-GMJ-PaUO1BRr/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/XRSound-2.0.zip -d ${__AS_ORBITER_HOME}
rm ~/Downloads/XRSound-2.0.zip
git checkout -- ${__AS_ORBITER_HOME}/Orbiter_NG.cfg
git checkout -- ${__AS_ORBITER_HOME}/D3D9Client.cfg
```
NOTE: A priori les commandes `git checkout` antérieures restituent une configuration stable conforme à ce qui suit. La liste ci dessous permet de comprendre comment la configuration a été initialement établie.  
- Lancer *orbiter-XXXX*.  
- Modules / Sound module for Orbiter / XRSound: checked

