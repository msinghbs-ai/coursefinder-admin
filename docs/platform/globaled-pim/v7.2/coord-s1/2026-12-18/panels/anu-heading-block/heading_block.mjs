// COORD-S1 independent reference for the heading-block term deadline form (ANU 00120C).
// Not production code. Reads one block: a line that is exactly the heading, then term lines until
// the first line that is not a term line. Every other heading (Notification of outcome,
// Acceptance deadline) ends or never starts a block.
const MONTHS = {january:1,february:2,march:3,april:4,may:5,june:6,july:7,august:8,september:9,october:10,november:11,december:12};
export function readHeadingBlock(text, cfg) {
  const lines = String(text).split(/\r?\n/).map(l => l.trim());
  const head = new RegExp(cfg.heading, 'i');
  const term = new RegExp(cfg.term_line, 'i');
  const out = []; const holds = [];
  for (let i = 0; i < lines.length; i++) {
    if (!head.test(lines[i])) continue;
    let j = i + 1;
    if (j >= lines.length || !term.test(lines[j])) { holds.push({line: i, reason: 'HEADING_WITHOUT_DATED_LINE'}); continue; }
    for (; j < lines.length; j++) {
      const m = lines[j].match(term); if (!m) break;
      const [ , kind, n, termYear, day, mon, year] = m;
      const mm = MONTHS[mon.toLowerCase()];
      if (!mm) { holds.push({line: j, reason: 'MONTH_UNKNOWN'}); continue; }
      const d = Number(day); const iso = `${year}-${String(mm).padStart(2,'0')}-${String(d).padStart(2,'0')}`;
      const real = new Date(iso + 'T00:00:00Z'); if (real.getUTCDate() !== d) { holds.push({line: j, reason: 'DATE_INVALID'}); continue; }
      if (Number(year) > Number(termYear)) { holds.push({line: j, reason: 'DEADLINE_AFTER_TERM_YEAR'}); continue; }
      out.push({term: `${kind[0].toUpperCase()}${kind.slice(1).toLowerCase()} ${n}`, term_year: Number(termYear), deadline: iso, quote: lines[j]});
    }
  }
  return {rows: out, holds};
}
export function bindToIntakes(rows, intakes, calendar) {
  // calendar: {"Semester 1 2027": "2027-02-22", ...} from the provider's own calendar only.
  const bound = [], held = [];
  for (const r of rows) {
    const start = calendar[`${r.term} ${r.term_year}`];
    if (!start) { held.push({...r, reason: 'TERM_NOT_IN_CALENDAR'}); continue; }
    const hit = (intakes || []).filter(i => i.start === start);
    if (hit.length !== 1) { held.push({...r, reason: hit.length ? 'MULTIPLE_INTAKES_SAME_START' : 'NO_ACTIVE_INTAKE_FOR_TERM'}); continue; }
    if (hit[0].dl) { held.push({...r, intake_id: hit[0].id, reason: 'FIELD_ALREADY_FILLED'}); continue; }
    if (!(r.deadline < start)) { held.push({...r, reason: 'DEADLINE_NOT_BEFORE_START'}); continue; }
    bound.push({...r, intake_id: hit[0].id, intake_label: hit[0].lbl, start});
  }
  return {bound, held};
}
