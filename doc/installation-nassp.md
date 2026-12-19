# Installation NASSP  
La documentation de référence *NASSP Quick Start Guide - Révision 1.6.3 - 2026-11-23* se trouve dans [NASSP Installation Information - Orbiter Forum](https://www.orbiter-forum.com/threads/nassp-installation-information.43603/) *[archive:](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)* détaille deux types d'installation: NASSP 8.0/Orbiter 2016 Beta r90, et NASSP 9.0/Orbiter 2024+ (OpenOrbiter). Nous n'avons pas besoin de deux versions mais d'une qui soit fonctionnelle. **Il semble à ce jour que la version NASSP 8.0/Orbiter 2016 Beta r90 soit version de référence**.  

## Installation Orbiter 2016 Beta  
L'installation d'*Orbiter 2016 Beta r90* dans `${__AS_PRJ}/orbiter-2016-beta/` est un prérequis. Elle doit être conduite si ca n'a pas été préalablement fait. Cette installation est décrite dans [Installation Orbiter 2016 Beta r90](./installation-orbiter2016-Beta-r90.md)  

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
