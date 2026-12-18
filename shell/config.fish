set fish_greeting ""
if status is-interactive
    fish_add_path "$HOME/.local/bin"
    fish_add_path "$HOME/.scripts"
    fastfetch
    zoxide init fish | source
    starship init fish | source
    alias gpush="GIT_SSH_COMMAND='ssh -F /dev/null -i ~/.ssh/id_ed25519 -o IdentitiesOnly=yes' git push"
end
