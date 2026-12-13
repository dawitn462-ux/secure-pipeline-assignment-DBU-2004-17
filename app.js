// app.js — INTENTIONALLY VULNERABLE
const { exec } = require('child_process');

function runUserCode(input) {
  return eval(input); // Semgrep: eval-detected
}

function runCommand(cmd) {
  exec(cmd); // Semgrep: child-process
}

module.exports = { runUserCode, runCommand };
