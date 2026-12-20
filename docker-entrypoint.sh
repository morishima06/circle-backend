#!/bin/sh
set -e

if [ "$RUN_DB_MIGRATIONS" = "true" ]; then
  bundle exec rails db:migrate
fi

if [ "$RUN_DB_SEEDS" = "true" ]; then
  bundle exec rails db:seed

  export RUN_DB_SEEDS=false
fi

exec "$@"