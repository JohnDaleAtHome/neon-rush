import base64, json, os, sys, time, urllib.request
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
    click(w // 2, int(h * 0.45))
    time.sleep(2.0)
    shot(s, i, outdir + "/pre.png"); i += 1
    print("FREEZE start")
    m = call(s, i, "Page.setWebLifecycleState", {"state": "frozen"}); i += 1
    print("FREEZE resp", json.dumps(m.get("result", m.get("error"))))
    time.sleep(60)
    m = call(s, i, "Page.setWebLifecycleState", {"state": "active"}); i += 1
    print("THAW resp", json.dumps(m.get("result", m.get("error"))))
    time.sleep(0.5)
    shot(s, i, outdir + "/post.png"); i += 1
    print("DONE")
main()
