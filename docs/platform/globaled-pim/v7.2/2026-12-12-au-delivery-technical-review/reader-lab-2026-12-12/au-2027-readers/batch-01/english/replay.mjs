import {readFileSync} from 'node:fs';
import {replay} from './review.mjs';
console.log(JSON.stringify(replay(JSON.parse(readFileSync(process.argv[2],'utf8').replace(/^\uFEFF/,''))),null,2));
