# one scheduled firing: its own transaction under a statement timeout, as cron runs it
psql -h /tmp -p 55432 -U pgf -d postgres -qAt -c "set statement_timeout = '${TIMEOUT:-4s}'" -c "select security.pilot_write_validator_tick_v1('batch')" 2>&1 | sed 's/^/  /' | cut -c1-200
