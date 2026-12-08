# Register index (where each register lives)

Last updated 8 Dec 2026 (COORD). The repository file is the source of truth for every register that has one. A Google Drive copy is a mirror for people who read in Drive, and is refreshed from the repository file.

| Register | Audience | Source of truth (this repository) | Google Drive copy | Who updates it |
|---|---|---|---|---|
| Consumer requests (website, Zoho, Study Square) | Customer-facing | `docs/integrations/CONSUMER-REQUESTS.csv` | "StudySearch Requests – Status" (Requests and Summary tabs) | COORD and the lane that delivers; the Drive copy is refreshed from the CSV |
| Internal requests (Platform Admin decisions, lane asks) | Internal | `docs/integrations/INTERNAL-REQUESTS.csv` | "Internal_Request_Register" | COORD and the lanes |
| Roadmap milestones | Internal | `docs/Roadmap/2026-01/ROADMAP-MILESTONES.csv` | "Roadmap_Engagement_Register" (Milestones tab) | COORD; the workbook is built by `docs/Roadmap/2026-01/build-engagement-workbook.mjs` |
| Roadmap engagements | Internal | `docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv` | "Roadmap_Engagement_Register" (Engagements tab) | COORD |
| Study Square platform roadmap | Customer-facing | Roadmap milestones CSV (above), customer wording only | "StudySearch Platform - Roadmap" | COORD |
| Portal feedback (Fix & Acceptance) | Customer-facing (Study Square staff) | Google Drive only | "StudySearch Portal — Feedback 3–11 \| Fix & Acceptance Register" | S1-Feedback-Closure only (other lanes report fixed IDs to COORD) |
| Data gaps | Internal | `docs/platform/DATA-GAP-REGISTER.md` | none | Engine gap register (from Dec 2026) and COORD |
| Tests | Internal | `docs/platform/TEST-REGISTER.md` (generated) | none | `node scripts/test-register.mjs` in Pilot |
| Components and automation | Internal | `docs/platform/COMPONENT-REGISTER.md` (generated) | none | Component register workflow |
| Execution register | Internal | `docs/platform/STUDYSEARCH-EXECUTION-REGISTER.md` | none | COORD |
| AER waves | Internal | `docs/platform/2026-11-24-au-aer-wave-register.csv` | none | AER lane |

Rules:
- Customer-facing copies use plain wording. They never carry repository paths, pull request numbers, commit hashes or internal lane names.
- A status changes in the repository file first; the Drive copy follows in the same session.
- "Delivered" is struck through in the Drive copies.
