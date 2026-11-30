#!/bin/bash

# The login shell must be POSIX. sshd runs it for every `ssh host <command>`,
# and VS Code Remote-SSH bootstraps its server with an sh script that fish
# rejects outright ("Unsupported use of '='"), so the connection never gets far
# enough to install ~/.vscode-server.
# See microsoft/vscode-remote-release#10967 (still open).
#
# Interactive shells hand off to fish from ~/.bashrc; see modify_dot_bashrc.

# ponytail: $SHELL is the login shell as of session start, close enough since
# chezmoi only reruns this script when its contents change.
[ "$SHELL" = /bin/bash ] || chsh -s /bin/bash
