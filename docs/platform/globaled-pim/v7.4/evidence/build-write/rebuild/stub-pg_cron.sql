create schema cron;
create table cron.job(jobid bigserial primary key, schedule text not null, command text not null, nodename text default 'localhost', nodeport int default 5432, database text default current_database(), username text default current_user, active bool default true, jobname text);
create unique index on cron.job(jobname, username);
create table cron.job_run_details(jobid bigint, runid bigserial primary key, job_pid int, database text, username text, command text, status text, return_message text, start_time timestamptz, end_time timestamptz);
create function cron.schedule(job_name text, schedule text, command text) returns bigint language sql as 'insert into cron.job(jobname,schedule,command) values($1,$2,$3) on conflict(jobname,username) do update set schedule=excluded.schedule, command=excluded.command returning jobid';
create function cron.unschedule(job_name text) returns boolean language sql as 'delete from cron.job where jobname=$1 returning true';
create function cron.unschedule(job_id bigint) returns boolean language sql as 'delete from cron.job where jobid=$1 returning true';
create function cron.alter_job(job_id bigint, schedule text default null, command text default null, database text default null, username text default null, active boolean default null) returns void language sql as 'update cron.job set schedule=coalesce($2,schedule), command=coalesce($3,command), active=coalesce($6,active) where jobid=$1';
