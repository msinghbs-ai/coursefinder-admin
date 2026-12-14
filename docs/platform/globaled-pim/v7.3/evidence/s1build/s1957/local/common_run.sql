-- run the canonical cycle: tick (offers, writer asks for page proofs), the database prover, tick (writer decides), tick (validation)
select 'tick1', left(security.admit_ready_tick_v1()::text, 200);
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
select 'tick2', jsonb_path_query_array(security.admit_ready_tick_v1(), '$.ready.work[*] ? (@.claimed > 0)')::text;
select 'tick3_validated', security.admit_ready_tick_v1()#>>'{ready,validated}';
