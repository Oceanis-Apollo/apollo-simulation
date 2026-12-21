# Textures High Res
Les textures High Res de la Terre et de la Lune sont très gourmandes en espace. On les stocke donc dans un espace mutuel `${__AS_PRJ}/orbiter-commons/Textures/`. Dans les installations NASSP et AMSO on les linke par des arccourcis

```bash
mkdir -p ${__AS_PRJ}/orbiter-commons/Textures/Earth/Archive/
mkdir -p ${__AS_PRJ}/orbiter-commons/Textures/Moon/Archive/
${__AS_PRJ}/scripts/download-textures-high-res.sh
mv ${__AS_PRJ}/orbiter-AMSO/Textures/Earth/Archive ${__AS_PRJ}/orbiter-AMSO/Textures/Earth/Archive-bak
mv ${__AS_PRJ}/orbiter-NASSP/Textures/Earth/Archive ${__AS_PRJ}/orbiter-NASSP/Textures/Earth/Archive-bak
mv ${__AS_PRJ}/orbiter-AMSO/Textures/Moon/Archive ${__AS_PRJ}/orbiter-AMSO/Textures/Moon/Archive-bak
mv ${__AS_PRJ}/orbiter-NASSP/Textures/Moon/Archive ${__AS_PRJ}/orbiter-NASSP/Textures/Moon/Archive-bak
echo ${__AS_PRJ}
```

Terminal admin
```cmd
set __AS_PRJ=<path adéquat>
echo %__AS_PRJ%
cd /D %__AS_PRJ%\orbiter-AMSO\Textures\Earth
mklink /D Archive "..\..\..\orbiter-commons\Textures\Earth\Archive"
cd /D %__AS_PRJ%\orbiter-AMSO\Textures\Moon
mklink /D Archive "..\..\..\orbiter-commons\Textures\Moon\Archive"
cd /D %__AS_PRJ%\orbiter-NASSP\Textures\Earth
mklink /D Archive "..\..\..\orbiter-commons\Textures\Earth\Archive"
cd /D %__AS_PRJ%\orbiter-NASSP\Textures\Moon
mklink /D Archive "..\..\..\orbiter-commons\Textures\Moon\Archive"
```
