# GitHub
Comment s'authentifier dans le repository [github.com:Oceanis-Apollo/apollo-simulation](https://github.com/Oceanis-Apollo/apollo-simulation) et faire le setup.  

## Setup
```bash
ssh-keygen -t ed25519 -C "oceanis.apollo@pm.me XXX" # XXX: identification supplémentaire
# Sauvegarde dans ${TMP}/id_ed25519 (crée 2 fichiers)
# no passphrase
eval "$(ssh-agent -s)"
ssh-add ${TMP}/id_ed25519
```
Ajouter la clef publique dans l'interface GitHub (title: 'oceanis.apollo@pm.me XXX'), `cat ${TMP}/id_ed25519.pub`, allow write access.
```bash
cd <path_to_git_root>
ssh -T git@github.com
git clone git@github.com:Oceanis-Apollo/apollo-simulation.git
cd apollo-simulation
git config user.name "Oceanis Apollo"
git config user.email oceanis.apollo@pm.me
git config core.autocrlf true
mv ${TMP}/id_ed25519.pub ./.ssh
mv ${TMP}/id_ed25519 ./.ssh
```

## Connexion
Dans un terminal VisualStudioCode en chargeant `<path_to_git_root>/apollo-simulation/apollo-simulation.code-workspace`.  
```bash
eval "$(ssh-agent -s)"
ssh-add ${__AS_PRJ}/.ssh/id_ed25519
ssh -T git@github.com
```
