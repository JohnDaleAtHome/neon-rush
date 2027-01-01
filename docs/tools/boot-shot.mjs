// Boot a built game in an already-running headless Chrome and photograph it.
// Usage: node boot-shot.mjs <cdp-port> <url> <width> <height> <touch:0|1> <out.png> [start-run:0|1]
// The deploy check uses it twice: 390x844 with touch, 1280x800 without.
import fs from 'node:fs';
const [port, url, w, h, touch, out, startRun] = process.argv.slice(2);
const sleep = ms => new Promise(r => setTimeout(r, ms));
let targets = [];
for (let i = 0; i < 40; i++) {
  try { targets = await (await fetch(`http://127.0.0.1:${port}/json`)).json(); if (targets.find(t => t.type === 'page')) break; } catch {}
  await sleep(500);
}
const page = targets.find(t => t.type === 'page');
if (!page) { console.error('no page target on port ' + port); process.exit(2); }
const ws = new WebSocket(page.webSocketDebuggerUrl);
let id = 0; const pending = new Map();
ws.onmessage = e => { const m = JSON.parse(e.data); if (m.id && pending.has(m.id)) { pending.get(m.id)(m); pending.delete(m.id); } };
await new Promise(r => ws.onopen = r);
const send = (m, p = {}) => new Promise(res => { const i = ++id; pending.set(i, res); ws.send(JSON.stringify({ id: i, method: m, params: p })); });
await send('Page.enable');
await send('Emulation.setTouchEmulationEnabled', { enabled: touch === '1', maxTouchPoints: 5 });
await send('Emulation.setDeviceMetricsOverride', { width: +w, height: +h, deviceScaleFactor: 1, mobile: touch === '1' });
await send('Page.navigate', { url });
await sleep(24000);
if (startRun === '1') {
  await send('Input.dispatchTouchEvent', { type: 'touchStart', touchPoints: [{ x: Math.round(w / 2), y: Math.round(h * 0.465) }] });
  await sleep(70);
  await send('Input.dispatchTouchEvent', { type: 'touchEnd', touchPoints: [] });
  await sleep(3000);
}
const shot = await send('Page.captureScreenshot', { format: 'png' });
fs.writeFileSync(out, Buffer.from(shot.result.data, 'base64'));
console.log('shot', out);
process.exit(0);
