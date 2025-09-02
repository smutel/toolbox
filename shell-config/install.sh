#!/bin/bash

echo "> Restore ~/.config folder ..."
cp -rf .config/* ~/.config

if [ -z "$ZSH" ]; then
  echo "> Installing oh-my-zsh ..."
  export OVERWRITE_CONFIRMATION="no"
  export RUNZSH="no"
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "> oh-my-zsh already installed"
fi

mkdir -p ~/.config/mise
if [ ! -f ~/.config/mise/config.toml ]; then
  echo "> Installing tools with mise ..."
  cp ./config.toml ~/.config/mise
  mise install
  mise upgrade -b
else
  echo "> mise tools already installed"
fi

for plugin in zsh-history-substring-search zsh-autosuggestions zsh-syntax-highlighting; do
  if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/$plugin" ]; then
    echo "> Installing $plugin plugin ..."
    git clone "https://github.com/zsh-users/$plugin" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/$plugin" -q
  else
    echo "> $plugin plugin already installed"
  fi
done

echo "> Restoring zshrc configs ..."
cp ./.zshrc* ~

echo "> Restoring atuin config ..."
cp config-atuin.toml ~/snap/atuin/current/.atuin/config.toml

if [ ! -f ~/.oh-my-zsh/cache/completions/_mise ]; then
  echo "> Install mise completion ..."
  mise completion zsh >~/.oh-my-zsh/cache/completions/_mise
else
  echo "> Mise completion already installed"
fi

if [ -z "$MISTRAL_API_KEY" ]; then
  echo "> Removing nvim code completion assisted by IA"
  rm ~/.config/nvim/lua/plugins/codecompanion.lua
  rm ~/.config/nvim/lua/plugins/minuet-ai.lua
fi

exit 0
