#!/bin/bash
# Configure tmux and Bash completion for kubectl and Terraform in Git Bash.
# Run "source ./cli-setup-devops.sh" to keep the aliases and $do in the current shell.

configure_tmux() {
    # F1 replaces Ctrl+B as the prefix. Press F1 twice to send it to the pane.
    tmux unbind C-b
    tmux set -g prefix F1
    tmux bind F1 send-prefix

    # Window switching, copying, and pasting work without the prefix.
    tmux setw -g mode-keys vi
    tmux bind-key -n F2 next-window
    tmux bind-key -n F4 copy-mode
    tmux bind-key -n F5 paste-buffer -p
}

configure_kubectl_shortcuts() {
    alias kgall='kubectl get all'
    alias kg='kubectl get '
    alias kd='kubectl describe '
    alias kdel='kubectl delete '
    alias kl='kubectl logs'
    alias ka='kubectl apply -f '
    alias kctx='kubectl use-context '

    # Expand $do unquoted to pass each kubectl option as a separate argument.
    do='--dry-run=client -o yaml'
}

ensure_bashrc_line() {
    local bashrc_path="$1"
    local line="$2"
    local description="$3"
    shift 3

    # Match the complete literal line to avoid duplicates on subsequent runs.
    if grep -Fqx -- "$line" "$bashrc_path" 2>/dev/null; then
        printf '%s is already configured in %s.\n' "$description" "$bashrc_path"
        return 0
    fi

    # Any remaining arguments are inserted before the new configuration line.
    if ! printf '%s\n' "$@" "$line" >> "$bashrc_path"; then
        return 1
    fi
    printf 'Added %s to %s.\n' "$description" "$bashrc_path"
}

configure_kubectl_completion() {
    local bashrc_path="$1"
    local kubectl_path

    echo "Setting up kubectl completion in Git Bash..."
    if ! kubectl_path=$(command -v kubectl); then
        echo "ERROR: kubectl was not found on PATH." >&2
        return 1
    fi
    printf 'Found kubectl at %s\n' "$kubectl_path"

    # Load kubectl's completion script before registering its function for k.
    ensure_bashrc_line "$bashrc_path" 'source <(kubectl completion bash)' \
        "kubectl completion" || return 1
    ensure_bashrc_line "$bashrc_path" 'alias k=kubectl' \
        "the k alias" || return 1
    ensure_bashrc_line "$bashrc_path" 'complete -o default -F __start_kubectl k' \
        "completion for k" || return 1

    source "$bashrc_path"
    echo "Type kubectl get or k get, then press Space and Tab."
}

configure_terraform_completion() {
    local bashrc_path="$1"

    echo "Setting up Terraform completion in Git Bash..."
    if ! command -v terraform >/dev/null 2>&1; then
        echo "ERROR: Terraform was not found on PATH." >&2
        return 1
    fi
    terraform version

    # The installer may choose another startup file, so check .bashrc as well.
    if terraform -install-autocomplete; then
        echo "Terraform's built-in completion installer succeeded."
    else
        echo "Terraform's built-in installer failed. Applying the Bash configuration directly."
    fi
    ensure_bashrc_line "$bashrc_path" 'complete -C terraform terraform' \
        "Terraform completion" '' \
        '# Terraform autocomplete - permanent configuration' || return 1

    # Reload the profile and verify that Bash registered Terraform completion.
    source "$bashrc_path"
    if ! complete -p terraform; then
        echo "ERROR: Bash could not register Terraform completion." >&2
        return 1
    fi
    echo "Terraform completion is configured."
    echo "Open a new Git Bash session to verify that completion persists."
}

main() {
    local bashrc_path="$HOME/.bashrc"

    configure_tmux
    configure_kubectl_shortcuts
    configure_kubectl_completion "$bashrc_path" || return 1
    configure_terraform_completion "$bashrc_path"
}

main
