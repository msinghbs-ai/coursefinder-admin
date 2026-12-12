import { readFileSync } from 'node:fs';
import { review } from './reader.mjs';

const [file, day] = process.argv.slice(2);
if (!file || !/^\d{4}-\d{2}-\d{2}$/.test(day) || new Date(day).toISOString().slice(0, 10) !== day)
  throw Error('Usage: node replay.mjs input.json YYYY-MM-DD');
const input = JSON.parse(readFileSync(file, 'utf8').replace(/^\uFEFF/, ''));
const config = JSON.parse(readFileSync(new URL('./unsw.json', import.meta.url)));
if (!Array.isArray(input) || new Set(input.map(r => r.scholarship_id)).size !== input.length)
  throw Error('Expected a JSON array with one row per award');
const rows = input.map(r => review(r, config, day));
const counts = {};
for (const r of rows) counts[r.reason] = (counts[r.reason] || 0) + 1;
console.log(JSON.stringify({ as_of: day, scanned: input.length, counts,
  observations: rows.filter(r => r.reason !== 'OUTSIDE_PROFILE') }, null, 2));
