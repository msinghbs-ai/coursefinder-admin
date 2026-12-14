-- local only: production applies migrations as postgres, so new functions are owned by postgres (the tick's owner)
alter function security.admit_fee_change_review_v1(bigint[]) owner to postgres;
alter function security.admit_ready_tick_v1() owner to postgres;
