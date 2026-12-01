// Loaded into strudel.nvim's headless bridge with node --require (see
// lua/plugins/strudel.lua). The bridge opens strudel.cc and waits for the
// network to go quiet within 30 s; strudel.cc often keeps a request open
// for good, so the bridge crashed with "Navigation timeout". Wait for the
// document and then the REPL instead, with more time. The REPL's script
// can arrive long after the document, and the bridge's own 10 s wait for
// it carries on without one.
const path = require("path");

const bridge = path.dirname(process.argv[1]);
const { Page } = require(require.resolve("puppeteer", { paths: [bridge] }));
const goto = Page.prototype.goto;

Page.prototype.goto = async function (url, options = {}) {
  if (options.waitUntil !== "networkidle0") {
    return goto.call(this, url, options);
  }
  const timeout = 120000;
  const response = await goto.call(this, url, { ...options, waitUntil: "domcontentloaded", timeout });
  await this.waitForFunction(() => window.strudelMirror?.repl, { timeout });
  return response;
};
