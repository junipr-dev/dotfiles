# Dotfiles

Personal configuration files managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Structure

```
dotfiles/
├── bash/          # Bash configuration (.bashrc, .bash_aliases)
├── git/           # Git configuration (.gitconfig)
├── ssh/           # SSH configuration (config file only, NO KEYS)
├── claude/        # Claude Code settings and commands
├── codex/         # Codex AI settings
└── gemini/        # Gemini AI settings
```

## Installation

1. Install GNU Stow:
   ```bash
   sudo apt-get install stow
   ```

2. Clone this repo:
   ```bash
   git clone git@github.com:junipr-dev/dotfiles.git ~/dotfiles
   ```

3. Symlink configurations using stow:
   ```bash
   cd ~/dotfiles
   stow bash    # Creates ~/.bashrc and ~/.bash_aliases
   stow git     # Creates ~/.gitconfig
   stow ssh     # Creates ~/.ssh/config
   stow claude  # Creates ~/.claude/
   stow codex   # Creates ~/.codex/
   stow gemini  # Creates ~/.gemini/
   ```

## Adding New Dotfiles

1. Create a directory for the application
2. Move the dotfile(s) into that directory (preserving structure)
3. Run `stow <directory>` to create symlinks
4. Commit and push changes

Example:
```bash
mkdir ~/dotfiles/vim
mv ~/.vimrc ~/dotfiles/vim/
cd ~/dotfiles
stow vim
git add vim/
git commit -m "Add vim configuration"
```

## Syncing Between Machines

1. On machine 1: Make changes, commit, and push
2. On machine 2: Pull changes and restow
   ```bash
   cd ~/dotfiles
   git pull
   stow bash  # Re-creates symlinks with new content
   ```

## Security Notes

- **NEVER commit SSH private keys** (id_* files)
- **NEVER commit API keys or tokens**
- SSH config file is safe to commit (just connection settings)
- AI tool configs are safe (settings only, no API keys in files)

## Platform-Specific Notes

- Tested on: WSL2 Ubuntu (Windows 11 & Windows 10)
- Should work on: Any Linux distro, macOS with GNU Stow installed
