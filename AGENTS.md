# Repository instructions

- Write all Markdown, shell comments, and user-facing script messages in English.
- Follow the [shell style guide](docs/shell-style.md) when editing a `.sh` file.
- Keep the Git Bash workflow in [cli-setup-devops.sh](cli-setup-devops.sh) usable through `source ./cli-setup-devops.sh`. The kubectl shortcuts and dry-run variable must be available in the calling shell.
- Keep the script's `~/.bashrc` entries repeatable. Verify profile changes using a temporary home directory in Git Bash, and check that sourcing the script twice leaves one copy of each entry.
- Run `bash -n ./cli-setup-devops.sh` after editing the script. Update [README.md](README.md) when setup steps, shortcuts, or persistent configuration change.
