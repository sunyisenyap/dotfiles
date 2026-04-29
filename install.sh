#!/bin/bash
# Setup environment DevOps + Flutter dari nol
# Cara pakai: bash install.sh

set -e

echo "🚀 Setting up DevOps environment..."

## Install tools dasar
echo "→ Installing tools..."
sudo apt update
sudo apt install -y git curl wget unzip

## Install Flutter
echo "→ Installing Flutter..."
if ! command -v flutter &> /dev/null; then
  cd ~
  git clone https://github.com/flutter/flutter.git -b stable
  echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
  echo "✅ Flutter installed"
else
  echo "✅ Flutter already installed"
fi

## Install Terraform
echo "→ Installing Terraform..."
if ! command -v terraform &> /dev/null; then
  wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
  echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
  sudo apt update && sudo apt install -y terraform
  echo "✅ Terraform installed"
else
  echo "✅ Terraform already installed"
fi

## Copy dotfiles
echo "→ Copying dotfiles..."
cp ~/dotfiles/.bashrc ~/.bashrc
cp ~/dotfiles/.gitconfig ~/.gitconfig

## Reload bashrc
source ~/.bashrc

echo ""
echo "✅ Setup selesai!"
echo "→ Flutter : $(flutter --version 2>/dev/null | head -1 || echo 'Not installed')"
echo "→ Terraform: $(terraform version 2>/dev/null | head -1 || echo 'Not installed')"
echo "→ Docker  : $(docker version --format '{{.Client.Version}}' 2>/dev/null || echo 'Not installed')"