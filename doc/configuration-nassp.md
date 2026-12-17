# Configuration NASSP  
On décrit ici la configuration pour *NASSP 8.0/Orbiter 2016 Beta r90* décrite dans [Installation NASSP ](./installation-nassp.md).  
NOTA BENE: La version fournie dans le repository Git projet contient à priori la configuration correcte. Pour installer cette version on utilise:
```bash
${__AS_PRJ}/scripts/post-install.sh
```

- Lancer Orbiter_ng.exe  
- Parameters / Complex flight model: checked  
- Parameters / Limited fuel: checked  
- Parameters / Nonspherical gravity sources: checked  
- Parameters / Gravity-gradient torque: unchecked  
- Parameters / Atmospheric wind effects: unchecked  
- Visual effects: libre 
- Visual effects / Planetary Effects / surface elevation, using: linear interpolation  
- Visual effects / General Effects / Particle streams: checked  
- Visual effects / General Effects / Local light sources: checked  
- Modules / XRSound: checked  
- Modules / ProjectApolloMFD: checked    
- Modules / ApolloRTCCMFD: checked  
- Modules / ExtMFD: checked (optionnel)  
- Video: libre  
- Video / Multiple displays: si nécessaire  
- Video / Disable vertical sync. checked  
- Extra / Vessel configuration / Project Apollo configuration / Controls: Joystick  
- Joystick: disabled  
- Extra / Vessel configuration / Project Apollo configuration / Miscellaneous / Multi-Threading in time acceleration: checked  
- Extra / Vessel configuration / Project Apollo configuration / Max time acceleration: 50-  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / Mesh resolution: High Resolution  
- Extra / Vessel configuration / Project Apollo configuration / Visuals / FDAI: Smooth scrolling  
- Extra / Vessel configuration / Project Apollo configuration / Autosave / Enable autosave: checked  
