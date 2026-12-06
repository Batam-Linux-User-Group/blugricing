# Contributing

Thanks for wanting to contribute to **BLUG**. Contributions are welcome, whether it is a bug fix, a small improvement, or a new idea.

## Getting started

1. Fork the repository and clone your fork.
2. Create a new branch for your changes:

```bash
git checkout -b your-branch-name
```

3. Make your changes.
4. Test your changes on your setup.
5. Open a pull request with a clear explanation.

## Repository layout

This repository contains several parts:

- `quickshell/slowy/`: the main Quickshell configuration
- `quickshell/slowy/term/`: terminal and application configurations such as Starship, cava, btop, fastfetch, kitty, and ghostty
- `hypr/`: Hyprland configuration, including keybindings, variables, and user overrides in `hypr/user.lua`
- `sddm/slowy/`: SDDM theme files
- `install.sh`: Arch Linux installer for dependencies and configuration linking
- `README.md`: main documentation for requirements, installation, and keybindings

## Working on changes

- Keep changes focused and easy to review.
- If you modify the Quickshell configuration, test it with Quickshell on your system.
- If you change Hyprland keybindings or behavior, update the keybinding documentation in `README.md`.
- If you add or modify dependencies, update `README.md` and `install.sh`.
- If you modify terminal or application configurations in `quickshell/slowy/term/`, make sure the installation and linking process still works.

## Pull requests

- Write a clear pull request title and description.
- Explain what you changed and how you tested it.
- Include screenshots or a short video for visible UI changes whenever possible.
- Update documentation when your changes affect setup, requirements, or keybindings.

## Reporting issues

If you find a bug or have an idea, open an issue in the repository. Please include:

- What you expected to happen
- What actually happened
- Your Linux distribution and setup
- Steps to reproduce the issue, if possible
- Logs, screenshots, or configuration details when relevant

Thanks for helping improve BLUG!