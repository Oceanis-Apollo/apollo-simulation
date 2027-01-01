# Mission Apollo 8 AMSO

## Scenario Packs
[Apollo 8 Scenario Pack for AMSO v.1.0](https://www.orbiter-forum.com/resources/apollo-8-scenario-pack-for-amso-v-1-0.1515/) — *[archive (packs/A08 Scenario Pack.zip)](https://drive.google.com/file/d/1zDLMIiKz1EA5T67xRb3tlIUUbuS5Gisj/view?usp=sharing)*  
```bash
unzip ~/Downloads/A08\ Scenario\ Pack.zip -d ${__AS_PRJ}/orbiter-AMSO
cp -Trv ${__AS_PRJ}/orbiter-AMSO/Scenarios/AMSO ${__AS_PRJ}/orbiter-AMSO/Scenarios/SRC\ -\ AMSO
rm -rf ${__AS_PRJ}/orbiter-AMSO/Scenarios/AMSO
rm ~/Downloads/A08\ Scenario\ Pack.zip
```

## Sound Packs:
Installer *dans l'ordre*:
[Apollo 8 Soundpack (AMSO)](https://www.orbiter-forum.com/resources/apollo-8-soundpack-amso.2913/) — *[archive (packs/Apollo 8 Soundpack.zip)](https://drive.google.com/file/d/1HjrQP97E160fB_5-4YfzpxAmiAXh4MPN/view?usp=sharing)*  
[AMSO Apollo 8 Pre-Countdown update (Sound Pack)](https://www.orbiter-forum.com/resources/amso-apollo-8-pre-countdown-update-sound-pack.1537/) — *[archive (packs/AMSO Apollo 8 Pre-Countdown update (Sound Pack).zip)](https://drive.google.com/file/d/12btgWTy2V2z_NYfjubf9cB23kenYwWaf/view?usp=sharing)*  
```bash
unzip ~/Downloads/Apollo\ 8\ Soundpack.zip -d ${__AS_PRJ}/orbiter-AMSO
unzip ~/Downloads/AMSO\ Apollo\ 8\ Pre-Countdown\ update\ \(Sound\ Pack\).zip -d ${__AS_PRJ}/orbiter-AMSO
rm ~/Downloads/Apollo\ 8\ Soundpack.zip
rm ~/Downloads/AMSO\ Apollo\ 8\ Pre-Countdown\ update\ \(Sound\ Pack\).zip
```

## Commandes:
F1: dedans / dehors  
F8: intérieur, MFD / CM  


## Déroulement de la mission
Valeurs planifiées:    
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_Launch.scn`  
- Décollage: 1968-12-21 12:51:00 UTC  
  12:46:00 UTC: touche 'J', préparation de la tour  
  12:50:50 UTC: touche 'K', lancement du compte à rebours 10s  
  12:51:00 UTC: GET 000:00:00  
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-000-11-45.scn`    
- GET 000:12:45: EOI  
  mode prograde pour simuler le ORDEAL.
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-002-20-00.scn`    
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-002-45-00.scn`: solution de vol programmée    
- GET 002:50:37: TLI  
  Paramétrage planifié pour le vol:  
  - Horaire planifié TLI: GET 002:50:37  
  - Horaire Periapsis: GET 069:10:14 (milieu de GET 069:08:51, GET 069:11:36), 
  - Periapsis 60NM=111km, 
  - EqI: 167.71° (180-12.29)
  Configuration IMFD:
  ```  
  LMFD  
    MNU / Configuration
    Nodal Regression: Yes
    Miision Timer: GET
    Lambert AP Mode: ApolloP30
    Landing Target: vide
    Autoburn Max Rate: 0.5
    Entry Interface Alt: 121.9k
    AB RCS Threshold: 2.0  
    AB Throttle Down: 0.000
    Parking Orbit Alt: 185.2k
    Propagate TEj: No
    Secure cut-off: Yes
    P30 Comp. Mode: 1.000

    MNU / Course / Target Intercept
    REF: 'Earth'  
    TGT: 'Moon'  
    Src: 'x' (AS-503)   
    TEj: 'GET 002:50:37'  
    TIn: 'GET 069:08:43'  
    Offset mode: Vel. Frame (Prograde)  
    Burn Guidance Modes: off-axis  
    Transfer Types: off-plane  
    TOF-locked ?  
    Offset mode: Vel. Frame  
    Prograde
    Lon: 0.0
    Lat: 0.0
    Rad: 8000k
  RMFD
    MNU / OpMode: 0
    MAP
    MOD: -> Map-config
    Accuracy: 1.000 (Max)  
    use celbody: yes
    Time Limit: 300k
    Period Limit: No
    Hyper Limit: No
    PRJ: Self
    Dsp: All (affiche trajectoire de la lune)
    Soi:  affichage sphere d'influence
    Pln: Map Course-Plan
    Int
    Fnd: on voit la position de moon à interception
    Pln: Map Course-Plan
    Cnt: "p-moon'  
    SEL: -> Pe Ref Moon
      On règle l'offset (lon, lat, rad) pour PeA 111k et EqI=167.71 (180-12.29) on n'est ni au km ni au ° près.
      C'est l'inclinaison qui est très importante.  
    BV on s'aligne grossièrement
      On a un peu plus de 300s de carburant
    AB
  ```
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-003-00-00.scn`    
- GET 003:40:00: Séparation  
  Touche 'J' séparation CSM / SiVb  
  +8mn la SIVb pivote
  +9mn Poussée sur une orbite solaire fonction du carburant restant
  PCT (Passive Thermal Control) dit "Barbercue Roll". On s'oriente à +90° par rapport au plan orbital et on fait CTRL+'6' très courts deux fois.
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-010-30-00.scn`  
- GET 011:00:00: Midcourse correction 1 (MCC-1)  
  Configuration IMFD:  
  On conserve la configuration (MNU / Configuration) faite plus haut. On conserve la map IMFD dans RMFD.  
  Rappel:  
  - Horaire Periapsis: GET 069:10:14, 
  - Periapsis 60NM=111km, 
  - EqI: 167.71°°
  ```  
  LMFD  
    MNU / Course / Delta Velocity
    REF: 'Earth'  
    TEj: 'GET 011:00:00'  
      On règle les vecteurs (dVf, dVp, dVi) pour PeA 111k, EqI=167.71, GET 069:10:14 on n'est toujours pas au km ni au ° près.
      Mieux vaut viser un peu en dessous de PeA (entre 105 et 110km)
    BV on s'aligne grossièrement
    AB
  ```
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-060-30-00.scn`  
- GET 061:08:51: Midcourse correction 2 (MCC-2)  
  Même procédure que MCC-1

  ou...
  
  On conserve la configuration (MNU / Configuration) faite plus haut. On conserve la map IMFD dans RMFD.  
  ```  
  LMFD  
    MNU / Course / Planet Approach  
    REF: 'Moon'  
    TGT: 'l' equateur
    Src: 'x' (AS-503)
    TEj: 'GET 061:08:51'  
    PeT: 'GET 069:10:14' on corrige pour avoir la meilleure valeur sur Map
    EqI: On fait au mieux (on regarde aussi map RMFD)
    PeA: On regarde sur Map RMFD
      NOTA: Sur Map PeA et PeT bougent alors on attend 10-15mn avant (≈GET 060:54:00) pour lancer le BV définitif
      Mieux vaut viser un peu en dessous de PeA vers 107km 5mn avant la date fatidique.
    BV on s'aligne grossièrement
    AB
  ```
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-061-15-00.scn`  
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-068-30-00.scn`  
- GET 069:08:51: Entrée en orbite lunaire (LOI 1, Lunar Orbit Insertion 1)  
  60x170NM = 111x315km GET 069:08:51  
  On conserve la configuration (MNU / Configuration) faite plus haut. On conserve la map IMFD dans RMFD.  
  ```  
  LMFD  
    MNU / Course / Orbit Insert  
    REF: 'Moon'  
    Eccentricity: On tatonne pour trouver ApA environ 315km.
      Côté map il faut utiliser SEL pour voir ApA et PeA. Vérifier jusqu'à approcher du burn.  
    BV on s'aligne grossièrement
    AB
  ```  
  A partir de là on compte les orbites au passage par le Pe (noter sa latitude Lpe sur OrbitMFD). Un période de rotation T vaut environ 7750s (2h09mn).  
- GET 073:32:17: Plus exactement à la 2eme révolution (environ 4h20 plus tard) on passe sur le Perigée, et faire une circularisation. Lunar Orbit Insertion 2 (LOI-2) paramètres planifiés: 60x60NM = 111x111km, EqI=167.71°, burn: GET 069:08:51, BT 9.5s.  
  RMFD: OrbitMFD
  LMFD: IMFD
  ```
  MNU / Orbital
  On voit le burn Time BT.  
  Dans Orbit MFD on voit le temps pour atteindre le périgée PeT.
  Lorsque Pet vaut la moitié de BT il faut engager AB
  ```
A partir de maintenant c'est bien de noter les GET des révolutions.
Exemple:
```
Lat origine: 60°
r1 GET 069:08:51 LOI-1
r2 GET 071:17:58
r3 GET 073:30:00 LOI-2
r4 GET 075:29:00
r5 GET 077:28:00
r6 GET 079:27:00
r7 GET 081:26:00
r8 GET 083:26:00
r9 GET 085:25:00
r10 GET 087:24:00
```
Sur l'orbite circularisée, la période est d'environ 2h00. Comme ils repartent à GET 89:16:10 ca fait environ 15h44 entre LOI-2 et le départ. Soit 7 révolutions complètes supplémentaires (r3 à r9). Le départ à lieu pendant r10. 
`orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-089-10-00.scn`   
- GET 089:16:10: Plus exactement pendant la 10eme révolution, Trans Earth Injection (TEI).   
  Les horaires sont variables par rapport à l'historique car les périodes des 10 révolutions n'ont forcément pas été rigoureusement égales aux périodes historiques. On cherche une solution de retour.  
  LMFD: IMFD et RMFD: IMFD lié au précédent
  ```
  LMFD
  MNU / Base Approach
  Ref: 'Earth'
  Src: 'Moon' on raisonne comme si on allait modifier l'orbite lunaire pour viser un point sur Terre
  Approach for Re-Entry
  ProGrade
  Lon: -165.00 (165.00W longitude prévue cf. press kit)
  Lat: 4,917 (4°55"N d'après le press kit)
  Alt: 121.9k
  ReA: 6.5° issu du document post flight
  Ant: 15°
  RMFD
  Couplé avec LMFD 0
  Orbit Eject
  Base Approach
  Realtime
  Sur LMFD (principal)
  NOTE: La solution Base Approach est d'autant meilleure qu'on fait le calcul tard. On va revoir ce problème pour MCC-3.  
  On règle TEj à environ GET 089:16:10 (horaire historique planifié précision inutile), on monte Hint jusqu'à avoir un Ret à environ GET 146:46:13 (historique planifié pour l'entrée atmosphérique). On ne veut pas des horaires précis mais optimaux.  
  Si on est curieux avec un RMFD IMFD/Map on voit que la solution Base Approach est figée par pas; En particulier il est impossible de changer le PeA c'est donc une solution approximative. La MCC-3 va rectifier ca.  
  Sur RMFD
  On change TEj pour minimiser dV. En fait la solution se trouve au périgée de la trajectoire bleue proposée à Orbit Eject par Base Approach.  
  On égalise les TEj des deux côtés pour la forme (ca changera rien)  
  On refait une vérification 5mn avant le burn.  
  C'est le Orbit Eject qui commande BV et AB.  
  ATTENTION: Il y a des corrections longtemps après le burn principal. EN particulier les rotations d'attitude sont très lentes.  
  ```
  Il faut noter TEj, et ReT d'un point de vue théorique pour avoir TEj + 15h pour MCC3.  
  Juste après le burn on passe RMFD à IMFD/Map  
  ```
  REF: 'Earth'  
  Cnt: 'p-earth'  
  On supprime temporairement Plan pour consulter le PeA estimé à ce stade.  
  ```
  On contrôle les paramètres de rentrée. EN particulier le PeA qui devrait être sous les 120k.  
`orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-104-06-00.scn`  
- GET 104:16:10: (ou plutôt 15h pile après le TEj de la TEI) Midcourse correction 3 (MCC-3)  
   Autour de GET 104:00:00 on est du point de vue du simulateur en orbit Sun, la trajectoire est pourrie. IL faut refaire une MCC-4 qui n'est pas historique.  
  On utilise LMFD seul  
  ```
  LMFD
  MNU / Base Approach
  Ref: 'Earth'
  Src: 'x'
  Approach for Re-Entry
  ProGrade
  Lon: -165.00 (165.00W longitude prévue cf. press kit)
  Lat: 4,917 (4°55"N d'après le press kit)
  Alt: 121.9k
  ReA: 6.5° issu du document post flight
  Ant: 15°
  TEj: GET 104:16:10 en fait TEj de la TEI +15h00
  ```
  NOTE: Normalement RMFP IMFD/Plan est couplé à LMFD. On voit que le PeA est stupide. C'est parce qu'on est trop loin de la Terre, et c'est la raison pour laquelle il faudra une MCC-4.Sans refaire une 2eme correction (par exemple vers GET 136:00:00) onn loupe la rentrée.
`orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-105-00-00.scn`  
`orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-136-00-00.scn`  
- MCC-4 non historique.  
  On regarde Orbiter MFD, et on prévoit une correction 20h00 environ avant le périgée terrestre, soit approximativement la rentrée atmosphérique. 
  Même réglage qu précédemment.
  ```
  LMFD
  MNU / Base Approach
  Ref: 'Earth'
  Src: 'x'
  Approach for Re-Entry
  ProGrade
  Lon: -165.00 (165.00W longitude prévue cf. press kit)
  Lat: 4,917 (4°55"N d'après le press kit)
  Alt: 121.9k
  ReA: 6.5° issu du document post flight
  Ant: 15°
  RMFD
  MNU / Map (couplé avec LMFD)
  On coupe plan et on obtient le PeT actuel prévu 
  On s'en sert de TEj dans LMFD en déduisant 20h00
  LMFD
  TEj: PeT - 20h00
  On règle Hint pour obtenir une solution toujours aux environs de GET 146:00:00.  
  Sur RMFD en mode Plan on vérifie que PeA est inférieur à 100k (autour de 50-60k c'est bien).  
  ```
`orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-145-00-00.scn`  
- GET 146:31:13: Séparation CM /SM
  C'est un horaire historique, mais le plan prévoit la chose suivante:  
  15mn avant 400000ft (121.9k) d'altitude i.e 15mn avant l'interface atmosphérique. L'horaire de rentrée, on l'a dans IMFD / Base Approach paramètre ReT. Donc on sépare 15mn avant (900s). Touche 'J'.  
  On laisse le SM finir son burn avant de bouger le CM.  
  On se place grossièrement en retrograde.  
  LMFD Surface.  
  RMFD Map.  
  Puis on orient la Terre au dessus du siège pilote.  
  On active AOA-180-Lock, touche 'ENTER NUM' (activer/désactiver même touche).  
  Pendant la descente on regarde ACC. 30-60m/s² c'est bien, 90m/s² c'est le max.  
  Pour réduire l'accélération on relève le CM (AOA dans les valeurs positives) i.e touche '8 NUM', pour reprendre de l'accélération touche '2 NUM'.  

Picth vers le bas (touche '8') pour réduire ACC.

#:# Bibliographie
- [Documentation AMSO](../../../orbiter-AMSO/Doc/AMSO/AMSO-User-manual.doc)  

