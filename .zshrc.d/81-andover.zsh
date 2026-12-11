alias ealiaspa="$EDITOR ~/.zshrc.d/81-andover.zsh ; source ~/.zshrc.d/81-andover.zsh ; echo '~/.zshrc.d/81-andover.zsh'"
alias oldec="cd ~/code/academycompass"
alias ec="cd ~/code/educompass"
alias amp="cd ~/code/amplify"

# Common commands:
alias rs="bundle exec rspec"
alias vici="vim .github/workflows/ci.yml"
alias whoson="pushd /Users/jrice/code/ && ./show_active_ips.rb && popd"

# Set up a local server on port 5000 (OSX can't do concurrency):
alias rserv="WEB_CONCURRENCY=0 bin/rails server -p 5000"

# Get database URLs, for connecting to pg directly:
alias ampdburl="heroku config:get DATABASE_URL -a andovermath"
alias ecdburl="heroku config:get DATABASE_URL -a academycompass"

# Edit credentials, which needs vars:
alias edcred="APP_HOST=x.test SUPPORT_EMAIL=s@x.test ADMIN_EMAIL=a@x.test EDITOR=nvim bin/rails credentials:edit --environment staging"

# Consoles!
alias rcec="ec && echo 'PRODUCTION!' && heroku run rails console -a academycompass"
alias rcecs="ec && heroku run rails console -a educompass-staging"
alias rcamp="ec && echo 'PRODUCTION!' && heroku run rails console -a andovermath"
alias rcamps="ec && heroku run rails console -a amplify-staging"
alias shec="ec && echo 'PRODUCTION!' && heroku run bash -a academycompass"
alias shecs="ec && heroku run bash -a educompass-staging"
alias shamp="ec && echo 'PRODUCTION!' && heroku run bash -a andovermath"
alias shamps="ec && heroku run bash -a amplify-staging"

alias dbecs="heroku pg:psql STAGING_DB -a educompass-staging"
alias dbamps="heroku pg:psql STAGING_DB -a amplify-staging"

# Logs!
alias logec="heroku logs --tail -a academycompass --dyno router"
alias logecs="heroku logs --tail -a educompass-staging --dyno router"
alias logamp="heroku logs --tail -a andovermath --dyno router"
alias logamps="heroku logs --tail -a amplify-staging --dyno router"

# Deploy-related:
alias depecs="cd ~/code/educompass && git push origin main && git push staging main"
alias maintec="heroku maintenance:on --app academycompass"
alias maintoffec="heroku maintenance:off --app academycompass"
alias releasesec="heroku releases --app academycompass"
alias rollbackec="heroku rollback --app academycompass" # You should probably specify a version

gpsb() {
  if [[ -z "$1" ]]; then
    echo "usage: gpsb <branch> [extra git push args, e.g. --force]" >&2
    return 1
  fi
  git fetch origin && git push staging "origin/${1}:refs/heads/main" "${@:2}"
}

# Up/Down:
alias upecs="heroku ps:scale web=1 --app educompass-staging"
alias downecs="heroku ps:scale web=0 --app educompass-staging"
alias upamps="heroku ps:scale web=1 --app amplify-staging"
alias downamps="heroku ps:scale web=0 --app amplify-staging"
