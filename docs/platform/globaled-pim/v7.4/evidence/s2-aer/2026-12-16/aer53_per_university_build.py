#!/usr/bin/env python3
"""S2-AER AER-53 per-university report, 16 Dec 2026 14:10 AEDT.
Inputs (all in this folder): manifest.csv (COORD 12:47), l1join.csv (S2-L1 #3238),
prov_live_1404.csv (S2-AER live read 14:04). Output: S2-AER-AER53-PER-UNIVERSITY.csv."""
import csv, sys

man = {r['provider_id']: r for r in csv.DictReader(open('manifest.csv'))}
l1 = {r['provider_id']: r for r in csv.DictReader(open('l1join.csv'))}
live = {}
for row in csv.reader(open('prov_live_1404.csv')):
    pid, a, p, ca, inn, np_, lost, ga, gp, ni, items = row
    live[pid] = dict(prov_active=int(a), prov_proposed=int(p), countries_active=int(ca), in_active=inn == 't',
                     np_active=np_ == 't', never_active_keys=lost, gq_active=int(ga), gq_proposed=int(gp),
                     pending_items=int(ni), item_ids=items)

# Per-provider findings from the 14:00-14:20 live reads (row and item IDs are full UUIDs where a person acts on them)
NOTES = {
 '982fb12f-41ed-4358-9d1b-d7422b3089dd': (
  'Curtin 8 keys never admitted (no row ever active; earlier rows superseded by re-reads). Latest rows excluded by Layer 4 item 144a9687-bcac-49cc-8a00-d018f9ce6ec4 (machine approve-except 3 Dec) for minimum_not_in_quote: '
  'GB 714591e1-503e-4ef3-bcf9-857dc30611c4 + 4d517f2d-9faf-4970-9a05-5131a0b92248, HK 0a2c7601-1110-4e9d-a9b5-31770f039ecc, ID 2f850a1e-d20b-4c26-b4d8-31891fccb463, IE 18dff725-4bd7-4e2f-af44-42957da9d082, MU 7b08a90a-4bd2-4992-94e3-773464e62315, ZW 92559068-a109-4299-b503-3b3624f896d3: value IS in the stored quote; rule fails only because the whole grade text runs past the 300-char quote cap (engine defect E-Q300, to S1-Build). '
  'DK 82d535b2-9c4b-45bc-aef4-d1c587ae5c83, VN 861f7358-2fb9-4cd0-80fe-1d3ce24964c8: value beyond the quote cap; need a read with the full quote.',
  'S1-Build (E-Q300) then Layer 4 person'),
 '6f5cb7f7-7c70-4c06-970f-f368c3a786e2': (
  'CDU 14 keys never admitted (no row ever active). 7 with a value, latest rows held by adapter rule joined_qualifications (one row joins per-discipline minima; correctly held): '
  'CN 594bf81d-392c-419a-9c5e-412c76213f07 + 4c7857b9-a6ce-4f08-9097-429d3ace780b, FI 7e997631-aa73-4016-a6da-d11ef7d90970, GB 7f7661d4-549a-4f2c-a712-fcc9676863cc, NL 630efe7a-c985-4cd6-8b85-379c358cf64f (also english_rule), '
  'NP 9831f5d5-fc60-4884-8f69-61f987a88d26 + 8582b7c5-c428-4bcc-802c-d9472c4267d4, RU 4801a287-9899-4a8c-900c-59ff24fe48fe, SG 4dd2b8a0-3687-4ae1-8974-a9bc0c9a9cd0 (items 47ea4889-5929-4f68-8d59-40831b9fd921, 9046b207-295d-4462-8071-b28d72c64137). '
  '7 with no published number (FR GH KE MU NG PL UG). Pending item 4b1c8d84-af88-464c-b107-a2a40986581d has no run (left_no_run).',
  'S1-Build (discipline-group split, Rule 0.4 line already raised); Layer 4 to close 4b1c8d84'),
 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0': (
  'Adelaide: change item c7b87938-025f-4a90-a42f-ab47f380fe67 (9 Dec, never decided; machine check change_of_admitted_table). 14 of 15 rows repeat the active values but replace the qualification name with the cell text '
  '(e.g. active f0ff4e4a-e2a4-476e-9b90-6314f85e2ba1 "Ontario Secondary School Diploma (OSSD)" -> proposed c30df5b6-bd16-47cf-a615-1cb16b8e4547 "Best six Level 12 subjects") and DE scale gpa -> aggregate (0673ad37-f5d8-4fa0-9930-163f189287a7). '
  'Only SG f316d01e-ee9d-4673-8a5d-06d64856d457 (7 points) is new. Recommend Approve except admitting only f316d01e, or Reject. First-run item 92b4493b-e0e7-4adf-ae42-b10296814081 has 0 rows left: Reject.',
  'Layer 4 person (Platform Admin)'),
 '0e1532b8-de30-4761-87fe-460684608633': (
  'Canberra: item a9baa78d-3ecc-40a9-a31a-64c5d4845660 gate_incomplete (D-R3): reader dropped 23 rows (unknown_country 17, low_confidence 5, quote_not_on_page 1); NZ and VN left with no row. 12 keys never active incl NP.',
  'Configuration: country words for the foundation-course rows; else corrected read'),
 '9109fe0c-9f44-4e2d-a136-eb00dec24701': (
  'UWA: change item 0cade68d-57fe-40d9-9c32-78eede733c2b every row held (kept_earlier_reading 129, no_numeric_value 17, quote_not_in_stored_text 13, joined 9, label 8). 1 active country; IN not active.',
  'Layer 4 person; corrected read'),
 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e': (
  'CSU: change items 1bcd8e61-5041-44f2-99f5-d79bad699c34 and 46688e7f-ad13-4ac8-a6bd-c19cf8eb6c16 refused by D-R3 (incomplete; no_numeric_value 42-43, joined 9). IN, NP not active.',
  'Corrected read; Layer 4 person'),
 '188103a5-1aba-4f99-bd3e-0416659086d3': (
  'Macquarie (S2-AER held): first-run items 080ba0b5-f1d8-415d-bdd0-a9ab81f3860b and 079de2d0-2f1d-47ab-959a-55cbc519dea6 every row held, no_numeric_value 45 each (gap G1, heading rows store no number); 2e4bb36f-19f4-445c-8e3b-7e030b37b85e has 0 rows left: Reject.',
  'S1-Build (G1); Layer 4 to close 2e4bb36f'),
 'e47a940d-186f-4a17-bb22-2b794b73248c': (
  'ANU: 19 pending change items; 15 refused as NEWER_ITEM (replaced by a newer pending item), 2 every row held (9794f955-02ec-4a50-953c-94a1624b2fd5, 0bf408de-8cfd-443a-b666-fb38c4667b38 no_numeric_value 11), 78bde88f and 303b430e 0 rows left. NP not active.',
  'Layer 4 person: reject superseded items, decide newest'),
 '030992c3-72c6-452d-8a3b-10ceb0fd77f2': (
  'ACU: change item c2160eb7-6f75-4e10-907d-11a2817a5409 refused D-R3 (reader dropped 13 published rows); 388 proposed. Keys never active: NZ SG TZ UG ZW.',
  'Corrected read; Layer 4 person'),
 '0a42da16-8df1-4439-a929-4dfdd04b6d83': (
  'Flinders: fe063dc3-19ab-428f-b55e-e5280cf750a6 refused D-R3 (2 dropped rows); e28f7bf8-e061-420d-8699-e395b0508bbe replaced by newer item: Reject.',
  'Layer 4 person'),
 '349da14b-66b1-4c57-9dfd-6f9c36412432': (
  'Items 7b3c0e9b-42c8-44d8-ae3a-fb84f1e67355 (every row held, no_numeric_value 2) and f70601f2-ffce-4e81-8432-8854e8539898 (D-R3). NP not active.',
  'Layer 4 person'),
 '543b87b8-f0dd-4bc7-80d6-76252cfaabec': ('Item 0cbc2b22-2a8c-4ff3-b5b1-a498df40267b refused D-R3 (1 of 2 rows changed since read).', 'Corrected read'),
 'cb666a5e-3874-45b9-9e77-588cd9f750ab': ('Item e81236e9-41bd-4762-a9ab-d69b0bf7f055 has 0 rows left: Reject.', 'Layer 4 person'),
 'de6d32b0-f91b-4dd0-a3da-a542f1aba5f2': ('Melbourne: GB, IN rows superseded (run dd292e23); held under COORD hold, unchanged.', 'COORD hold (no action by S2-AER)'),
 'e55396d2-869a-46ef-9d17-841c7eab1313': ('UQ: 20 keys never active (all superseded by re-reads, no row ever active); no pending item, no proposed row.', 'S2-Link / corrected read'),
 'f30cd2cd-01fc-458e-a061-b7aa5faa8a00': ('AU key superseded, never active (domestic row; not an international gap).', 'none'),
 '62e61a02-9fcb-4c5e-bb11-1c43bed6eee6': ('Wollongong: KR TW never active; discipline-group columns collapse (Rule 0.4 gap raised #3207).', 'S1-Build (discipline-group columns)'),
}

