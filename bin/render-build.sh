#!/usr/bin/env bash

set -o errexit

bundle install
bin/rails assets:precompile
bin/rails assets:clean

# Free tier doesn't support pre-deploy commands, so migrate here
bin/rails db:migrate
bin/rails db:seed
