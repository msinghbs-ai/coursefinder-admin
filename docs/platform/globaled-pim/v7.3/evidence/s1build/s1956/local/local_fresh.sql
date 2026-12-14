-- local only: production's own container page proofs are accepted whatever their age (the container does not run locally)
update pipeline.platform_toolset_settings set value = to_jsonb(10000000) where toolset_key = 'pipeline' and key = 'd74.proof_checkpoint_max_age_minutes';
select 'fresh_window', value from pipeline.platform_toolset_settings where key = 'd74.proof_checkpoint_max_age_minutes';
