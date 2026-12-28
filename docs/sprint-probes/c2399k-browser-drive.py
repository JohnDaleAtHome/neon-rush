import base64, json, os, sys, time, urllib.request
sys.path.insert(0, "/tmp/look/webdrive")
exec(open("/tmp/look/webdrive/cdp.py").read().split("def main()")[0])

def main():
    port, outdir = sys.argv[1], sys.argv[2]
    targets = json.load(urllib.request.urlopen("http://127.0.0.1:%s/json" % port))
    page = [t for t in targets if t.get("type") == "page"][0]
    s = ws_connect(page["webSocketDebuggerUrl"]); i = 1
    call(s, i, "Page.enable"); i += 1
    time.sleep(10)
    r = call(s, i, "Runtime.evaluate", {"expression": "JSON.stringify({w:window.innerWidth,h:window.innerHeight})", "returnByValue": True}); i += 1
    size = json.loads(r["result"]["result"]["value"]); w, h = size["w"], size["h"]
    def click(x, y):
        nonlocal i
        call(s, i, "Input.dispatchMouseEvent", {"type": "mousePressed", "x": x, "y": y, "button": "left", "clickCount": 1, "buttons": 1}); i += 1
        call(s, i, "Input.dispatchMouseEvent", {"type": "mouseReleased", "x": x, "y": y, "button": "left", "clickCount": 1, "buttons": 0}); i += 1
    click(w // 2, int(h * 0.45))          # BEGIN JOURNEY
    time.sleep(2.5)
    shot(s, i, outdir + "/run.png"); i += 1
    # a click in the play area should jump (C2399e)
    click(w // 2, int(h * 0.55))
    time.sleep(0.18)
    shot(s, i, outdir + "/jump.png"); i += 1
    time.sleep(0.9)
    shot(s, i, outdir + "/landed.png"); i += 1
    print("VIEW", size); print("DONE")
main()
