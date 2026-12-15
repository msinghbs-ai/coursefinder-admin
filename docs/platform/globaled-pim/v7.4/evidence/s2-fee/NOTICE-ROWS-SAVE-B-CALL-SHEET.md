# Save B (S2-Fee notice rows): literal call sheet for option (b)

PC-V74-PARALLEL-01 · S2-Fee · 16 Dec 2026. Records only. **S2-Fee runs nothing.** This is for the Platform Admin's own session (COORD-S1 #2937 option b), or for S1-Build under option (a).

## Sources

| Item | Source |
|---|---|
| Function | `security.reader_rule_set_v1(p_scope, p_provider, p_field, p_key, p_value, p_reason)`, Pilot `20261213241000_cf247_s1801_reader_rules.sql` (main `8c01f29`). It accepts a signed-in Platform Admin, or a direct database session with no API claims |
| Precedence | `security.reader_rule_v1`: provider row, then the mapping `rules` block, then the global row |
| Read-before | S1-Build #2929: for all six providers, effective value `[]`, no provider row, no mapping rule. So the value to set is the two patterns alone |
| Provider ids | S1-Build #2929: JCU `fe6af182…` confirmed; USQ Sydney `58238b5c…` resolved by name. The other four come from S2-Fee's worklists |
| Value | JSON array below, md5 of its compact-default serialisation `7b10e16ae7207769139c10b728585d65`. This equals S1-Build's extracted `7b10e16a…` |

## 0. Read-before (repeat at run time; stop if any result is not `[]`)

```sql
select 'RMIT University' as provider, security.reader_rule_v1('8e1adb6c-e069-43db-9584-bd054255e702'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
select 'University of the Sunshine Coast' as provider, security.reader_rule_v1('42ea5eb7-d243-4e4d-a780-22858a090377'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
select 'Griffith University' as provider, security.reader_rule_v1('36086f5e-9fe0-4878-aa40-1897a7d8cb24'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
select 'James Cook University' as provider, security.reader_rule_v1('fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
select 'University of Southern Queensland' as provider, security.reader_rule_v1('551383f9-7732-4588-a843-dd2b97c13f6f'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
select 'USQ Sydney Education Centre' as provider, security.reader_rule_v1('58238b5c-07df-4140-b90f-0280f925f0c7'::uuid, 'fees', 'year_disclaimer_patterns') as effective;
```

## 1. Save, one provider at a time; read back after each; stop on any mismatch

```sql
-- RMIT University
select security.reader_rule_set_v1('provider', '8e1adb6c-e069-43db-9584-bd054255e702'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('8e1adb6c-e069-43db-9584-bd054255e702'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

-- University of the Sunshine Coast
select security.reader_rule_set_v1('provider', '42ea5eb7-d243-4e4d-a780-22858a090377'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('42ea5eb7-d243-4e4d-a780-22858a090377'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

-- Griffith University
select security.reader_rule_set_v1('provider', '36086f5e-9fe0-4878-aa40-1897a7d8cb24'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('36086f5e-9fe0-4878-aa40-1897a7d8cb24'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

-- James Cook University
select security.reader_rule_set_v1('provider', 'fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

-- University of Southern Queensland
select security.reader_rule_set_v1('provider', '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('551383f9-7732-4588-a843-dd2b97c13f6f'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

-- USQ Sydney Education Centre
select security.reader_rule_set_v1('provider', '58238b5c-07df-4140-b90f-0280f925f0c7'::uuid, 'fees', 'year_disclaimer_patterns',
  '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb,
  'S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save B): tuition-scoped fee-year notice; refuses a fee year where the page says that year''s tuition fees are not published; non-tuition notices kept');
select security.reader_rule_v1('58238b5c-07df-4140-b90f-0280f925f0c7'::uuid, 'fees', 'year_disclaimer_patterns') = '["(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y", "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"]'::jsonb as read_back_ok;

```

## 2. Record

Post, per provider:
- the read-before value;
- the `reader_rule_set_v1` result;
- `read_back_ok`;
- the `admin_control_events` row id (area `reader_rules`, with its reverse).

S2-Fee verifies these at its next wake.

## 3. Rollback (only if needed)

```sql
select security.reader_rule_set_v1('provider', '8e1adb6c-e069-43db-9584-bd054255e702'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- RMIT University: a null value retires the provider row
select security.reader_rule_set_v1('provider', '42ea5eb7-d243-4e4d-a780-22858a090377'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- University of the Sunshine Coast: a null value retires the provider row
select security.reader_rule_set_v1('provider', '36086f5e-9fe0-4878-aa40-1897a7d8cb24'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- Griffith University: a null value retires the provider row
select security.reader_rule_set_v1('provider', 'fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- James Cook University: a null value retires the provider row
select security.reader_rule_set_v1('provider', '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- University of Southern Queensland: a null value retires the provider row
select security.reader_rule_set_v1('provider', '58238b5c-07df-4140-b90f-0280f925f0c7'::uuid, 'fees', 'year_disclaimer_patterns', null, 'rollback of S2-Fee save B');  -- USQ Sydney Education Centre: a null value retires the provider row
```

## Not included

Newcastle (S2-Fee default: no; COORD-S1 may add it).
