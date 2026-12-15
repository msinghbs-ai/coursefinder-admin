-- Suggested text for S1-Build (Engine-EnglishBandPhrases): the SQL twin of candidate-ts.patch. Scratch database only; not a migration. Every anchor must be found exactly once.
-- The rule key english.every_band_patterns holds no value here; a value is configuration, set after the merge.
create function pg_temp.edit(p_sig text, p_old text, p_new text) returns void language plpgsql as $f$
declare d text := pg_get_functiondef(p_sig::regprocedure); n int;
begin
  n := (length(d) - length(replace(d, p_old, ''))) / length(p_old);
  if n <> 1 then raise exception '% : anchor found % times: %', p_sig, n, left(p_old, 90); end if;
  execute replace(d, p_old, p_new);
end $f$;
-- rules: the every-band forms, read once with the other block rules (security.d74_proof_snapshot_v1 needs the same line)
select pg_temp.edit('security.ielts_block_rules_v1()', $a$    'conn', $a$, $b$    'every', case when jsonb_typeof(security.reader_rule_v1(null, 'english', 'every_band_patterns', null)) = 'array' then security.reader_rule_v1(null, 'english', 'every_band_patterns', null) else '[]'::jsonb end,
    'conn', $b$);
-- IELTS
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$  skip_rx text; end_rx text;  --$a$, $b$  every text[]; tail text; named text[]; unread text[];  -- Engine-EnglishBandPhrases
  not_subset constant text := '(?!\s+(?:in|for)\s+(?:the\s+)?(?:listening|reading|writing|speaking))';  -- a value followed by "in <band>" belongs to the bands named there
  skip_rx text; end_rx text;  --$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$  conn := p_rules->>'conn';$a$, $b$  conn := p_rules->>'conn';
  select array_agg(x order by o) into every from jsonb_array_elements_text(case when jsonb_typeof(p_rules->'every') = 'array' then p_rules->'every' else '[]'::jsonb end) with ordinality t(x, o);$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$    win := btrim(win);$a$, $b$    tail := substr(split_part(substr(rest, at, 400), chr(10), 1), length(win) + 1);
    m := case when end_rx is null then null else regexp_match(tail, end_rx) end;
    if m is not null then tail := left(tail, strpos(tail, m[1]) - 1); end if;
    win := btrim(win);$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$(?:\s+(?:score|at|of|minimum|at\s+least))*\s*:?)\s*' || b, 'i');$a$, $b$(?:\s+(?:score|at|of|minimum|at\s+least))*\s*:?)\s*' || b || not_subset, 'i');$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$    if m is not null then uniform := m[1]::numeric; end if;$a$, $b$    if m is null and every is not null then
      foreach k in array every loop m := regexp_match(win, replace(k, '{n}', b || not_subset), 'i'); exit when m is not null; end loop;
    end if;
    if m is not null then uniform := m[1]::numeric; end if;$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$    for m in select regexp_matches(win, '\m' || comp || '\s*(?:band|score|section)?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || b, 'gi') loop$a$, $b$    for m in select regexp_matches(win, b || '\s+(?:in|for)\s+(?:the\s+)?' || comp, 'gi') loop
      if not vals ? lower(m[2]) then vals := vals || jsonb_build_object(lower(m[2]), m[1]::numeric); end if;
    end loop;
    for m in select regexp_matches(win, '(?<![0-9]\s)\m(' || cnc || '(?:' || conn || cnc || ')+)\s*(?:bands?|scores?|sections?)?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || b || not_subset, 'gi') where conn is not null loop
      for c in select lower(x[1]) from regexp_matches(m[1], comp, 'gi') x loop
        if not vals ? c then vals := vals || jsonb_build_object(c, m[array_length(m, 1)]::numeric); end if;
      end loop;
    end loop;
    for m in select regexp_matches(win, '\m' || comp || '\s*(?:band|score|section)?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || b || not_subset, 'gi') loop$b$);
select pg_temp.edit('security.ielts_named_block_v2(text,jsonb)', $a$    if uniform is not null then$a$, $b$    -- an every-band value fills a band only when the block gives no other band its own words
    select array_agg(distinct lower(x[1])) into named from regexp_matches(win, '\m' || comp || '\M', 'gi') x;
    select array_agg(x) into unread from unnest(named) x where not vals ? x;
    if unread is not null and not (array_length(named, 1) = 4 and vals = '{}'::jsonb) then uniform := null; end if;
    if tail ~* ('\m' || comp || '[^0-9]{0,30}' || b || '|' || b || '\s+(?:in|for)\s+(?:the\s+)?' || comp) then uniform := null; end if;
    if uniform is not null then$b$);
-- PTE, TOEFL iBT, OET
select pg_temp.edit('security.english_test_named_block_v1(text,text)', $a$  pre text; lm text[]; lead_txt text;$a$, $b$  pre text; lm text[]; lead_txt text;
  every text[]; named text[]; unread text[];  -- Engine-EnglishBandPhrases
  not_subset constant text := '(?!\s+(?:in|for)\s+(?:the\s+)?(?:listening|reading|writing|speaking))';$b$);
select pg_temp.edit('security.english_test_named_block_v1(text,text)', $a$  if lab is null then return null; end if;$a$, $b$  if lab is null then return null; end if;
  select array_agg(x order by o) into every from jsonb_array_elements_text(security.ielts_block_rules_v1()->'every') with ordinality t(x, o);$b$);
select pg_temp.edit('security.english_test_named_block_v1(text,text)', $a$    for m in select regexp_matches(win, '\m' || comp || '(?:\s+(?:band|score|section|component))?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || n, 'gi') loop$a$, $b$    for m in select regexp_matches(win, '(?<![0-9]\s)\m(' || cnc || '(?:' || conn || cnc || ')+)\s*(?:bands?|scores?|sections?)?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || n || not_subset, 'gi') where conn is not null loop
      for c in select lower(x[1]) from regexp_matches(m[1], comp, 'gi') x loop
        if not vals ? c then vals := vals || jsonb_build_object(c, m[array_length(m, 1)]::numeric); end if;
      end loop;
    end loop;
    for m in select regexp_matches(win, '\m' || comp || '(?:\s+(?:band|score|section|component))?\s*(?:[:=-]|of|at\s+least|minimum)?\s*' || n || not_subset, 'gi') loop$b$);
select pg_temp.edit('security.english_test_named_block_v1(text,text)', $a$(?:\s+(?:score|of|at|minimum|at\s+least))*\s*:?)\s*' || n, 'i');$a$, $b$(?:\s+(?:score|of|at|minimum|at\s+least))*\s*:?)\s*' || n || not_subset, 'i');$b$);
select pg_temp.edit('security.english_test_named_block_v1(text,text)', $a$    if m is not null then uniform := m[1]::numeric; end if;$a$, $b$    if m is null and every is not null then
      foreach k in array every loop m := regexp_match(win, replace(k, '{n}', n || not_subset), 'i'); exit when m is not null; end loop;
    end if;
    if m is not null then uniform := m[1]::numeric; end if;
    select array_agg(distinct lower(x[1])) into named from regexp_matches(win, '\m' || comp || '\M', 'gi') x;
    select array_agg(x) into unread from unnest(named) x where not vals ? x;
    if unread is not null and not (array_length(named, 1) = 4 and vals = '{}'::jsonb) then uniform := null; end if;$b$);
