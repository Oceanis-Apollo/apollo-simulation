# Installation NASSP  
La documentation de référence *NASSP Quick Start Guide - Révision 1.6.3 - 2026-11-23* se trouve dans [NASSP Installation Information - Orbiter Forum](https://www.orbiter-forum.com/threads/nassp-installation-information.43603/) *[archive:](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)* détaille deux types d'installation: NASSP 8.0/Orbiter 2016 Beta r90, et NASSP 9.0/Orbiter 2024+ (OpenOrbiter). Nous n'avons pas besoin de deux versions mais d'une qui soit fonctionnelle. **Il semble à ce jour que la version NASSP 8.0/Orbiter 2016 Beta r90 soit version de référence**.  

On effectue l'installation de NASSP dans le répertoire `orbiter-NASSP/`

## VC Redist
Pour faire fonctionner Orbiter 2016, il faut installer 'Microsoft VS C++ 2017 Redistributable (x64) Package' si c'est pas déjà fait. On peut vérifier dans Windows settings/applications. A ce jour si 'Microsoft Visual C++ v14 Redistributable (x86)' est présent, il est inutile d'installer une autre version.  
Les versions téléchargeables pour installation se trouvent dans [Microsoft Visual C++ Redistributable latest supported downloads - Microsoft | Learn](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-180) — *[archive (Visual C++ v14 Redistributable X64):](https://drive.google.com/file/d/1d6-NpQzwcLNQddMF1KJktfLvfrX-RICd/view?usp=drive_link)*.  
On lance le setup .exe et on suit les instructions.  

## Direct X  
Il faut aussi une version récente de [Microsoft DirectX Runtime](https://www.microsoft.com/en-us/download/details.aspx?id=35) — *[archive (DirectX End-User Runtime 9.29.1974.1 - 7/15/2024)](https://drive.google.com/file/d/1odqTkU8mIgRhcTJ_lvIoPa54Ixk0QRRO/view?usp=drive_link)*.  
On lance le setup .exe et on suit les instructions.  
**NOTA**: Si l'installeur détecte une version de Direct X plus/aussi performante il s'interrompt. Il n'y a donc aucun danger à lancer cet installeur.  

## Orbiter
On a vu que la version d'Orbiter à utiliser avec NASSP 8.0 était la version Beta r90.  
On télécharge [Orbiter 2016 Beta r90 - Orbiter Forum](https://www.orbiter-forum.com/resources/orbiter-beta-r90.954/) — *[archive](https://drive.google.com/file/d/1jPltDpbUneQ_Y5bQB6LJUrmq_uQOBGQF/view?usp=drive_link)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
mkdir -p ${__AS_PRJ}/orbiter-NASSP
unzip ~/Downloads/Orbiter_beta_r90.zip -d ${__AS_PRJ}/orbiter-NASSP
rm ~/Downloads/Orbiter_beta_r90.zip
```
- Créer un raccourci orbiter-NASSP -> `${__AS_PRJ}/orbiter-NASSP/Orbiter_ng.exe`
- Lancer *orbiter-NASSP*. On ouvre une fenêtre d'Orbiter qu'on appelle le *Launchpad*.  
- Scenarios / Start Paused: checked

## Installation des textures de base
On télécharge les textures lores [Low Res Textures.rar - Orbiter File](https://drive.google.com/file/d/1EQU9hUbt-XXvEvixUAMbo6oGgzsTQJc1/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1HkzFQ_K92vK0f7h3hRjjboqGYBLpUuYs/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`.  
Avec 7Zip on fait *Extract to "Low Res Textures/"*.  
Puis on exécute:  
```bash
cp -Trv ~/Downloads/Low\ Res\ Textures/Textures/ ${__AS_PRJ}/orbiter-NASSP/Textures/
rm -rf ~/Downloads/Low\ Res\ Textures/
rm ~/Downloads/Low\ Res\ Textures.rar
```

## Installation des sites d'atterrissage Apollo
On télécharge [Landing Site Textures - Orbiter File](https://drive.google.com/file/d/1kqeuoH37LLqe3CqiGqPTdHx2ETzU28bn/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1v5fHo8wVdvjkYs0MoV6M7tneQKaTS1XQ/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`. Avec 7Zip on fait *Extract to "LS Textures/"*.  
```bash
cp -Trv ~/Downloads/LS\ Textures/Textures/ ${__AS_PRJ}/orbiter-NASSP/Textures/
cp -Trv ~/Downloads/LS\ Textures/Doc/ ${__AS_PRJ}/orbiter-NASSP/Doc/
rm -rf ~/Downloads/LS\ Textures/
rm ~/Downloads/LS\ Textures.rar
```

## Installation D3D9Client
Le logiciel Orbiter qu’on vient d’installer dispose d’un moteur de rendu graphique embarqué. Cependant, il existe un moteur graphique de bien meilleure qualité appelé *D3D9*. Il est indispensable de l’installer.  
Téléchargement [D3D9 for Orbiter Beta 30.7 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-for-orbiter-beta.5495/) — *[archive](https://drive.google.com/file/d/11fAgheXnXIVAtXk5TR2Ftk6VWwALJV1C/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip -d ${__AS_PRJ}/orbiter-NASSP # Ay On accepte toutes les surcharges
rm ~/Downloads/D3D9ClientBeta30.7-forBETA\ r90\(r1436\).zip
```
- Lancer *orbiter-NASSP*.  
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
  Ca crée un lien de `${__AS_PRJ}/orbiter-NASSP/Modules/Server/Config` vers `${__AS_PRJ}/orbiter-NASSP/Config`.  

## Installation des micro textures
Micro textures est installé avec la version ci dessus de D3D9Client.  
~~Pour considérablement améliorer la texture du sol lunaire, et la rendre réaliste lorsqu’on est proche du sol, on utilise un add-on qui va produire des textures procédurales. Il s’agit du MicroTexture pack.~~  
~~Téléchargement [D3D9 MicroTexture Pack 1.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-microtexture-pack.5496/) — *[archive](https://drive.google.com/file/d/1g5bSexWCFi0I45VFrObc4ygP-yzyyAhl/view?usp=sharing)*.~~  
~~Idéalement on télécharge dans `~/Downloads/`.~~  
```bash
#### unzip ~/Downloads/MicroTextures.zip -d ${__AS_PRJ}/orbiter-NASSP # Ay On accepte toutes les surcharges
#### rm ~/Downloads/MicroTextures.zip
```
- Lancer *orbiter-NASSP*.  
- Video / Advanced / Surface micro textures / Render Mode: Enabled  
- Video / Advanced / Surface micro textures / Texture filter: Anisotropic 16x  
- Video / Advanced / Surface micro textures / Blend Mode: Normal light  
- Video / Advanced / Surface micro textures / Mipmap bias: default  
- On vérifie la présence des micro textures en observant que le sol lunaire est bien granuleux sur le scénario *Delta Glider/Brighton Beach*.  

## Installation XRSound  
NOTE: Orbiter Sound a été porté pour Orbiter 2016 beta. Donc on peut l'installer aussi... Mais NASSP dispose d'une configuration spéciale pour XRSound (cf plus bas).  
Téléchargement [XRSound Official 2.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/xrsound-official.5455/) — *[archive](https://drive.google.com/file/d/1PJs5xh0R5OjjRoJSbsj-GMJ-PaUO1BRr/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/XRSound-2.0.zip -d ${__AS_PRJ}/orbiter-NASSP
rm ~/Downloads/XRSound-2.0.zip
```
- Lancer *orbiter-NASSP*.  
- Modules / Sound module for Orbiter / XRSound: checked

## Installation module NASSP
On télécharge la [dernière release de NASSP 8.0](https://github.com/orbiternassp/NASSP/releases) — *[archive (NASSP-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1gvbdLuH5kad1QnEU_Z8xVXbCz3fhbuRL/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-NASSP # Ay On accepte toutes les surcharges
rm ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip
```

On télécharge aussi la [dernière release du NASSP XRSound-Config](https://github.com/orbiternassp/NASSP/releases) — *[archive (NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1hoSQipra_WgNHdRSj6Wtk6gQJIsJeiTI/view?usp=sharing).  
```bash
unzip ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-NASSP
rm ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip
```

## Configuration NASSP
La configuration pour NASSP est décrite dans [Configuration NASSP](./configuration-nassp.md). A priori elle a été initialisée en grande partie par `post-install.sh`, mais il est d'usage de la contrôler.  
- Lancer *orbiter-NASSP*.  
- Parameters / Realism / Complex flight model: checked  
- Parameters / Realism / Limited fuel: checked  
- Parameters / Perturbations / Nonspherical gravity sources: checked  
- Parameters / Perturbations / Gravity-gradient torque: unchecked  
- Parameters / Perturbations / Atmospheric wind effects: unchecked  
- Visual effects: libre 
- Visual effects / Planetary Effects / surface elevation, using: linear interpolation  
- Visual effects / General Effects / Particle streams: checked  
- Visual effects / General Effects / Local light sources: checked  
- Modules / Sound module for Orbiter / XRSound: checked  
- Modules / MFD modes / ProjectApolloMFD: checked    
- Modules / Miscellaneous / ApolloRTCCMFD: checked  
- Modules / Tools and dialogs / ExtMFD: checked (optionnel)  
- Video: libre  
- Extra / Vessel configuration / Project Apollo configuration / Controls / Joysticks: libre  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Multi-Threading in time acceleration: checked  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Max time acceleration: 50-  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / Mesh resolution: High Resolution  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / FDAI: Smooth scrolling  
- Extra / Vessel configuration / Project Apollo configuration / Autosave / Enable autosave: checked  

