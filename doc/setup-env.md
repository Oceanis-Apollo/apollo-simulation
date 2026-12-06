# Setup Environement

# Terminal VSCode
Settings / Settings / Workspace  
On cherche 'terminal.integrated.DeaultProfile.windows' et un choisit le profil 'Git Bash'.  
On cherche 'terminal.integrated.env.windows' et on y ajoute:  
```json
"terminal.integrated.env.windows": {
    "_PROJECT_DIR": "${workspaceFolder}",
    "_ORBITER_VERSION": "2016",
}
```

Ajouter `~/.bashrc`:  
```bash
export _ORBITER_DIR="${_PROJECT_DIR}/orbiter-${_ORBITER_VERSION}"
```