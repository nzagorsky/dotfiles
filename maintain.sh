set -ex

git fetch
git merge origin/master

brew bundle install
brew upgrade
brew cleanup

brew upgrade mise
mise upgrade --bump

./install.sh

nvim --headless "+Lazy! restore" +qa
nvim --headless "+TSUpdate!" +qa
nvim --headless "+MasonUpdate" +qa
