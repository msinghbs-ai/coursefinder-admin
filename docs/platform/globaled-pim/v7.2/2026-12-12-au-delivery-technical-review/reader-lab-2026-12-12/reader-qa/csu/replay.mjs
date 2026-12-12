import { readFileSync } from 'node:fs';
import { replay } from './reader.mjs';
if (!process.argv[2]) throw Error('Usage: node replay.mjs input.json');
const input = JSON.parse(readFileSync(process.argv[2], 'utf8').replace(/^\uFEFF/, ''));
const sameContent = process.argv[3] === '--same-content';
console.log(JSON.stringify(replay(input, {sameContent}), null, 2));
