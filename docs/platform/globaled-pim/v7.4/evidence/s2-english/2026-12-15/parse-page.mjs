// Parses a stored policy page with the real Pilot parser (coverage-sweep/policy.ts). Usage: node parse-page.mjs <pilot root> <page.md>
import fs from 'node:fs'
import { pathToFileURL } from 'node:url'
const [root, page] = process.argv.slice(2)
const { englishPolicy } = await import(pathToFileURL(`${root}/supabase/functions/coverage-sweep/policy.ts`).href)
process.stdout.write(JSON.stringify(englishPolicy(fs.readFileSync(page, 'utf8'))))
