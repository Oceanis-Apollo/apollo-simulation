# TODO  
- [ ] Scénarios d'assemblage Apollo 8
- [ ] Faire un fichier XRSound;cfg par classe AMSO
- [ ] Lire http://absimp.org/orbitersim/apollolandingsites.html  

# DUN  
- [x] Etudier la solution 'JoneSoft Generic Mod Enabler' (JSGME)  
- [x] Mutualisation des textures highres  
- [n] Gestion Orbiter-2016 + orbiter-2016-beta  
- [x] Organisation des scénarios 
- [x] AMSO fonctionne en Orbiter 2016 Beta
- [x] Si on a les LS textures est ce que ca plante AMSO?
  REPONSE: Oui les objets de AMSO ne respectent pas les surfaces LS. Donc une surface virtuelle existe qui ne correspond pas avec le visuel.
- [x] Tweaker la configuration pour avoir un répertoire de scenarios organisé pour le projet.  
  On garde `orbiter-2016/Scenarios/` nettoyé par `scripts/post-install.sh`, et on crée `orbiter-2016/as_scenarios/` pour le projet apollo-simulation. Ca permet de versionner ce répertoire.  
  Solution (documentation Orbiter p51-52) variable de configuration 'Scenario_Dir' dans `orbiter-2016/Orbiter.cfg`.  
