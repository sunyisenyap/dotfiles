## ===== FLUTTER =====
alias frun='flutter run'
alias fbuild='flutter build apk --release'
alias fweb='flutter build web && flutter run -d web-server'
alias fclean='flutter clean && flutter pub get'
alias ftest='flutter test'
alias fanalyze='flutter analyze'

## ===== DOCKER =====
alias dps='docker ps'
alias dpa='docker ps -a'
alias dimg='docker images'
alias dup='docker compose up -d'
alias ddown='docker compose down'
alias dlogs='docker compose logs -f'
alias dclean='docker system prune -f'

## ===== TERRAFORM =====
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfv='terraform validate'

## ===== GIT =====
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph'
alias gco='git checkout'

## ===== NAVIGASI CEPAT (Personal!) =====
alias weather='cd ~/weather_app'
alias infra='cd ~/infra-docker-terraform'
alias monitoring='cd ~/monitoring-stack'
alias scripts='cd ~/devops-scripts'
alias dots='cd ~/dotfiles'
alias notes='cd ~/devops-learning-notes'

## ===== UTILITAS =====
alias myip='curl -s ifconfig.me'
alias ports='ss -tulnp'
alias update='sudo apt update && sudo apt upgrade -y'