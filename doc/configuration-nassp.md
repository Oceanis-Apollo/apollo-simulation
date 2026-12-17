# Configuration NASSP  
On décrit ici la configuration pour *NASSP 8.0/Orbiter 2016 Beta r90* décrite dans [Installation NASSP ](./installation-nassp.md). Cette configuration est aussi documentée dans [NASSP Installation Information - Orbiter Forum](https://www.orbiter-forum.com/threads/nassp-installation-information.43603/) *[archive:](https://drive.proton.me/urls/W0X3CKA2X4#Wep0CpB2QQDy)*.  
NOTA BENE: La version fournie dans le repository Git projet contient à priori la configuration correcte. Pour installer cette version on utilise:
```bash
${__AS_PRJ}/scripts/post-install.sh
```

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
