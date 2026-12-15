select json_build_object('id', c->>'id', 'block', case when (b->>'complete')::boolean then concat_ws('/', (b->>'listening')::float8, (b->>'reading')::float8, (b->>'writing')::float8, (b->>'speaking')::float8) else 'hold' end)
 from (select o, c, case c->>'test' when 'IELTS' then security.ielts_named_block_v2(c->>'text', security.ielts_block_rules_v1()) else security.english_test_named_block_v1(c->>'text', c->>'test') end b
   from jsonb_array_elements(:'cases'::jsonb) with ordinality x(c, o)) y order by o;
