-- PASTE-S1956-FEE-REVIEW-FIRST-CASES (CF-247 s1956/s1957, Platform Admin decision 15 Dec 2026 02:11: "Prepare the 299 historical fee differences
-- for controlled Layer 4 review, starting with 20 qualified cases"). For the Platform Admin only, after Pilot migrations 20261217150000 and
-- 20261217160000 are applied. Run in the SQL editor of fxcwkweaxjtknorudmwp.
-- Of the 299 parked fee keys whose proved amount differs from the fee held for 2027, only 4 compare like for like (an annual fee proved
-- against an annual fee held). The other 294 compare a per-session, per-semester or whole-course figure with an annual one; they are not
-- fee changes and stay parked (basis_not_comparable). So the first controlled batch is these 4 keys, not 20:
--   15636 QUT 096577J  A$41,600 held -> A$41,400 proved (-0.5%)
--   15544 QUT 096565B  A$42,800 held -> A$43,700 proved (+2.1%)
--   5020  SAE 105478M  A$27,960 held -> A$29,640 proved (+6.0%)
--   2637  SAE 080193A  A$27,960 held -> A$29,640 proved (+6.0%)
-- The review function checks each proof again (clean checks, one held fee, level band, annualised comparison) and opens at most one Layer 4
-- provider_current_tuition_validation item per course and amount. The held fee stays until a person approves the item in Layer 4 Review.
-- Rolled-back live measurement (S1-Build, 15 Dec 2026): over every parked fee key it opens 4, finds 3,144 identical, 971 not comparable, 187 left parked.
begin;
do $g$ begin
  if to_regprocedure('security.admit_fee_change_review_v1(bigint[])') is null then raise exception 'Apply Pilot migration 20261217150000 first'; end if;
end $g$;
select security.admit_fee_change_review_v1(array[15636, 15544, 5020, 2637]::bigint[]) as result;
select l.id, c.course_code, l.before_value->>'amount' held, l.proposed_value->>'amount' proposed, l.status
  from pipeline.layer4_review_items l join catalogue.courses c on c.id = l.entity_id
 where l.layer2_state->>'source' = 'admit_fee_change_review_v1' and l.created_at > now() - interval '10 minutes' order by 2;
commit;
