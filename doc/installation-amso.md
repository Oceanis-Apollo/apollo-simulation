# Installation AMSO  
La documentation de référence pour l'installation de AMSO est [AMSO User manual](https://www.acsoft.ch/AMSO/AMSO-User-manual.doc) - *[archive (documentation/tuto/AMSO-User-manual.doc)](https://drive.proton.me/urls/DMB7Z5361M#S4YhrV0IVTiJ)*. C'est une documentation de démarrage s'il est nécessaire d'en disposer d'une. On lui préfèrera la doc livrée avec l'addon lorsqu'il est déployé dans Orbiter. AMSO (release pour Orbiter 2016) fonctionne avec la version *Orbiter 2016 Core*.  

On effectue l'installation de AMSO dans le répertoire `orbiter-AMSO/`
```bash
export __AS_ORBITER_HOME=${__AS_PRJ}/orbiter-AMSO
```

## Installation Orbiter 2016 Beta r90
AMSO fonctionne correctement avec Orbiter 2016 Beta r90, donc on utilise cette version qui est la même que celle qu'on utilise pour AMSO.
- [Installation Orbiter 2016 Beta r90](./installation-orbiter-2016-beta-r90.md)

## Installation AMSO
On télécharge la [dernière release de AMSO pour Orbiter 2016](https://www.acsoft.ch/AMSO/2016/2016.html) — *[archive (add-ons/AMSO-2016-123-191221.zip)](https://drive.google.com/file/d/14ULiWo2ZGvLPK-phg21O3-61E7ywzjtI/view?usp=sharing)*.  
Idéalement on télécharge dans `~/Downloads/`.  
```bash
unzip ~/Downloads/AMSO-2016-123-191221.zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/AMSO-2016-123-191221.zip
```

## Installation Sound Bridge OS
AMSO a été conçu pour utiliser Orbiter Sound comme moteur de son. Mais l'usage, désormais veut qu'on utilise XRSound dans Orbiter. Pour pouvoir utiliser les sons de AMSO, il faut alors disposer d'un bridge qui permet à XRSound d'utilser des fichiers d'Orbiter Sound. [SoundBridge 2.0 - Orbiter Forum](https://www.orbiter-forum.com/resources/soundbridge.204/) — *[archive (add-ons/SoundBridge2.0.zip)](https://drive.google.com/file/d/12qGNpZLfT2zIC770p9m-WLDctlLEOZZh/view?usp=sharing)*.

```bash
unzip ~/Downloads/SoundBridge2.0.zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/SoundBridge2.0.zip
```
NOTE: A priori les commandes `git checkout` qu'on effectue au paragraphe [Synchronisation Git](#synchronisation-git) restituent une configuration stable conforme à ce qui suit. Les listes de configuration ci dessous permettent de comprendre comment la configuration a été initialement établie. On peut, et c'est même recommandé, ne pas procéder à ces configurations manuelles, et se fier aux versions dans Git.  

- Lancer *orbiter-AMSO*.  
- Modules / Sound module for Orbiter / Orbiter Sound: checked

## Configuration AMSO
La configuration définitive ou tweakée par la suite est maintenue dans Git.
- Lancer *orbiter-AMSO*.  
- Parameters / Realism / Complex flight model: checked  
- Parameters / Realism / Damage and failure simulation: libre  
- Parameters / Realism / Limited fuel: checked  
- Parameters / Perturbations / Gravity-gradient torque: unchecked  
- Visual effects / General Effects / Particle streams: checked  
- Visual effects / General Effects / Ambient light level: 15-30  

On désactive les communications ATC (aléatoires Orbiter) en écrivant dans le fichier `orbiter-AMSO\XRSound\XRSound.cfg` (maintenu dans Git)  
```cfg
[SOUND_FILES]
AudioGreeting = none
[ATC]
Folder = none
```

## MFD
- Interplanetary MFD (IMFD) <--
- Lunar Transfer MFD (LTMFD) <--
- BurnTimeCalc MFD (BTC)
- AeroBrake MFD

## Synchronisation Git
```bash
cd ${__AS_PRJ}

rm -rf ${__AS_PRJ}/orbiter-AMSO/Scenarios
mkdir -p ${__AS_PRJ}/orbiter-AMSO/Scenarios
git checkout -- ${__AS_PRJ}/orbiter-AMSO/Scenarios

git checkout -- ${__AS_PRJ}/orbiter-AMSO/Orbiter_NG.cfg
git checkout -- ${__AS_PRJ}/orbiter-AMSO/D3D9Client.cfg
git checkout -- ${__AS_PRJ}/orbiter-AMSO/XRSound/XRSound.cfg
```

## Custo
Ici sont notées les customisations et corrections opérées à postériori sur la configuration de base exposée plus haut. En général les modifications sont versionnées dans Git.  

- Suppression de sons dans `orbiter-AMSO/XRSound/XRSound.cfg`: 
  ```
  MusicFolder = none
  Touchdown = none
  YouAreClearedToLand = none
  DockingCallout = none
  UndockingCallout = none
  MusicPlayExternal = off
  AltitudeCalloutsGroup = none
  DockingDistanceCalloutsGroup = none
  MachCalloutsGroup = none
  ```
- Ajout du MFD natif Tools and Dialogs / ScnEditor.  

- Ajout de Interplanetary MFD (IMFD)  
  On télécharge la [Interplanetary MFD 5.7](https://www.orbiter-forum.com/resources/interplanetary-mfd.5500/) — *[archive (add-ons/IMFD57.zip)](https://drive.google.com/file/d/1OxIqsvSwAQC4EjufVhtxbgy-82kX2bkr/view?usp=sharing)*.  
  Idéalement on télécharge dans `~/Downloads/`.  
    ```bash
  unzip ~/Downloads/IMFD57.zip -d ${__AS_PRJ}/orbiter-AMSO
  rm ~/Downloads/IMFD57.zip
  ```
  - Modules / Miscellaneous / InterMFD57: checked

  