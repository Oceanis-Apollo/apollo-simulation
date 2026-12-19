# Ce script peut être lancé à tout moment il ne supprime pas de données utilisateur pas plus qu'il les met à jour. Il permet simplementd e travailler dans une configuration optimale.

# Necessite que la variable __AS_PRJ soit correctement initialisée.
if [ -z "${__AS_PRJ}" ]
then
    echo "__AS_PRJ not set" 1>&2
    exit 1
fi

# This function backups a dir or a file with its path relative to __AS_PRJ passed as argument.
backup() {
    __src_path="${__AS_PRJ}/${1}"
    __dst_path="${__AS_PRJ}/bak/${1}"
    # Si le répertoire parent de la destination n'existe pas il faut le créer
    __dst_dir=$(dirname "${__dst_path}")
    if [ ! -d "${__dst_dir}" ]
    then
        mkdir -p "${__dst_dir}"
    fi
    # backup répertoire
    if [ -d "${__src_path}" ]
    then
        # Si le répertoire destination existe déjà il faut copier par dessus et non pas dedans. Puis on supprime la source.
        if [ -d "${__dst_path}" ]
        then
            cp -TR "${__src_path}" "${__dst_path}"
            rm -rf "${__src_path}"
        # Si le répertoire destination n'existe pas encore on effectue un simple mv (rename).
        else
            mv "${__src_path}" "${__dst_path}"
        fi
    elif [ -f "${__src_path}" ]
    then
        mv "${__src_path}" "${__dst_path}"
    else
        echo "WARNING: ${__src_path} does not exist"
    fi
}

# Cette fonction met à jour un fichier de configuration FILE avec une ligne contenant CLEF = VALZUR.
# Les arguments de cette fonction sont $1=FILE, $2=CLEF, $3=VALEUR
update_config() {
    fichier="$1"
    cle="$2"
    valeur="$3"

    if [ ! -f "$fichier" ]; then
        echo "Erreur : Le fichier $fichier n'existe pas." >&2
        return 1
    fi

    tmp_file=$(mktemp)

    awk -v key="$cle" -v val="$valeur" '
    BEGIN {
        found = 0
        modified = 0
    }
    {
        if ($0 ~ "^[[:space:]]*" key "[[:space:]]*=") {
            found = 1
            current_val = $0
            sub("^[[:space:]]*" key "[[:space:]]*=[[:space:]]*", "", current_val)
            sub("[[:space:]]*$", "", current_val)
            
            if (current_val != val) {
                print key " = " val
                modified = 1
            } else {
                print $0
            }
        } else {
            print $0
        }
    }
    END {
        if (!found) {
            print key " = " val
            modified = 1
        }
        if (modified) exit 2
    }
    ' "$fichier" > "$tmp_file"

    status=$?

    if [ $status -eq 2 ]; then
        mv "$tmp_file" "$fichier"
        echo "[$cle] mis à jour -> $valeur"
    elif [ $status -eq 0 ]; then
        rm -f "$tmp_file"
        echo "[$cle] déjà conforme."
    else
        rm -f "$tmp_file"
        echo "Erreur lors du traitement de [$cle]." >&2
        return 1
    fi
}

# Initialisation du fichier de configuration Orbiter_NG.cfg
#### git fetch origin
#### git restore --source=origin/nassp -- orbiter-2016/Orbiter_NG.cfg

# Fait une mise à jour des textures dans orbiter-2016-communs/Textures/ à partir de orbiter-2016-beta/Textures/
# On ne doit pas surcharger les fichiers de texture highres Earth et Moon.
if [ -d "${__AS_PRJ}/orbiter-2016-beta/Textures/Earth/Archive"]
then
    mv ${__AS_PRJ}/orbiter-2016-beta/Textures/Earth/Archive ${__AS_PRJ}/orbiter-2016-beta/Textures/Earth/Archive-bak
fi
if [ -d "${__AS_PRJ}/orbiter-2016-beta/Textures/Moon/Archive"]
then
    mv ${__AS_PRJ}/orbiter-2016-beta/Textures/Moon/Archive ${__AS_PRJ}/orbiter-2016-beta/Textures/Moon/Archive-bak
fi
cp -rv ${__AS_PRJ}/orbiter-2016-beta/Textures ${__AS_PRJ}/orbiter-2016-commons/Textures

# Inclusion, dans tous les fichiers Moon.cfg des directives:
# ElevationResolution = 0.5
# MaxPatchResolution = 19
for moon_file in $(find ${__AS_PRJ}/orbiter-2016-beta/ -name "Moon.cfg")
do
    echo "update_config ${moon_file} ElevationResolution = 0.5"
    update_config "${moon_file}" "ElevationResolution" "0.5"
    echo "update_config ${moon_file} MaxPatchResolution = 19"
    update_config "${moon_file}" "MaxPatchResolution" "19"
done

# Suppression des scénarios inutiles (stockage dans répertoire bak/).
#### backup "orbiter-2016/Scenarios/2016 Edition/"
#### backup "orbiter-2016/Scenarios/Challenges/"
#### backup "orbiter-2016/Scenarios/Checklists"
#### backup "orbiter-2016/Scenarios/Delta-glider"
#### backup "orbiter-2016/Scenarios/Demo"
#### backup "orbiter-2016/Scenarios/Dragonfly"
#### backup "orbiter-2016/Scenarios/Launch sites and spaceports"
#### backup "orbiter-2016/Scenarios/Navigation"
#### backup "orbiter-2016/Scenarios/Satellites and Probes"
#### backup "orbiter-2016/Scenarios/Shuttle-A"
#### backup "orbiter-2016/Scenarios/Space Shuttle Atlantis"
#### backup "orbiter-2016/Scenarios/Space Stations"
#### backup "orbiter-2016/Scenarios/Tests"
#### backup "orbiter-2016/Scenarios/The Solar System"
#### backup "orbiter-2016/Scenarios/Tutorials"
#### backup "orbiter-2016/Scenarios/Views"
#### backup "orbiter-2016/Scenarios/Playback/Atlantis undocking.scn"
#### backup "orbiter-2016/Scenarios/Playback/Glider in orbit 1.scn"
#### backup "orbiter-2016/Scenarios/Playback/Glider in orbit 2.scn"
