const fs = require('fs');
const os = require('os');
const path = require('path');

const MODE_FILE = path.join(os.homedir(), '.config', 'dambaek', 'mode');

function readMode() {
  try {
    return fs.readFileSync(MODE_FILE, 'utf8').trim();
  } catch {
    return 'on';
  }
}

function writeMode(mode) {
  fs.mkdirSync(path.dirname(MODE_FILE), { recursive: true });
  fs.writeFileSync(MODE_FILE, mode);
}

function emit(event, context) {
  process.stdout.write(
    JSON.stringify({
      hookSpecificOutput: { hookEventName: event, additionalContext: context },
    }),
  );
}

const SKILL_FILE = path.join(__dirname, '..', 'skills', 'dambaek', 'SKILL.md');

function loadRules() {
  try {
    const body = fs.readFileSync(SKILL_FILE, 'utf8').replace(/^---\n[\s\S]*?\n---\n/, '');
    return `DAMBAEK MODE ACTIVE\n\n${body.trim()}`;
  } catch {
    return 'DAMBAEK MODE ACTIVE';
  }
}

const RULES = loadRules();

module.exports = { readMode, writeMode, emit, RULES };
