// Small, deterministic build. No downloads, compiler service or shell execution.
import { mkdir, readFile, writeFile } from 'node:fs/promises';
const source = await readFile('src/index.js', 'utf8');
await mkdir('dist', { recursive: true });
await writeFile('dist/index.js', '// Built from src/index.js\n' + source);
