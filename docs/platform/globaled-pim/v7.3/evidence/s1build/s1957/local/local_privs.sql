-- local only: production runs migrations as postgres, which owns what it creates; locally pgf creates, so postgres (the owner of the tick and writers) is granted the same reach
alter default privileges for role pgf in schema pipeline grant all on tables to postgres;
alter default privileges for role pgf in schema security grant execute on functions to postgres;
