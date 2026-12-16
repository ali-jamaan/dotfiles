# Dotfiles

Personal configuration repository for **Vim**, **Zsh**, and **Bash**.
Organized into one folder per application so you can set up a new machine with a single clone.

## Repository Structure

```text
dotfiles/
├── .gitignore
├── install.sh              # Zero-dependency symlink installer (vim, zsh, bash)
├── rollback.sh             # Restores .bak.<timestamp> backups and removes symlinks
├── README.md
├── common/
│   └── exports_aliases.sh  # Shared environment exports, PATH, and aliases (Bash + Zsh)
├── zsh/
│   ├── .zshrc              # Oh My Zsh, conda, bun completions, shared exports & ~/.zsh_local
│   └── .zsh_profile        # Sources ~/.zshrc
├── bash/
│   ├── .bashrc             # robbyrussell-style prompt, conda, shared exports & ~/.bash_local
│   └── .bash_profile       # Sources ~/.bashrc
└── vim/                    # Vim configuration (GNU Stow compatible)
    ├── .vimrc              # Entry point (sets <Space> leader & loads config/*.vim)
    └── .vim/
        ├── autoload/
        │   └── plug.vim    # vim-plug plugin manager
        └── config/
            ├── 01-options.vim   # Editor options, UI, indentation, persistent undo/swap
            ├── 02-plugins.vim   # Plugins (gruvbox, commentary, nerdtree, fzf)
            ├── 03-keyhelp.vim   # Interactive keybind help popup & FZF search
            └── 04-keybinds.vim  # Keybindings
```

---

## Installation

### Prerequisites

* **Git**
* **Vim** (with `+termguicolors` / `popupwin` support recommended)
* Optional: **GNU Stow** (if you prefer `stow` over `install.sh`), **fzf** (if not installed via system package, `vim-plug` installs it automatically)

### Option 1: Using `install.sh` (Recommended, zero dependencies)

```bash
git clone https://github.com/ali-jamaan/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh          # Install all (vim, zsh, bash)
# Or install specific apps:
./install.sh zsh bash
```

Existing files at `~/.vimrc`, `~/.vim/autoload`, `~/.vim/config`, `~/.zshrc`, `~/.zsh_profile`, `~/.bashrc`, or `~/.bash_profile` are automatically backed up with a `.bak.<timestamp>` suffix before symlinking.

To undo and restore the most recent backups:

```bash
./rollback.sh         # Roll back all apps
# Or roll back specific apps:
./rollback.sh zsh bash
```

### Option 2: Using GNU Stow

```bash
git clone https://github.com/ali-jamaan/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow vim
```

### Install Vim Plugins

After linking the configuration, install the plugins using `vim-plug`:

```bash
vim +PlugInstall +qall
```

Or open `vim` and run `:PlugInstall`.

---

## Using the Vim Configuration

* **Leader key:** `<Space>`
* **Built-in Help:**
  * `<Space>?` — Show the full keybind cheat-sheet popup
  * `<Space>fk` — Search keybindings interactively with FZF
* **Included Plugins:**
  * [`morhetz/gruvbox`](https://github.com/morhetz/gruvbox) — Colorscheme (dark background, 24-bit color)
  * [`tpope/vim-commentary`](https://github.com/tpope/vim-commentary) — Comment/uncomment lines (`gcc`, `gc`)
  * [`preservim/nerdtree`](https://github.com/preservim/nerdtree) — File explorer sidebar
  * [`junegunn/fzf.vim`](https://github.com/junegunn/fzf.vim) — Fuzzy finder for files, buffers, and keybindings
* **Persistence:** Undo history and swap files are stored cleanly in `~/.vim/undo` and `~/.vim/swap` (created automatically on first launch).

---

## Local Machine Overrides

To add machine-specific exports, aliases, or settings without modifying tracked files:

* **Zsh:** create `~/.zsh_local` (or `~/.zshrc.local`) — automatically sourced by `zsh/.zshrc`.
* **Bash:** create `~/.bash_local` (or `~/.bashrc.local`) — automatically sourced by `bash/.bashrc`.

---

## Adding More Tools Later

To add another app (for example `nvim` or `noctalia`), mirror its path relative to `~`:

```text
dotfiles/
├── nvim/
│   └── .config/nvim/...
└── noctalia/
    └── .config/noctalia/...
```

Then add a corresponding `install_<app>()` function to `install.sh` (or run `stow <app>`).