out = []
for pid, m in man.items():
    lv = live[pid]; j = l1.get(pid, {})
    note, route = NOTES.get(pid, ('', ''))
    gaps = []
    if lv['prov_active'] == 0: gaps.append('no active provider-level matrix row')
    if not lv['in_active']: gaps.append('India not active')
    if not lv['np_active']: gaps.append('Nepal not active')
    if lv['gq_active'] == 0: gaps.append('no active global qualification row')
    if lv['never_active_keys']: gaps.append('never-admitted country keys: ' + lv['never_active_keys'])
    oa = j.get('only_AER_missing_after', '')
    if oa and oa != '0':
        gaps.append(f"{oa} only-AER courses: " + ('provider-level matrix active, resolver serves the country minimum (not lost)' if lv['prov_active'] else 'no provider-level row, resolver reaches contact-provider (genuine gap)'))
    if not route:
        route = 'S2-Link / acquisition (no stored source or pending item)' if lv['prov_active'] == 0 and lv['prov_proposed'] == 0 and lv['pending_items'] == 0 else ''
    out.append({
        'name': m['name'], 'provider_id': pid,
        'active_courses': m['active_courses'], 'with_course_aer': m['with_course_aer'], 'missing_course_aer': m['missing_course_aer'],
        'only_aer_missing_807': oa,
        'prov_rows_active': lv['prov_active'], 'prov_rows_proposed': lv['prov_proposed'], 'countries_active': lv['countries_active'],
        'india_active': 'yes' if lv['in_active'] else 'no', 'nepal_active': 'yes' if lv['np_active'] else 'no',
        'global_qual_active': lv['gq_active'], 'global_qual_proposed': lv['gq_proposed'],
        'newly_admitted': 0, 'restored': 0,
        'pending_l4_items': lv['pending_items'], 'pending_item_prefixes': lv['item_ids'],
        'never_admitted_keys': lv['never_active_keys'],
        'remaining_gaps': '; '.join(gaps), 'detail_and_ids': note, 'route': route,
    })

out.sort(key=lambda r: r['name'].lower())
w = csv.DictWriter(open('S2-AER-AER53-PER-UNIVERSITY.csv', 'w', newline=''), fieldnames=list(out[0].keys()), lineterminator='\n')
w.writeheader(); w.writerows(out)
assert len(out) == 53, len(out)
tot = lambda k: sum(int(r[k] or 0) for r in out)
print('rows', len(out), 'prov_active', tot('prov_rows_active'), 'proposed', tot('prov_rows_proposed'), 'items', tot('pending_l4_items'),
      'only_aer', tot('only_aer_missing_807'), 'IN', sum(r['india_active']=='yes' for r in out), 'NP', sum(r['nepal_active']=='yes' for r in out),
      'GQ>0', sum(int(r['global_qual_active'])>0 for r in out), 'newly', tot('newly_admitted'), 'restored', tot('restored'))
