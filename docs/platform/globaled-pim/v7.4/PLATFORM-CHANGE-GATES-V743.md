# Is this change for every university? Seven checks, one at each step

COORD-S1, 1 January 2027, 21:40 AEDT. Platform Admin, 21:15: "work out the request amd roadmap registers and make sure the ongoing development of the platform in not uni specific and how can I validate at each atep". Binding for every request, roadmap item and pull request. Part of `MANDATE-V743.md`.

| Step | The question | It passes when | What the Platform Admin can look at himself |
|---|---|---|---|
| 1. Request | Is it written as a field or a behaviour, not as a university? | "Show all accepted English tests", not "fix Otago". The university stands beside it as the example | The register row: kind and example are two columns |
| 2. Kind | Can a setting do it? | Yes: **configuration**, no pull request. No, and two universities or countries need it: **platform**. Only one needs it: it waits | The column `kind`. A platform row names its two cases |
| 3. Design | What would a new university have to do to get it? | The answer is "fill in settings", never "ask for a release" | Five lines in the row's link: what, settings, how tested, how undone, what it must not touch |
| 4. Build | Is a university, country, code, web address, amount or date in the code? | The guard test in the pull request is green. It fails the build on any new one | The pull request page on GitHub: all checks green, title without a university |
| 5. Test | Does it work where it was not made? | Three universities, two countries, and one that should give nothing | The result line names the four |
| 6. Live | Did anything else move? | The hourly simulation has no new line, both feeds agree, the count before and after is explained | The hourly report |
| 7. Proof | Can a university be added with settings alone? | One university never touched before goes from nothing to live with **no pull request** | Each week one name he picks |

**A no at any step sends it back one step.** Nobody, COORD-S1 included, skips a step to save an hour. Step 7 is the real proof; the others only make it likely.

## What is not university-free today, counted live on 1 January, 21:20
| Where | What | Count | Goes by |
|---|---|---:|---|
| Database functions | hold a university's id, name, course code or web address | **8** of 4,715 | IR-038 |
| Edge functions | a loader of its own for one Canadian college | **19** of 78 (18 colleges), last used 7 to 11 November | IR-037 |
| Edge functions | loaders for one country or province | about 15 more | IR-037 |
| Roadmap | "catalogue adapter" for the UK, Ireland and the USA, one each | 3 items | RM0I: one loader, settings for each country |
| Last check before saving | old database proof on all 123 settings | 123 | IR-036 |

Today's five pull requests (#2784 to #2788): no university, code or address in any of them, read line by line by a search at 21:20.

**New university literals cannot come in unnoticed:** `scripts/untether-guards.mjs` runs in "baseline" mode: a new one fails the build, and the old count may only fall. `coord-s1/UNIVERSITY-FREE-CHECK.sql` counts the live database; it runs each day and before each go.
