create schema if not exists net;
create table net.calls(id bigserial primary key, url text, body jsonb, at timestamptz default now());
create function net.http_post(url text, body jsonb default '{}', params jsonb default '{}', headers jsonb default '{}', timeout_milliseconds int default 5000) returns bigint language sql as 'insert into net.calls(url,body) values(url,body) returning id';
create function net.http_get(url text, params jsonb default '{}', headers jsonb default '{}', timeout_milliseconds int default 5000) returns bigint language sql as 'insert into net.calls(url) values(url) returning id';
create table net._http_response(id bigint, status_code int, content_type text, headers jsonb, content text, timed_out bool, error_msg text, created timestamptz default now());
create table net.http_request_queue(id bigserial, method text, url text, headers jsonb, body bytea, timeout_milliseconds int);
