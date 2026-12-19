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
- Créer un lien symbolique orbiter-NASSP -> `${__AS_PRJ}/orbiter-NASSP/Orbiter_ng.exe`
- Lancer *orbiter-NASSP*. On ouvre une fenêtre d'Orbiter qu'on appelle le *Launchpad*.  
- Scenarios / Start Paused: checked





## Installation NASSP
On télécharge la [dernière release de NASSP 8.0](https://github.com/orbiternassp/NASSP/releases) — *[archive (NASSP-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1gvbdLuH5kad1QnEU_Z8xVXbCz3fhbuRL/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-2016-beta # Ay On accepte toutes les surcharges
rm ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip
```

On télécharge aussi la [dernière release du NASSP XRSound-Config](https://github.com/orbiternassp/NASSP/releases) — *[archive (NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1hoSQipra_WgNHdRSj6Wtk6gQJIsJeiTI/view?usp=sharing).  
```bash
unzip ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-2016-beta
rm ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip
```

## Configuration NASSP
La configuration pour NASSP est décrite dans [Configuration NASSP](./configuration-nassp.md). A priori elle a été initialisée en grande partie par `post-install.sh`, mais il est d'usage de la contrôler.  
- Lancer Orbiter_ng.exe  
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
- Extra / Vessel configuration / Project Apollo configuration / Controls / Joysticks: tout disabled  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Multi-Threading in time acceleration: checked  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Max time acceleration: 50-  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / Mesh resolution: High Resolution  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / FDAI: Smooth scrolling  
- Extra / Vessel configuration / Project Apollo configuration / Autosave / Enable autosave: checked  

## Post-intall
On a installé des modules et en particulier NASSP, il faut tout remettre à jour (er particulier les textures), pour ca  on lance une post-installation (ce n'est jamais risqué de lancer ce script).  
```bash
${__AS_PRJ}/scripts/post-install.sh
```  

## Bibliographie
- [NASSP Quick Start Guide - Révision 1.6.3 - 2026-11-23](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)
