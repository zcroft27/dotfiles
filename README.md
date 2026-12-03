```bash
git clone git@github.com:zcroft27/dotfiles.git ~/dotfiles
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
curl -LsSf https://astral.sh/uv/install.sh | sh
brew install stow
cd ~/dotfiles
mv ~/.zshrc ~/.zshrc.backup
stow zshrc
stow nvim
stow tmux
stow claude
./claude/setup-serena.sh
cd brew
brew bundle install
```
