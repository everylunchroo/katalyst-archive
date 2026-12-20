// Builds dist/<game>.lua: one standalone script per game (prelude + UI library + adapters + game).
// Usage: node build.mjs [--check] [game-file.lua ...]
//   --check  also compiles every output with luau-compile (set LUAU_COMPILE if it isn't on PATH)
import { execFileSync } from "node:child_process";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = dirname(fileURLToPath(import.meta.url));
const src = (p) => readFileSync(join(root, "src", p), "utf8");
const LUAU_COMPILE = process.env.LUAU_COMPILE || "luau-compile";

// A part is `return function ... end` (after optional comment lines); the build inlines the bare function.
function part(p) {
  const m = /^\s*(?:--[^\n]*\n\s*)*return\s+(function[\s\S]*end)\s*$/.exec(src(p));
  if (!m) throw new Error(`src/${p}: a part must be \`return function ... end\` and nothing else`);
  return m[1];
}

function luaIdSet(ids) {
  return `{ ${ids.map((id) => `[${id}] = true`).join(", ")} }`;
}

function build(game) {
  const meta = `{ name = ${JSON.stringify(game.name)}, slug = ${JSON.stringify(game.slug)}, maxLocks = ${game.maxLocks}, placeIds = ${luaIdSet(game.placeIds)}, universeIds = ${luaIdSet(game.universeIds)} }`;
  const fill = {
    __NAME__: game.name,
    __PRELUDE__: src("prelude.lua").trimEnd(),
    __META__: meta,
    "__PART:premium.lua__": part("premium.lua"),
    "__PART:lib/ui.lua__": part("lib/ui.lua"),
    "__PART:lib/adapters.lua__": part("lib/adapters.lua"),
    __GAME_PART__: part(`games/${game.file}`),
  };
  // Replace by function so `$` in Lua source is never read as a replacement pattern.
  return src("main.lua.tmpl").replace(/__NAME__|__PRELUDE__|__META__|__GAME_PART__|__PART:[a-z/.]+__/g, (k) => {
    if (!(k in fill)) throw new Error(`main.lua.tmpl: unknown placeholder ${k}`);
    return fill[k];
  });
}

const args = process.argv.slice(2);
const check = args.includes("--check");
const wanted = new Set(args.filter((a) => a.endsWith(".lua")));
const games = JSON.parse(readFileSync(join(root, "games.json"), "utf8")).filter((g) => !wanted.size || wanted.has(g.file));
if (wanted.size && games.length !== wanted.size) throw new Error("unknown game file in arguments");
mkdirSync(join(root, "dist"), { recursive: true });
let failed = 0;
for (const game of games) {
  const out = join(root, "dist", game.file);
  writeFileSync(out, build(game));
  if (check) {
    try {
      execFileSync(LUAU_COMPILE, ["--null", out], { stdio: "pipe" });
    } catch (e) {
      failed++;
      console.error(`${game.file} doesn't compile:\n${String(e.stderr || e.stdout || e).slice(0, 800)}`);
    }
  }
}
console.log(`built ${games.length} game(s)${check ? `, ${games.length - failed} compiled` : ""}`);
if (failed) process.exit(1);
