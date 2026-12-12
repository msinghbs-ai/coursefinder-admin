# CQU 2027 fee guide · configuration boundary

Provider `f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6`; current mapping v20 active, mapping MD5 `5b1e8a0fd3361604d5307ff51184af8b`.

Retained official evidence:

- `bc6e887b-c2ef-434d-a16a-5765b0bb9356`, SHA-256 `69b10f5462ff9ab4fa2a2eab3f4c7110aca2b14c47860087afa921583b1a4ad7`
- `3a812b78-08b6-41d8-bf1f-bf29ab4db863`, SHA-256 `d0ed0e287f26b44872c9dc848e1d7bf7f1b7769897b55d5039720bb932b509c1`

The document proves 2027, international audience and a printed first-year fee column. It does not put CRICOS codes on degree rows: 90 degree rows contain a provider course code, zero contain a CRICOS code, and four non-degree English rows contain CRICOS codes.

The pinned Pilot reader defines `CODE_CELL = /^\d{6}[0-9A-Z]$/`. Adding an amount-header rule would still yield zero degree rows, so no partial mapping delta is supplied. The existing `year_context_read` work has no response, preview, registration or admission. This is an engine/configuration-boundary blocker, not a reason to fetch the guide again.
