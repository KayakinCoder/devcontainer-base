# this runs *every* time you start your devcontainer

# determine if this is the first start of the container, and if it is set things up.
# started.json is gitignored and won't exist on the very first start
started_file="$DEVCONTAINER_ROOT/.build/started.json"
if [[ -f "$started_file" ]]; then
  started=$(jq -r ".started" < "$started_file")
else
  started=0
fi

if [[ $started == *"1"* ]]
  then
    # nothing yet
    printf ""
  else
    # your dotfiles should be installing, if you've enabled any
    # here we wait for you to confirm that the dotfiles installation is complete
    echo -e "\n\nWait...\n"
    read -p $'\n\nPress [Enter] once your dotfiles (if any) have finished installing to continue with setup...\n'

    # set up repos
    source "$DEVCONTAINER_ROOT/.build/repos/setup.sh"

    # Customize an AGENTS.md for your devcontainer
    # The project-agents.md gets copied to your /workspaces root. When using an agent in scenarios
    # where cross-repo context would be helpful, start your agent at /workspaces
    cp "$DEVCONTAINER_ROOT/project-agents.md" "/workspaces/AGENTS.md"

    # update our json to indicate that we've successfully completed initial startup, so that next start we won't
    # rerun all of this
    startup=$(jq --null-input '{"started":1}')
    echo $startup > "$started_file"
fi

printf "\n 🚀 Devcontainer up and running! \n"
