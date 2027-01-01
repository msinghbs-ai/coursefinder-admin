# A second copy of the stored files in Cloudflare R2: steps and cost

S2-Build, 1 January 2027, 21:00 AEDT. Release list B10, build queue B7. **Plan only: nothing is copied and no bucket exists.** The Platform Admin says yes to the cost and makes the bucket and the keys himself.

## What is there, read live at 20:56
| Supabase bucket | Files | Size | Can it be made again |
|---|---:|---:|---|
| `evidence` | 527,853 | 37.04 GB | only in part: many pages have changed or gone since |
| `adapter-captures` | 4,702 | 7.98 GB | in part |
| `archive` | 119 | 0.11 GB | **no** |
| `provider-assets` | 2,069 | 0.11 GB | **no** |
| `staging-boost` | 1,786 | 0.05 GB | yes; not copied |
| **To copy** | **534,743** | **45.2 GB** | |

Largest file 14.3 MB. New in the last 7 days: 6,501 files, 0.37 GB.

## Cost in US$
| | Once | Each month |
|---|---:|---:|
| R2 storage: 45.2 GB, the first 10 GB free, $0.0185 a GB for a subscription opened from today ($0.015 for an older one, until 15 March) | | **0.67** |
| R2 writes: 534,743; the first million a month is free | 0 | 0 |
| R2 reads and downloads | 0 | 0 |
| Supabase download: 45.2 GB out of the 250 GB a month of the Pro plan; $4.07 if that is already used up | 0 to 4.07 | 0 |
| **Together** | **0 to 4.07** | **about 0.70,** and about 3 cents more for each month of growth |

**Ceiling to ask for: US$5 once and US$2 a month.** Sources: developers.cloudflare.com/r2/pricing and supabase.com/docs, egress page, both read on 1 January 2027. Not known here: how much of this month's download quota is used, and whether the Cloudflare account has R2 switched on.

## Steps
| # | Who | What | Time |
|---|---|---|---|
| 1 | Platform Admin | R2 on in the Cloudflare account; one private bucket, for example `studysearch-files-backup`, region Oceania, no public address | 5 min |
| 2 | Platform Admin | A bucket lock of 30 days, so that nobody, a key thief included, can change or delete a copied file in that time | 2 min |
| 3 | Platform Admin | Two keys, entered as GitHub secrets and never in a chat: an R2 token for this one bucket (read and write), and Supabase storage S3 keys. **The Supabase keys can also write and delete:** there is no read-only kind. They are used in this one workflow only | 5 min |
| 4 | S2-Build | One named pull request, `Backup-StoredFiles`: a GitHub workflow that lists and copies with `rclone copy --checksum`, never `sync`, so it can never delete anything on either side | half a day with its review |
| 5 | S2-Build | First `archive` and `provider-assets`, 0.22 GB, compared file by file | 10 min |
| 6 | S2-Build | Then `adapter-captures` and `evidence`, in parts by folder, at night, slowly enough for the live site; each part can be started again | 6 to 12 hours over two nights |
| 7 | S2-Build | The proof: number and bytes for each bucket; 200 files at random fetched from R2 and compared with the sha256 the database holds | 15 min |
| 8 | S2-Build | After that once a day, new files only, with one line in the report: copied, failed, total | |
| 9 | S2-Build-2 | In the restore test: ten files brought back from R2 | with B5 |

## What it does not do
- It does not back up the database: Supabase does that each night. The list of files comes back with the database, the files from R2.
- It removes nothing from Supabase and makes nothing there smaller.
- A daily start of its own is a new scheduled job: that yes is the Platform Admin's too.

**Asked of the Platform Admin:** yes to US$5 once and US$2 a month, and steps 1 to 3. I need nothing else, and the small, irreplaceable part is safe within an hour of it.

Signed: S2-Build
