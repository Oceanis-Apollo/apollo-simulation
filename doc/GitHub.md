# GitHub
Comment s'authentifier dans le repository [apollo-simulation - GitHub](https://github.com/Oceanis-Apollo/apollo-simulation)  

```bash
ssh-keygen -t ed25519 -C "oceanis.apollo@pm.me"
# Sauvegarde dans /P/dev/git/apollo-simulation/.ssh/id_ed25519 (crée 2 fichiers)
# no passphrase
eval "$(ssh-agent -s)"
ssh-add /P/dev/git/apollo-simulation/.ssh/id_ed25519
```

Ajouter la clef publique dans l'interface GitHub (title: 'oceanis.apollo@pm.me'), `cat /P/dev/git/apollo-simulation/.ssh/id_ed25519.pub`, allow write access.
```bash
ssh -T git@github.com
git clone git@github.com:Oceanis-Apollo/apollo-simulation.git
cd apollo-simulation
git config user.name "Oceanis Apollo"
git config user.email oceanis.apollo@pm.me
git config core.autocrlf true
```
