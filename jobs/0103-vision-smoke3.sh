# timeout: 120
# Does the dev model accept an image (OpenAI image_url format)? One tiny call, no secrets printed.
set -a; source ~/secrets/local.env; set +a; export K=${MODEL_API_KEY%%,*}
python3 - <<'PY'
import base64, json, os, struct, zlib, urllib.request
w, h = 64, 32
raw = b"".join(b"\x00" + b"".join(bytes((255, 0, 0)) if x < 32 else bytes((0, 0, 255)) for x in range(w)) for y in range(h))
def ch(k, d): return struct.pack(">I", len(d)) + k + d + struct.pack(">I", zlib.crc32(k + d) & 0xffffffff)
png = b"\x89PNG\r\n\x1a\n" + ch(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0)) + ch(b"IDAT", zlib.compress(raw)) + ch(b"IEND", b"")
url = "data:image/png;base64," + base64.b64encode(png).decode()
body = {"model": "nvidia/nemotron-3.5-super-vl-120b-a12b", "max_tokens": 3000,
        "messages": [{"role": "user", "content": [{"type": "text", "text": "What two colours are in this image, left and right? Answer in five words."},
                                                  {"type": "image_url", "image_url": {"url": url}}]}]}
req = urllib.request.Request("https://integrate.api.nvidia.com/v1/chat/completions", json.dumps(body).encode(),
                             {"Authorization": "Bearer " + os.environ["K"], "Content-Type": "application/json"})
try:
    d = json.load(urllib.request.urlopen(req, timeout=90)); m=d["choices"][0]["message"]; print("VISION:", m.get("content"), "| reasoning:", str(m.get("reasoning_content") or m.get("reasoning") or "")[-300:], "| finish:", d["choices"][0].get("finish_reason"))
except Exception as e:
    print("VISION ERROR:", str(e)[:300], getattr(e, "read", lambda: b"")()[:300])
PY
