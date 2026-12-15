// S2-AER probe: entryCellMinimum (entry-cells.ts) with Pilot tests/fixtures/aer-minimum-rules.mjs (the values COORD sets as global rule rows; live rows not read). Shows the 11 Nov "GPA of 6" for a printed 60% is not what the current rules read.
import "./aer-minimum-rules.mjs";
import { entryCellMinimum } from "./entry-cells.ts";
for (const t of ["CBSE: an overall GPA of 60%", "ISC: overall average of 60%", "GPA of 6", "GPA of 6.5 out of 10", "GPA 12 out of 20"]) console.log(JSON.stringify(t), JSON.stringify(entryCellMinimum(t)));
