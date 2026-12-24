# Installation NASSP  
La documentation de référence *NASSP Quick Start Guide - Révision 1.6.3 - 2026-11-23* se trouve dans [NASSP Installation Information - Orbiter Forum](https://www.orbiter-forum.com/threads/nassp-installation-information.43603/) *[archive (documentation/tuto/NASSP Quick Start Guide.pdf):](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)* détaille deux types d'installation: NASSP 8.0/Orbiter 2016 Beta r90, et NASSP 9.0/Orbiter 2024+ (OpenOrbiter). Nous n'avons pas besoin de deux versions mais d'une qui soit fonctionnelle. **Il semble à ce jour que la version NASSP 8.0/Orbiter 2016 Beta r90 soit version de référence**.  

On effectue l'installation de NASSP dans le répertoire `orbiter-NASSP/`
```bash
export __AS_ORBITER_HOME=${__AS_PRJ}/orbiter-NASSP
```

## Installation Orbiter 2016 Beta r90
AMSO fonctionne correctement avec Orbiter 2016 Beta r90, donc on utilise cette version qui est la même que celle qu'on utilise pour AMSO.
- [Installation Orbiter 2016 Beta r90](./installation-orbiter-2016-beta-r90.md)

## Installation des sites d'atterrissage Apollo
On télécharge [Landing Site Textures - Orbiter File](https://drive.google.com/file/d/1kqeuoH37LLqe3CqiGqPTdHx2ETzU28bn/view?usp=drive_link) — *[archive (add-ons/LS Textures.rar)](https://drive.google.com/file/d/1v5fHo8wVdvjkYs0MoV6M7tneQKaTS1XQ/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`. Avec 7Zip on fait *Extract to "LS Textures/"*.  
```bash
cp -Trv ~/Downloads/LS\ Textures/Textures/ ${__AS_PRJ}/orbiter-NASSP/Textures/
cp -Trv ~/Downloads/LS\ Textures/Doc/ ${__AS_PRJ}/orbiter-NASSP/Doc/
rm -rf ~/Downloads/LS\ Textures/
rm ~/Downloads/LS\ Textures.rar
```

## Installation module NASSP
On télécharge la [dernière release de NASSP 8.0](https://github.com/orbiternassp/NASSP/releases) — *[archive (add-ons/NASSP-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1gvbdLuH5kad1QnEU_Z8xVXbCz3fhbuRL/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-NASSP # Ay On accepte toutes les surcharges
rm ~/Downloads/NASSP-V8.0-Beta-Orbiter2016-2670.zip
```

## NASSP XRSound Config
On télécharge aussi la [dernière release du NASSP XRSound-Config](https://github.com/orbiternassp/NASSP/releases) — *[archive (NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670)](https://drive.google.com/file/d/1hoSQipra_WgNHdRSj6Wtk6gQJIsJeiTI/view?usp=sharing).  
```bash
unzip ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip -d ${__AS_PRJ}/orbiter-NASSP
rm ~/Downloads/NASSP-XRSound-Config-V8.0-Beta-Orbiter2016-2670.zip
```

## Configuration NASSP
NOTE: A priori les commandes `git checkout` qu'on effectue au paragraphe [Synchronisation Git](#synchronisation-git) restituent une configuration stable conforme à ce qui suit. La liste de configuration ci dessous permet de comprendre comment la configuration a été initialement établie. On peut, et c'est même recommandé, ne pas procéder à ces configurations manuelles, et se fier aux versions dans Git.    

- Lancer *orbiter-NASSP*.  
- Parameters / Realism / Complex flight model: checked  
- Parameters / Realism / Limited fuel: checked  
- Parameters / Perturbations / Nonspherical gravity sources: checked  
- Parameters / Perturbations / Gravity-gradient torque: unchecked  
- Parameters / Perturbations / Atmospheric wind effects: unchecked  
- Visual effects / Planetary Effects / surface elevation, using: linear interpolation  
- Visual effects / General Effects / Particle streams: checked  
- Visual effects / General Effects / Local light sources: checked  
- Modules / Sound module for Orbiter / XRSound: checked  
- Modules / MFD modes / ProjectApolloMFD: checked    
- Modules / Miscellaneous / ApolloRTCCMFD: checked  
- Modules / Tools and dialogs / ExtMFD: checked (optionnel)  
- Extra / Vessel configuration / Project Apollo configuration / Controls / Joysticks: libre  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Multi-Threading in time acceleration: checked  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Time acceleration / Max time acceleration: 50-  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / Mesh resolution: High Resolution  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / FDAI: Smooth scrolling  
- Extra / Vessel configuration / Project Apollo configuration / Autosave / Enable autosave: checked  

## Synchronisation Git
```bash
cd ${__AS_PRJ}

rm -rf ${__AS_PRJ}/orbiter-NASSP/Scenarios
mkdir -p ${__AS_PRJ}/orbiter-NASSP/Scenarios
git checkout -- ${__AS_PRJ}/orbiter-NASSP/Scenarios

git checkout -- ${__AS_PRJ}/orbiter-NASSP/Orbiter_NG.cfg
git checkout -- ${__AS_PRJ}/orbiter-NASSP/D3D9Client.cfg
```