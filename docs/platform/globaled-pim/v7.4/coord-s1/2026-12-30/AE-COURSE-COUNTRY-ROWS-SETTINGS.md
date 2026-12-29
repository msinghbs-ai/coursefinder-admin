# AE course-country rows — configuration proposal only

30 Dec 2026, 01:12:41 AEDT · S3-FieldConfig-AE · COORD releases 439/445/447; Pilot #2670 (s2269). No rule set, no live operation call, no admission. Current step-1 watch remains open; provider rule drafts below are not approvals or activation. The reported rolled-back DB test used stand-in signed answers, not live container output. Do not count label occurrence as proof. Run container route matrix (5 positive, 1 negative, 1 conflict, 1 unchanged) once COORD clears and intended build/route is proven; keep IN, NP, and global separate.

## Monash — 543b87b8-f0dd-4bc7-80d6-76252cfaabec

Candidate rule `aer.course_country_rows` (from s2269 test, NOT to save yet):
```json
[
  "row:IN|percentage|below|All India Senior School Certificate Examination=All India Senior School Certificate Examination",
  "row:IN|percentage|below|Indian School Certificate Examination=Indian School Certificate Examination",
  "year=Entry Score - ([0-9]{4}) intake",
  "note=Overall average of .*"
]
```

120434J signed page text bf892cf9-0684-4680-a932-e13fe13ba923 / c2d5aef0-4fd9-4e7b-a1ab-06711f9adea2, build ab625ae58695: 2027 intake, All India Senior School Certificate Examination 66%, Indian School Certificate Examination 60%. Both have separate best-four-academic-subject explanations, exclude Monash-approved non-academic subjects and require the printed completion result on official statement (CBSE pass, CISCE pass certificate awarded). The `note=` line suppresses the repeated heading; below mode does not attach this separately printed qualification explanation. **HOLD** until independently proven retention of the full conditions, not just label/mark. No Nepal minimum from these headings; global separate. Do not blanket inherit this course's scores.

## QUT — 2c4f515c-c146-4e90-ba8a-294130aa1f40

Proposed narrowly anchored beside rules (additional QUT qualification names and Nepal beyond rolled-back CBSE case):
```json
[
  "row:IN|percentage|beside|All India Senior School Certificate (CBSE)=^All India Senior School Certificate academic stream awarded by the Central Board of Secondary Education \\(CBSE\\) with an overall average of ([0-9.]+%?)",
  "row:IN|percentage|beside|Indian School Certificate (CISCE)=^Indian School Certificate academic stream awarded by The Council for the Indian School Certificate Examination \\(CISCE\\) with a minimum grade average of ([0-9.]+%?)",
  "row:IN|percentage|beside|Andhra Pradesh Intermediate Public Examination=^Intermediate Public Examination, Second Year certificate \\(Academic Stream\\) from the Andhra Pradesh Board of Intermediate Education with a minimum grade average of ([0-9.]+%?)",
  "row:NP|gpa|beside|Nepalese School Leaving Certificate (Academic Stream)=^A completed Nepalese School Leaving Certificate \\(Academic Stream\\) with a minimum grade point average of ([0-9.]+) \\(on the 4-point scale\\) in Year 12\\.$",
  "row:NP|percentage|beside|Nepalese Proficiency Certificate=^Completed a Nepalese Proficiency Certificate with a minimum average percentage of ([0-9.]+%?) in the final academic year\\.$"
]
````

077696D candidate old stored text 4150f2d1-c396-44d6-9dd6-3045bc649b9e / 48be67a9-3f1c-4bdb-87c3-6af132cf0d8e, build c769bd8e2940. Text shows CBSE 60%, CISCE 60%, Andhra Pradesh Intermediate 75%, all best five academic subjects including two languages/three academic and excluding physical education; NP academic Year 12 GPA 3.00 on 4-point scale and NP proficiency certificate 50% final academic year. Diagnostic literal-text matching, not intended engine proof, produced 60.00% / 60.00% / 75% / 3.00 / 50%; one match each. Technical/vocational NP has pathway only. General recognised State certificate 75% is separate; list of recognised boards in separate lines must be retained; no broad rule yet. 083019B / 3c367882 and 120801B / 37d2881b negatives do not prove a local numeric minimum. Candidate old copy identity/audience/current selected binding not established; do not promote. No qualification threshold year expressly printed; don't derive 2027 from unrelated guarantee/fees. Engine must prove whole printed line/conditions and source year authority. Global separate.

## Curtin — 982fb12f-41ed-4358-9d1b-d7422b3089dd

Candidate rule from rolled-back test:
```json
[
  "row:IN|percentage|below|CBSE and ISC=India \\(CBSE and ISC\\)(?: %)?",
  "row:IN|percentage|below|HSC=India \\(HSC\\)(?: %)?"
]
```

095949E signed stored copy 6d84549b-9598-4386-a266-af92f7320efa / cf33659c-5e80-43e1-a42c-4ed6c7b2c34f, c769bd8e2940, own international view and ATAR95: exact grouped India CBSE and ISC 90%, HSC 94%. Keep group as printed, not independently printed boards; retain own course prerequisites; NP country selector only, no inferred threshold. No printed qualification threshold year; 2027 application/fee context not permission. Do not apply domestic PDF or restore 24 withdrawn rows. International page own code/binding/current build must be proven. Global separate.

## Handover

After COORD closes watch, confirm #2670 actual live intended build, no conflicting rule/version, carry out the required scoped tests on current selected signed copies, verify full criteria/qualification/year/scale and negatives. Hold if any missing, record exact keys and reason. #2673 JSON rows draft not READY; await live signed mapping support; no stored-code guess or execution of scripts. 37 native value-only sheet note updates (Melbourne/Curtin) read-back verified: 37 values matched expected, 212 neighbour values unchanged, zero errors; earlier CSV remains detailed proposal only, do not reimport. No switch-on or admitted gains in this run.
