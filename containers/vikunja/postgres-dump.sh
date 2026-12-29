#!/bin/sh
# A new major version of Postgres starts empty and loads this dump.
pg_dump -U vikunja -d vikunja --no-owner -f /srv/postgres/vikunja.pgsql.tmp && mv /srv/postgres/vikunja.pgsql.tmp /srv/postgres/vikunja.pgsql
