# DevOps CLI Setup

Configure a Bash session for Kubernetes and Terraform work. The setup adds kubectl shortcuts, enables tab completion for kubectl and Terraform, and applies function-key bindings to the running tmux server.

## Requirements

- Git Bash with `kubectl` and `terraform` on `PATH`.
- A writable `~/.bashrc`. The script creates it if needed.
- A running tmux server for the key bindings. Start tmux first if you want to apply them.

## Quick start

Run these commands in the Bash session you want to configure.

```bash
git clone https://github.com/aospinav/cli-setup-devops.git
cd cli-setup-devops
source ./cli-setup-devops.sh
```

Type `kubectl get` or `k get`, then press **Space** and **Tab** to try completion. Check Terraform's registration with the following command.

```bash
complete -p terraform
```

## Shortcuts

| Alias | Expands to |
| --- | --- |
| `k` | `kubectl` |
| `kgall` | `kubectl get all` |
| `kg` | `kubectl get` |
| `kd` | `kubectl describe` |
| `kdel` | `kubectl delete` |
| `kl` | `kubectl logs` |
| `ka` | `kubectl apply -f` |

To preview a manifest as YAML, run a client-side dry run.

```bash
ka manifest.yaml $do
```

| tmux key | Action |
| --- | --- |
| **F1** | Use as prefix in place of **Ctrl+B** |
| **F2** | Switch to the next window |
| **F4** | Enter copy mode with vi key bindings |
| **F5** | Paste the tmux buffer |

## What persists

The setup adds completion for `kubectl`, `k`, and `terraform` to `~/.bashrc`, along with the `k` alias. Repeated runs skip entries that are already present. Terraform's built-in installer may also update a Bash startup file.

The other shortcuts and `$do` are available in the shell that sources the script. The tmux bindings apply to the running server. Source the script again to apply them to a new server.

## License

[Apache License 2.0](LICENSE).
