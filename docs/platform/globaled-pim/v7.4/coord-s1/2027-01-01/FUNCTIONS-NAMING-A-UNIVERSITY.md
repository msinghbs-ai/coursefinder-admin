# Live functions that name a university in code

S2-Build-2, 1 January 2027, 13:36 to 13:38 AEDT. Read only on the live database: nothing was changed, switched or removed. Due Monday 4 January, 12:00.

**What was read.** Every function in the schemas public, security, pipeline, catalogue, api, portal, search and website, without its comments, against the id and the full name of each active university in the countries we show. **Six functions, not five.** Not covered: a university named only by a short name, a web address or a course code, and colleges that are not universities.

RULE 0 §5 and §7 want these out of the code. None of them writes a fee, a start or a score.

| Function | What it names | Used today | What replaces it | Proposed |
|---|---|---|---|---|
| `security.lean_entry_qualify_start_v1` | a list of providers for one test run of 25 November | No. It refuses to run twice, and its run is there (332 cases). No caller, no job | nothing needed | **Remove** |
| `public.admin_governed_action` | RMIT, UTS, Western Sydney: one entry-scope close | The Admin page "Governed actions" can still call it | the lanes' governed routes | **Remove with that page** (#2539 retires old screens); read first who uses the page |
| `security.governed_aer_close_snapshot_v1` | the same three | Only by the function above | the same | **Remove together with it** |
| `security.admin_layer2_ops_read` | Federation, RMIT, Queensland: one total on an old Layer 2 screen | Through `admin_read`. The total is wrong for everyone else | Coverage & completeness | **Repair:** take the total out, or count every university |
| `security.entry_course_link_v1` | Auckland, Victoria University of Wellington: a label not matched to a course is looked at again there | Yes, each time an entry row is saved | a setting for each university | **Repair:** the two ids become a setting |
| `security.fc_sch_held_v1` | the two above, Canterbury and Otago: one request may pass the scholarship page limit | Yes, before each scholarship page read. The exception works only for one named old request | the on-demand opening (`on_demand_open_v1`) | **Repair:** take the exception out, after a check that the request is closed |

**Order proposed:** the three removals wait for the Platform Admin's yes, not before 16 January. The three repairs are engine work, so each needs a name after the freeze ends on 4 January. Before each one its live text is read again.
