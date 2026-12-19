mkdir -p ${__AS_PRJ}/orbiter-2016-commons/Textures
if [ -d "${__AS_PRJ}/orbiter-2016-beta" ]
then
    cp -Trv ${__AS_PRJ}/orbiter-2016-beta/Textures ${__AS_PRJ}/orbiter-2016-commons/Textures
fi
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Surf.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Surf.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Mask.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Mask.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Elev.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Elev_mod.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Elev_mod.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Label.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Label.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Earth/Cloud.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Earth/Archive/Cloud.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Surf.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Moon/Archive/Surf.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Elev.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Moon/Archive/Elev.tree
curl https://mirror.orbiter-radio.uk/orbiter/assets/packages/tree/Moon/Label.tree -o ${__AS_PRJ}/orbiter-2016-commons/Textures/Moon/Archive/Label.tree
