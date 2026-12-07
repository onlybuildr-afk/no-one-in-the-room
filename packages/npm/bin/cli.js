#!/usr/bin/env node
"use strict";
// Installer for the No One in the Room skill and reviewer subagent. Mirrors install.sh and the Python CLI.
// It never replaces or removes a folder that isn't this skill.
const fs = require("fs");
const os = require("os");
const path = require("path");
const { spawnSync } = require("child_process");

const NAME = "no-one-in-the-room";
const VERSION = require("../package.json").version;
const DATA = path.join(__dirname, "..", "data");

const SKILL_PATH = {
  "claude-code": `.claude/skills/${NAME}`,
  codex: `.agents/skills/${NAME}`,
  antigravity: `.agents/skills/${NAME}`,
  cursor: `.cursor/skills/${NAME}`,
  "gemini-cli": `.gemini/skills/${NAME}`,
  openclaw: `skills/${NAME}`,
};
const AGENT = {
  "claude-code": [`.claude/agents/${NAME}.md`, "claude-code.md"],
  cursor: [`.cursor/agents/${NAME}.md`, "cursor.md"],
  codex: [`.codex/agents/${NAME}.toml`, "codex.toml"],
};
const PLATFORMS = Object.keys(SKILL_PATH);

class Fail extends Error {}
const log = (m = "") => console.log(m);

function walk(dir, rel = "") {
  let out = [];
  for (const e of fs.readdirSync(path.join(dir, rel), { withFileTypes: true })) {
    const r = path.join(rel, e.name);
    out = e.isDirectory() ? out.concat(walk(dir, r)) : out.concat(r);
  }
  return out.sort();
}
function sameTree(a, b) {
  const fa = walk(a), fb = walk(b);
  if (fa.length !== fb.length || fa.some((f, i) => f !== fb[i])) return false;
  return fa.every((f) => fs.readFileSync(path.join(a, f)).equals(fs.readFileSync(path.join(b, f))));
}
function isOurs(folder) {
  try {
    return fs.readFileSync(path.join(folder, "SKILL.md"), "utf8").split("\n").includes(`name: ${NAME}`);
  } catch { return false; }
}
const exists = (p) => fs.existsSync(p);

function installSkill(dest, force, dry) {
  const src = path.join(DATA, "skill");
  if (exists(dest)) {
    if (sameTree(src, dest)) return log(`  skill: ${dest} is already up to date`);
    if (!isOurs(dest)) throw new Fail(`${dest} exists and isn't a ${NAME} skill; not touching it`);
    if (!force) throw new Fail(`${dest} exists with different contents; rerun with --force to replace it`);
    if (dry) return log(`  skill: would replace ${dest}`);
    fs.rmSync(dest, { recursive: true, force: true });
  } else if (dry) {
    return log(`  skill: would install to ${dest}`);
  }
  fs.mkdirSync(path.dirname(dest), { recursive: true });
  fs.cpSync(src, dest, { recursive: true });
  const lenses = fs.readdirSync(path.join(dest, "references", "lenses")).filter((f) => f.endsWith(".md") && !f.startsWith("_"));
  log(`  skill: installed to ${dest} (${lenses.length} lenses)`);
}
function installAgent(dest, bundled, force, dry) {
  const src = path.join(DATA, "agents", bundled);
  if (exists(dest)) {
    if (fs.readFileSync(src).equals(fs.readFileSync(dest))) return log(`  agent: ${dest} is already up to date`);
    if (!force) throw new Fail(`${dest} exists with different contents; rerun with --force to replace it`);
  }
  if (dry) return log(`  agent: would write ${dest}`);
  fs.mkdirSync(path.dirname(dest), { recursive: true });
  fs.copyFileSync(src, dest);
  log(`  agent: installed to ${dest}`);
}
function removeSkill(dest, dry) {
  if (!exists(dest)) return log(`  skill: nothing at ${dest}`);
  if (!isOurs(dest)) throw new Fail(`${dest} isn't a ${NAME} skill; not removing it`);
  if (dry) return log(`  skill: would remove ${dest}`);
  fs.rmSync(dest, { recursive: true, force: true });
  log(`  skill: removed ${dest}`);
}
function removeAgent(dest, dry) {
  if (!exists(dest)) return;
  if (!fs.readFileSync(dest, "utf8").includes(NAME)) throw new Fail(`${dest} doesn't look like the ${NAME} agent; not removing it`);
  if (dry) return log(`  agent: would remove ${dest}`);
  fs.rmSync(dest);
  log(`  agent: removed ${dest}`);
}

