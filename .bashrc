# Android Development Environment Variables
if [[ -z ${JAVA_HOME:-} && -d '/c/Program Files/Eclipse Adoptium/jdk-25.0.4.7-hotspot/bin' ]]; then
    export JAVA_HOME='/c/Program Files/Eclipse Adoptium/jdk-25.0.4.7-hotspot'
fi
export ANDROID_HOME="${ANDROID_HOME:-$HOME/.local/android-sdk}"

_configure_path() {
    local -a inherited_path preferred_path unique_path
    local -A seen
    local directory directory_key
    local IFS=:
    # Keep a trailing empty entry long enough to deduplicate it too.
    read -r -a inherited_path <<< "${PATH-}:"

    for directory in \
        "$HOME/AppData/Local/Programs/OpenAI/Codex/bin" \
        "$HOME/.local/scrcpy/scrcpy-win64-v3.3.4/" \
        "$HOME/.local/gradle/gradle-9.6.1/bin" \
        "$ANDROID_HOME/emulator" \
        "$ANDROID_HOME/platform-tools" \
        "$ANDROID_HOME/cmdline-tools/latest/bin" \
        "${JAVA_HOME:+$JAVA_HOME/bin}" \
        "$HOME/AppData/Local/DockerSandboxes/bin" \
        "/c/Program Files (x86)/GnuWin32/bin" \
        "$HOME/.local/bin" \
        "/c/Git/Gif/ffmpeg/bin"; do
        if [[ -d $directory ]]; then
            preferred_path+=("$directory")
        fi
    done

    for directory in "${preferred_path[@]}" "${inherited_path[@]}"; do
        directory_key=$directory
        while [[ $directory_key == *[!/]*/ ]]; do
            directory_key=${directory_key%/}
        done
        if [[ ! ${seen["path:$directory_key"]+set} ]]; then
            unique_path+=("$directory")
            seen["path:$directory_key"]=1
        fi
    done
    export PATH="${unique_path[*]}"
}
_configure_path
unset -f _configure_path

export FZF_DEFAULT_COMMAND='fd --hidden --exclude .git'
export AGY_CLI_AUTO_COMPACT_OVERRIDE=1M

if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi

if [[ -r "$HOME/.secrets/exports.sh" ]]; then
    source "$HOME/.secrets/exports.sh"
fi

alias vif='vim $(fzf --preview "bat --color=always {}" --preview-window=up:50%)'
alias cdf='cd $(find . -type d | fzf)'
alias tree='eza --tree --git-ignore -a --ignore-glob=".git" .'
alias code='"$HOME/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide"'

alias gl="git pull"
alias gp="git push"
alias gsw="git switch"
alias gswc="git switch --create"

# export CLAUDE_CODE_DISABLE_MOUSE_CLICKS=1

alias c="claude --model opus"
# 구독제에서는 프롬프트 캐싱 세분화가 불필요하고 오히려 낭비
# c5() { ( export FORCE_PROMPT_CACHING_5M=1; claude "$@" ); }
# c60() { ( export ENABLE_PROMPT_CACHING_1H=1; claude "$@" ); }
# help() { ( export DISABLE_PROMPT_CACHING=1; claude -p "$@" ); }

agent-update() {
    local -a failed=()

    if command -v claude >/dev/null 2>&1; then
        echo "==> claude update"
        claude update || failed+=(claude)
    fi

    if command -v agy >/dev/null 2>&1; then
        echo "==> agy update"
        agy update || failed+=(agy)
    fi

    if command -v copilot >/dev/null 2>&1; then
        echo "==> copilot update"
        copilot update || failed+=(copilot)
    fi

    if command -v codex >/dev/null 2>&1; then
        echo "==> codex update"
        PATH="/c/WINDOWS/system32:$PATH" codex update || failed+=(codex)
    fi

    if (( ${#failed[@]} > 0 )); then
        echo "Failed: ${failed[*]}" >&2
        return 1
    fi
}
