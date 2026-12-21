# AMSO Conf
Notes de hack de la configuration AMSO. 

## Analyse des Sound Packs
[AMSO Apollo 8 Pre-Countdown update (Sound Pack)](https://www.orbiter-forum.com/resources/amso-apollo-8-pre-countdown-update-sound-pack.1537/)  
`Sound\AMSO\AS-503`:  
    countdown.wav  
    pre-countdown.wav  
C'est tout ce qu'il y a dedans!
Visiblement le nom des fichiers est hardcodé dans `orbiter-AMSO/Modules/AMSO/Apollo.dll`.  
Si on regarde dans `orbiter-AMSO/Sound/AMSO` on voit qu'il existe un certain nombre de sons identifiées par filename sur un évènement ou un préfixe + timestamp. On peut surcharger dans un sous répertoire portant le code mission (AS-503 par exemple).

### Evènements
BreathExhausted.wav
BreathNormal.wav
CabinSound.wav
CassetGrab.wav
CassetRel.wav
countdown.wav
cutoff.wav
Drill.wav
Explosion.wav
HATCH.WAV
HeloDoor.wav
HeloGear.wav
HeloGearLock.wav
HeloWinch.wav
historical.wav
ignition.wav
InboardCut.wav
JettisTower.wav
LegsDeploy.wav
LM-landing-go.wav
LM-takeoff-checklist.wav
LM-takeoff-countdown.wav
LM-takeoff-go.wav
ParaCut.wav
ParaMortar.wav
ParaNoise.wav
ParaOpen.wav
ParaOpen2.wav
ParaWind.wav
pre-countdown.wav
redalert.wav
RingSep.wav
Separation.wav
SepShield.wav
SepStage.wav
SH3-engine.wav
SpaceEVA.wav
Splachdown.wav
TowerAbort.wav
TowerSep.wav
tribute.wav
ullage.wav
Waterloop.wav

### Préfixes
Apollo-0000100.wav
LM-1011500.wav
LM-ascent-EET-0014.wav
LM-landed-EET-0017.wav
LM-landing-ALT-003000.wav
LM-landing-EET-0002.wav