const USAGE = `Usage: ${NAME} <install|uninstall|list> [options]

  install --platform <p>   install the skill; add --with-agent for the reviewer subagent
  uninstall --platform <p> remove what install wrote
  list                     show platforms and where files go
  validate <report.md|->   check a review report's JSON block (needs python3 on PATH)

Platforms: ${PLATFORMS.join(", ")}, all
Options: --dir <path> (default .), --global (claude-code only), --with-agent, --force, --dry-run, --version, -h`;

function parse(argv) {
  const o = { rest: [], command: null, platform: null, dir: ".", glob: false, withAgent: false, force: false, dry: false };
  const a = [...argv];
  while (a.length) {
    const t = a.shift();
    if (t === "-h" || t === "--help") { log(USAGE); process.exit(0); }
    else if (t === "--version") { log(`${NAME} ${VERSION}`); process.exit(0); }
    else if (t === "--platform") o.platform = a.shift();
    else if (t === "--dir") o.dir = a.shift();
    else if (t === "--global") o.glob = true;
    else if (t === "--with-agent") o.withAgent = true;
    else if (t === "--force") o.force = true;
    else if (t === "--dry-run") o.dry = true;
    else if (!o.command && !t.startsWith("-")) { o.command = t; if (t === "validate") { o.rest = a.splice(0); } }
    else throw new Fail(`unknown option: ${t}`);
  }
  return o;
}

function validate(o) {
  if (!o.rest.length) throw new Fail("validate needs a report file, or - for standard input");
  const script = path.join(DATA, "validate-report.py");
  for (const py of ["python3", "python"]) {
    const r = spawnSync(py, ["-I", script, ...o.rest], { stdio: "inherit" });
    if (r.error && r.error.code === "ENOENT") continue;
    process.exit(r.status === null ? 1 : r.status);
  }
  throw new Fail("validate needs Python 3 on PATH (the validator is a Python script)");
}

function run(o) {
  if (o.command === "list") {
    for (const p of PLATFORMS) log(`${p.padEnd(12)} skill -> ${SKILL_PATH[p]}` + (AGENT[p] ? `   agent -> ${AGENT[p][0]}` : "   (agent: see adapters README)"));
    return;
  }
  if (o.command === "validate") return validate(o);
  if (o.command !== "install" && o.command !== "uninstall") throw new Fail(`${USAGE}\n\nerror: expected install, uninstall or list`);
  if (!o.platform) throw new Fail("--platform is required");
  if (o.platform !== "all" && !PLATFORMS.includes(o.platform)) throw new Fail(`unknown platform: ${o.platform} (run list)`);
  const platforms = o.platform === "all" ? PLATFORMS : [o.platform];
  let base;
  if (o.glob) {
    if (o.platform !== "claude-code") throw new Fail(`--global is only supported for claude-code; use --dir for ${o.platform}`);
    base = os.homedir();
  } else {
    base = path.resolve(o.dir);
    if (!exists(base) || !fs.statSync(base).isDirectory()) throw new Fail(`directory not found: ${o.dir}`);
  }
  const un = o.command === "uninstall";
  for (const p of platforms) {
    const skillDest = path.join(base, SKILL_PATH[p]);
    if (un) {
      removeSkill(skillDest, o.dry);
      if (AGENT[p]) removeAgent(path.join(base, AGENT[p][0]), o.dry);
      continue;
    }
    installSkill(skillDest, o.force, o.dry);
    if (o.withAgent) {
      if (AGENT[p]) installAgent(path.join(base, AGENT[p][0]), AGENT[p][1], o.force, o.dry);
      else log(`  agent: ${p} has no stable agent-file format; register it as described in adapters/${p}/README.md`);
    }
  }
  if (!un && !o.dry) {
    log("");
    log("Done. Invoke it with, for example:");
    log(`  Review <artifact> with ${NAME}. Requirements: <list or "none stated">.`);
    log("Give the reviewer read-only tools. A prompt is not a sandbox.");
  }
}

try {
  run(parse(process.argv.slice(2)));
} catch (e) {
  if (!(e instanceof Fail)) throw e;
  console.error(`error: ${e.message}`);
  process.exit(1);
}
