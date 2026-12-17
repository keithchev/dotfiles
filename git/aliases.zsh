# most aliases are defined in the zsh git plugin; these are only custom or overridden aliases.
alias gt='git status -sb'
alias gr="git remote -vv"
alias gb="git branch -a -vv"
alias gbk="git branch -a -vv | grep kcc"
alias gdn="git diff --name-only"
alias glg='git log --pretty=format:"%h %Cblue %d %Cred %ad %Cgreen %ae %Creset %<(100,trunc) %s" --date=short --graph --all'

# like grhh (git reset --hard), but also deletes untracked files and directories.
# ignored files (.env, venvs, build outputs, etc) are kept; use omz's gpristine to delete those too.
# lists what will be deleted and asks for confirmation first, since this cannot be undone.
function grhhh () {
    git rev-parse --is-inside-work-tree > /dev/null || return 1
    local untracked
    untracked=$(git clean -nd) || return 1
    if [[ -n "$untracked" ]]; then
        echo "$untracked"
        read -q "?Reset to HEAD and delete these untracked files? [y/N] " || { echo; return 1; }
        echo
    fi
    git reset --hard && git clean -fd
}

function git-set-user () {
    if [[ $# -ne 2 ]]; then
        echo "Usage: git-set-user <name> <email>"
        return 1
    fi
    git config --file ~/.gitconfig.local user.name "$1"
    git config --file ~/.gitconfig.local user.email "$2"
    echo "Set user.name='$1' and user.email='$2' in ~/.gitconfig.local"
}
