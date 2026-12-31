-- For the Platform Admin to paste, once S2-Acceptance has read it. COORD-S1 release 667 section 4. Author: S2-Build, 1 Jan 2027.
-- What: one old refusal, of one course (Victoria University 0101340, Graduate Diploma in Early Childhood Education), and nothing else.
-- Why:  it was recorded on 7 Dec 2026 under a rule name in free words, under your decision E16 (2 Nov 2026 07:21), because the page prints two register codes.
--       The page's newer copy (29 Dec 2026) is matched to this course by its own register code, but the check that may close an old refusal knows only the
--       standard name of the rule. This gives the refusal that standard name; the existing check then decides by itself. If it does not agree, all is undone.
-- Kept: the refusal stays on record, not deleted. Its old name is kept in signals.rule_as_recorded.
-- Not done here: the link, English and entry text are not written. They go through the usual link step afterwards.
-- Tried on 1 Jan 2027 on the live data and rolled back: 1 row, the check answers true (own register code, copy 938d1266).
do $paste$
declare
  c_course constant uuid := '8a5c2a19-0166-4135-ab63-940fdcb15266';
  c_copy   constant uuid := '781cbab7-eb4a-412a-b4f5-34c2e4bfeb74';
  c_was    constant text := 'GOLD2 shared page (two CRICOS codes printed)';
  n integer; v_url text;
begin
  update pipeline.page_rejections r set signals = r.signals || jsonb_build_object('rule', 'shared_page', 'rule_as_recorded', c_was)
   where r.course_id = c_course and r.evidence_id = c_copy and r.source = 'binding_check' and r.signals->>'rule' = c_was and not (r.signals ? 'disproved')
  returning r.url into v_url;
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'expected exactly one refusal, found %; nothing is changed', n; end if;
  if not security.page_refusal_disprove_v1(c_course, v_url) then raise exception 'the check does not close this refusal; nothing is changed'; end if;
end $paste$;

-- Read back: one row, rule shared_page, closed = true
select r.course_id, r.url, r.signals->>'rule' rule, r.signals->>'rule_as_recorded' was, r.signals ? 'disproved' closed
  from pipeline.page_rejections r where r.course_id = '8a5c2a19-0166-4135-ab63-940fdcb15266' and r.evidence_id = '781cbab7-eb4a-412a-b4f5-34c2e4bfeb74';

-- The way back (paste only if it must be undone):
-- update pipeline.page_rejections r set signals = (r.signals - 'disproved' - 'rule_as_recorded') || jsonb_build_object('rule', r.signals->>'rule_as_recorded')
--  where r.course_id = '8a5c2a19-0166-4135-ab63-940fdcb15266' and r.evidence_id = '781cbab7-eb4a-412a-b4f5-34c2e4bfeb74' and r.signals ? 'rule_as_recorded';
