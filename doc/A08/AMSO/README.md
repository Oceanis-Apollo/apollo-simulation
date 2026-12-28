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
  On conserve la configuration (MNU / Configuration) faite plus haut. On conserve IMFD dans RMFD.  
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
  
  On conserve la configuration (MNU / Configuration) faite plus haut. On conserve IMFD dans RMFD.  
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
- `orbiter-AMSO\Scenarios\Apollo-08\Apollo-08_m01_GET-069-00-00.scn`  
- GET 069:08:51: Entrée en orbite lunaire (LOI 1, Lunar Orbit Insertion 1)  
  60x128.7NM = 111x237 km GET 069:08:51  

## Bibliographie
- [Documentation AMSO](../../../orbiter-AMSO/Doc/AMSO/AMSO-User-manual.doc)  
- [Post Launch Mission Operation Report - Apollo Flight Journal](https://apollojournals.org/afj/ap08fj/pdf/a08-postlaunch-rep.pdf)
