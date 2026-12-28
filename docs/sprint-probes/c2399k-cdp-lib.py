import base64, hashlib, json, os, socket, struct, sys, time, urllib.request

def ws_connect(url):
    # url: ws://127.0.0.1:PORT/path
    assert url.startswith("ws://")
    rest = url[5:]
    host_port, path = rest.split("/", 1)
    path = "/" + path
    host, port = host_port.split(":")
    s = socket.create_connection((host, int(port)), timeout=30)
    key = base64.b64encode(os.urandom(16)).decode()
    req = ("GET %s HTTP/1.1\r\nHost: %s\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n"
           "Sec-WebSocket-Key: %s\r\nSec-WebSocket-Version: 13\r\n\r\n" % (path, host_port, key))
    s.sendall(req.encode())
    buf = b""
    while b"\r\n\r\n" not in buf:
        buf += s.recv(4096)
    assert b"101" in buf.split(b"\r\n")[0], buf[:200]
    return s

def send(s, obj):
    data = json.dumps(obj).encode()
    header = bytearray([0x81])
    n = len(data)
    if n < 126: header.append(0x80 | n)
    elif n < 65536: header.append(0x80 | 126); header += struct.pack(">H", n)
    else: header.append(0x80 | 127); header += struct.pack(">Q", n)
    mask = os.urandom(4)
    header += mask
    masked = bytes(b ^ mask[i % 4] for i, b in enumerate(data))
    s.sendall(bytes(header) + masked)

def recv(s, timeout=30):
    s.settimeout(timeout)
    hdr = b""
    while len(hdr) < 2:
        c = s.recv(2 - len(hdr))
        if not c: return None
        hdr += c
    ln = hdr[1] & 0x7F
    if ln == 126: ln = struct.unpack(">H", s.recv(2))[0]
    elif ln == 127: ln = struct.unpack(">Q", s.recv(8))[0]
    data = b""
    while len(data) < ln:
        chunk = s.recv(ln - len(data))
        if not chunk: break
        data += chunk
    return json.loads(data.decode())

def call(s, i, method, params=None):
    send(s, {"id": i, "method": method, "params": params or {}})
    while True:
        m = recv(s)
        if m is None: raise RuntimeError("closed")
        if m.get("id") == i: return m

def shot(s, i, path):
    r = call(s, i, "Page.captureScreenshot", {"format": "png"})
    open(path, "wb").write(base64.b64decode(r["result"]["data"]))
    print("SHOT", path, os.path.getsize(path))

def main():
    port = sys.argv[1]
    outdir = sys.argv[2]
    targets = json.load(urllib.request.urlopen("http://127.0.0.1:%s/json" % port))
    page = [t for t in targets if t.get("type") == "page"][0]
    print("TARGET", page["url"])
    s = ws_connect(page["webSocketDebuggerUrl"])
    i = 1
    call(s, i, "Page.enable"); i += 1
    time.sleep(float(sys.argv[3]))
    shot(s, i, outdir + "/before.png"); i += 1
    # read the viewport size
    r = call(s, i, "Runtime.evaluate", {"expression": "JSON.stringify({w:window.innerWidth,h:window.innerHeight})", "returnByValue": True}); i += 1
    size = json.loads(r["result"]["result"]["value"])
    cx, cy = size["w"] // 2, int(size["h"] * 0.45)
    print("VIEW", size, "click", cx, cy)
    for t, typ in [("mousePressed", "mousePressed"), ("mouseReleased", "mouseReleased")]:
        call(s, i, "Input.dispatchMouseEvent", {"type": t, "x": cx, "y": cy, "button": "left", "clickCount": 1, "buttons": 1 if t == "mousePressed" else 0}); i += 1
    time.sleep(0.22)
    shot(s, i, outdir + "/after.png"); i += 1
    print("DONE")

main()
