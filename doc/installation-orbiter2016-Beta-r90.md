# Installation Orbiter 2016 Beta r90
Pour installer Orbiter 2016 Beta r90, on déroule dans l'ordre les opérations suivantes.

## VC Redist
Il faut installer 'Microsoft VS C++ 2017 Redistributable (x64) Package' si c'est pas déjà fait. On peut vérifier dans Windows settings/applications. A ce jour si 'Microsoft Visual C++ v14 Redistributable (x86)' est présent, il est inutile d'installer une autre version.  
Les versions téléchargeables pour installation se trouvent dans [Microsoft Visual C++ Redistributable latest supported downloads - Microsoft | Learn](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-180) — *[archive (Visual C++ v14 Redistributable X64):](https://drive.google.com/file/d/1d6-NpQzwcLNQddMF1KJktfLvfrX-RICd/view?usp=drive_link)*.  
On lance le setup .exe et on suit les instructions.  

## Direct X  
Il faut une version récente de [Microsoft DirectX Runtime](https://www.microsoft.com/en-us/download/details.aspx?id=35) — *[archive (DirectX End-User Runtime 9.29.1974.1 - 7/15/2024)](https://drive.google.com/file/d/1odqTkU8mIgRhcTJ_lvIoPa54Ixk0QRRO/view?usp=drive_link)*.  
On lance le setup .exe et on suit les instructions.  
**NOTA**: Si l'installeur détecte une version de Direct X plus/aussi performante il s'interrompt. Il n'y a donc aucun danger à lancer cet installeur.  

## Orbiter Beta r90
On télécharge [Orbiter 2016 Beta r90 - Orbiter Forum](https://www.orbiter-forum.com/resources/orbiter-beta-r90.954/) — *[archive](https://drive.google.com/file/d/1jPltDpbUneQ_Y5bQB6LJUrmq_uQOBGQF/view?usp=drive_link)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
mkdir -p ${__AS_PRJ}/orbiter-2016-beta/
unzip ~/Downloads/Orbiter_beta_r90.zip -d ${__AS_PRJ}/orbiter-2016-beta
rm ~/Downloads/Orbiter_beta_r90.zip
```
- Lancer Orbiter_ng.exe. On ouvre une fenêtre d'Orbiter qu'on appelle le *Launchpad*.  
- Scenarios / Start Paused: checked

## Installation des textures
Tout ce qui concerne Earth et Moon est donc envoyé dans `${__AS_PRJ}/orbiter-2016-beta/`.
On télécharge [Low Res Textures.rar - Orbiter File](https://drive.google.com/file/d/1EQU9hUbt-XXvEvixUAMbo6oGgzsTQJc1/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1HkzFQ_K92vK0f7h3hRjjboqGYBLpUuYs/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`.  
Avec 7Zip on fait *Extract to "Low Res Textures/"*.  
Puis on exécute:  
```bash
cp -rv ~/Downloads/Low\ Res\ Textures/Textures/ ${__AS_PRJ}/orbiter-2016-beta/
rm -rf ~/Downloads/Low\ Res\ Textures/
rm ~/Downloads/Low\ Res\ Textures.rar
```
On télécharge [Landing Site Textures - Orbiter File](https://drive.google.com/file/d/1kqeuoH37LLqe3CqiGqPTdHx2ETzU28bn/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1v5fHo8wVdvjkYs0MoV6M7tneQKaTS1XQ/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`. Avec 7Zip on fait *Extract to "LS Textures/"*.  
```bash
cp -rv ~/Downloads/LS\ Textures/Textures/ ${__AS_PRJ}/orbiter-2016-beta/
cp -rv ~/Downloads/LS\ Textures/Doc/ ${__AS_PRJ}/orbiter-2016-beta/
rm -rf ~/Downloads/LS\ Textures/
rm ~/Downloads/LS\ Textures.rar
```

De plus, dans les fichiers Moon.cfg (il peut y en avoir un peu partout) il faut vérifier qu'on a bien les deux lignes:  
`ElevationResolution = 0.5`  
`MaxPatchResolution = 19`  
Cette opération est prise en charge par `post-intall.sh`:  
```bash
${__AS_PRJ}/scripts/post-install.sh
```

## Installation D3D9Client
Le logiciel Orbiter qu’on vient d’installer dispose d’un moteur de rendu graphique embarqué. Cependant, il existe un moteur graphique de bien meilleure qualité appelé *D3D9*. Il est indispensable de l’installer.  
Téléchargement [D3D9 for Orbiter Beta 30.7 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-for-orbiter-beta.5495/) — *[archive](https://drive.google.com/file/d/11fAgheXnXIVAtXk5TR2Ftk6VWwALJV1C/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip -d ${__AS_PRJ}/orbiter-2016-beta # Ay On accepte toutes les surcharges
rm ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip
```
- Lancer Orbiter_ng.exe.  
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
- Video / Advanced: cliquer sur le bouton 'Create symbolic links'    
  Ca crée un lien de `${__AS_PRJ}/orbiter-2016-beta/Modules/Server/Config` vers `${__AS_PRJ}/orbiter-2016-beta/Config`.  

## Installation des micro textures
Pour considérablement améliorer la texture du sol lunaire, et la rendre réaliste lorsqu’on est proche du sol, on utilise un add-on qui va produire des textures procédurales. Il s’agit du MicroTexture pack. 
Téléchargement [D3D9 MicroTexture Pack 1.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-microtexture-pack.5496/) — *[archive](https://drive.google.com/file/d/1g5bSexWCFi0I45VFrObc4ygP-yzyyAhl/view?usp=sharing)*.
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/MicroTextures.zip -d ${__AS_PRJ}/orbiter-2016-beta # Ay On accepte toutes les surcharges
rm ~/Downloads/MicroTextures.zip
```
- Lancer Orbiter_ng.exe.  
- Video / Advanced / Surface micro textures / Render Mode: Enabled  
- Video / Advanced / Surface micro textures / Texture filter: Anisotropic 16x  
- Video / Advanced / Surface micro textures / Blend Mode: Normal light  
- Video / Advanced / Surface micro textures / Mipmap bias: default  
- On vérifie la présence des micro textures en observant que le sol lunaire est bien granuleux sur le scénario *Delta Glider/Brighton Beach*.  


## Installation XRSound  
NOTE: Orbiter Sound a été porté pour Orbiter 2016 beta. Donc on peut l'installer aussi... Mais NASSP dispose d'une configuration spéciale pour XRSound.  
Téléchargement [XRSound Official 2.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/xrsound-official.5455/) — *[archive](https://drive.google.com/file/d/1PJs5xh0R5OjjRoJSbsj-GMJ-PaUO1BRr/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/XRSound-2.0.zip -d ${__AS_PRJ}/orbiter-2016-beta # Ay On accepte toutes les surcharges
rm ~/Downloads/XRSound-2.0.zip
```
- Lancer Orbiter_ng.exe.  
- Modules / Sound module for Orbiter / XRSound: checked

## Installation des textures haute résolution
Mais on ne se contente pas des textures low res pour la Terre et la Lune. On télécharge donc les textures haute résolution. On prend bien garde de les placer dans `orbiter-2016-commons/Textures/`.  
  - [Earth Surf.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Surf.tree)  
  - [Earth Mask.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Mask.tree)  
  - [Earth Elev.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev.tree)  
  - [Earth Elev_mod.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev_mod.tree)  
  - [Earth Label.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Label.tree)  
  - [Earth Cloud.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Cloud.tree)  
  - [Moon Surf.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Surf.tree)  
  - [Moon Elev.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Elev.tree)  
  - [Moon Label.tree - Orbiter Forum](https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Label.tree)  
On ne dispose pas d'archives pour ces très gros fichiers.
L'update des textures dans `orbiter-2016-commons/` est assuré par `scripts/update-textures.sh`.
Et on s'assure aussi que `orbiter-2016-beta/Orbiter_NG.cfg` contient la directive `TextureDir = ..\orbiter-2016-commons\` (versionné dans Git).  
```bash
mkdir ${__AS_PRJ}/orbiter-2016-commons/
${__AS_PRJ}/scripts/update-textures.sh
```  
Avant:
```bash
cd ${__AS_PRJ}
du -hs ./orbiter-2016-commons/Textures/Earth/Archive/*
295M    ./orbiter-2016-commons/Textures/Earth/Archive/Cloud.tree
258M    ./orbiter-2016-commons/Textures/Earth/Archive/Elev.tree
504K    ./orbiter-2016-commons/Textures/Earth/Archive/Elev_mod.tree
76M     ./orbiter-2016-commons/Textures/Earth/Archive/Mask.tree
492M    ./orbiter-2016-commons/Textures/Earth/Archive/Surf.tree
du -hs ./orbiter-2016-commons/Textures/Moon/Archive/*
260M    ./orbiter-2016-commons/Textures/Moon/Archive/Elev.tree
245M    ./orbiter-2016-commons/Textures/Moon/Archive/Surf.tree
```
Après:
```bash
cd ${__AS_PRJ}
du -hs ./orbiter-2016-commons/Textures/Earth/Archive/*
295M    ./orbiter-2016-commons/Textures/Earth/Archive/Cloud.tree
17G     ./orbiter-2016-commons/Textures/Earth/Archive/Elev.tree
508K    ./orbiter-2016-commons/Textures/Earth/Archive/Elev_mod.tree
106M    ./orbiter-2016-commons/Textures/Earth/Archive/Label.tree
2.2G    ./orbiter-2016-commons/Textures/Earth/Archive/Mask.tree
15G     ./orbiter-2016-commons/Textures/Earth/Archive/Surf.tree
du -hs ./orbiter-2016-commons/Textures/Moon/Archive/*
11G     ./orbiter-2016-commons/Textures/Moon/Archive/Elev.tree
120K    ./orbiter-2016-commons/Textures/Moon/Archive/Label.tree
3.5G    ./orbiter-2016-commons/Textures/Moon/Archive/Surf.tree
```
