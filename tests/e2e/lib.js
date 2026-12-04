// Shared helpers for the browser checks. Plain Node with the "playwright" package.
const { chromium } = require('playwright');

const BASE = (process.env.PORTAL_URL || 'http://localhost:8080').replace(/\/$/, '');
const PASSWORD = process.env.DEMO_PASSWORD || 'Postgrad#2026';

// ASP.NET prefixes control ids with the names of their containers, and the
// prefix differs between .NET Framework and Mono. Controls are found by the
// end of their id.
const ctl = (id) => `[id$="_${id}"]`;

async function open(page, path) {
  await page.goto(`${BASE}/${path}`, { waitUntil: 'load' });
}

// Clicks a button and waits for the page that comes back. If the browser-side
// validators stop the form, there is no new page, so the wait also ends when
// a validation message shows.
async function submit(page, buttonId) {
  const navigation = page.waitForNavigation({ waitUntil: 'load', timeout: 20000 }).catch(() => null);
  const blocked = page.waitForSelector('.field-error:visible', { timeout: 20000 }).catch(() => null);
  await page.click(ctl(buttonId));
  await Promise.race([navigation, blocked]);
  await page.waitForLoadState('load');
}

async function fill(page, values) {
  for (const [id, value] of Object.entries(values)) {
    const selector = ctl(id);
    const tag = await page.$eval(selector, (el) => el.tagName);
    if (tag === 'SELECT') {
      // Choose by visible text that contains the value.
      const option = await page.$eval(selector, (el, text) => {
        const found = Array.from(el.options).find((o) => o.text.includes(text));
        return found ? found.value : null;
      }, value);
      if (option === null) throw new Error(`No option containing "${value}" in ${id}`);
      await page.selectOption(selector, option);
    } else {
      await page.fill(selector, value);
    }
  }
}

async function signIn(page, email, password = PASSWORD) {
  await open(page, 'Login.aspx');
  await fill(page, { Email: email, Password: password });
  await submit(page, 'SignInButton');
}

async function signOut(page) {
  await submit(page, 'SignOutButton');
}

async function text(page, selector) {
  const el = await page.$(selector);
  return el ? (await el.innerText()).trim() : '';
}

const successText = (page) => text(page, '.alert-success');
const errorText = (page) => text(page, '.alert-error');
const bodyText = (page) => page.innerText('main');
const pageName = (page) => new URL(page.url()).pathname.split('/').pop();

function expect(condition, message) {
  if (!condition) throw new Error(message);
}

function expectIncludes(haystack, needle, what) {
  if (!String(haystack).includes(needle)) {
    throw new Error(`${what}: expected to find "${needle}" in "${String(haystack).replace(/\s+/g, ' ').slice(0, 300)}"`);
  }
}

module.exports = {
  chromium, BASE, PASSWORD, ctl, open, submit, fill, signIn, signOut,
  text, successText, errorText, bodyText, pageName, expect, expectIncludes,
};
