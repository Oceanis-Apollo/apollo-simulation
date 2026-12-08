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

## Orbiter
On télécharge [Orbiter 2016 Beta r90 - Orbiter Forum](https://www.orbiter-forum.com/resources/orbiter-beta-r90.954/) — *[archive](https://drive.google.com/file/d/1jPltDpbUneQ_Y5bQB6LJUrmq_uQOBGQF/view?usp=drive_link)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/Orbiter_beta_r90.zip -d ${__AS_PRJ}/orbiter-2016
rm ~/Downloads/Orbiter_beta_r90.zip
```
## Installation des textures
- On télécharge [Low Res Textures.rar - Orbiter File](https://drive.google.com/file/d/1EQU9hUbt-XXvEvixUAMbo6oGgzsTQJc1/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1HkzFQ_K92vK0f7h3hRjjboqGYBLpUuYs/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`. Avec 7Zip on fait *Extract to "Low Res Textures/"*.
  ```bash
  cp -r ~/Downloads/Low\ Res\ Textures/Textures/ ${__AS_PRJ}/orbiter-2016/
  rm -rf ~/Downloads/Low\ Res\ Textures/
  rm ~/Downloads/Low\ Res\ Textures.rar
  ```
- On télécharge [Landing Site Textures - Orbiter File](https://drive.google.com/file/d/1kqeuoH37LLqe3CqiGqPTdHx2ETzU28bn/view?usp=drive_link) — *[archive](https://drive.google.com/file/d/1v5fHo8wVdvjkYs0MoV6M7tneQKaTS1XQ/view?usp=drive_link)*  
Idéalement on télécharge dans `~/Downloads/`. Avec 7Zip on fait *Extract to "LS Textures/"*.
  ```bash
  cp -r ~/Downloads/LS\ Textures/Textures/ ${__AS_PRJ}/orbiter-2016/
  cp -r ~/Downloads/LS\ Textures/Doc/ ${__AS_PRJ}/orbiter-2016/
  rm -rf ~/Downloads/LS\ Textures/
  rm ~/Downloads/LS\ Textures.rar
  ```

## Installation des textures haute résolution
On télécharge (cf. batch plus bas):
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
```bash
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Surf.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Surf.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Mask.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Mask.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Elev.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev_mod.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Elev_mod.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Label.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Label.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Cloud.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Earth/Archive/Cloud.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Surf.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Moon/Archive/Surf.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Elev.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Moon/Archive/Elev.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Label.tree -o ${__AS_PRJ}/orbiter-2016/Textures/Moon/Archive/Label.tree
```

## Installation des micro textures
Pour considérablement améliorer la texture du sol lunaire, et la rendre réaliste lorsqu’on est proche du sol, on utilise un add-on qui va produire des textures procédurales. Il s’agit du MicroTexture pack. 
Téléchargement [D3D9 MicroTexture Pack 1.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/d3d9-microtexture-pack.5496/) — *[archive]()*.
Disponible sur Orbiter Forum - D3D9 MicroTexture Pack. qu'on dézippe en racine de *&lt;orbiterBetaDir&gt;*.

ownload the surface micro textures here: https://www.orbiter-
forum.com/resources/d3d9-microtexture-pack.5496/ Scroll down to "MicroTexture Pack
for D3D9Client" and unzip to your Orbiter director