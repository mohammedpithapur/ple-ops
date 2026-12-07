# timeout: 1500
# waits up to 20 min for GEMINI_API_KEY in ~/secrets/local.env, then one tiny call (no task data); never prints the key
for i in $(seq 1 120); do grep -q '^GEMINI_API_KEY=' ~/secrets/local.env && break; sleep 10; done
grep -q '^GEMINI_API_KEY=' ~/secrets/local.env || { echo "no key after 20 min"; exit 0; }
export GEMINI_API_KEY=$(grep '^GEMINI_API_KEY=' ~/secrets/local.env | tail -1 | cut -d= -f2-)
echo "key length ${#GEMINI_API_KEY}"
python3 - <<'PY'
import json, os, time, urllib.request, urllib.error
K = os.environ["GEMINI_API_KEY"]
def call(url, body, hdr):
    req = urllib.request.Request(url, json.dumps(body).encode(), {"Content-Type": "application/json", **hdr})
    t = time.time()
    try:
        r = json.load(urllib.request.urlopen(req, timeout=120)); return "OK", round(time.time()-t, 1), r
    except urllib.error.HTTPError as e:
        return f"HTTP {e.code}", round(time.time()-t, 1), e.read().decode()[:400]
    except Exception as e:
        return type(e).__name__, round(time.time()-t, 1), str(e)[:300]
# list models (names only)
try:
    req = urllib.request.Request("https://generativelanguage.googleapis.com/v1beta/models?pageSize=200", headers={"x-goog-api-key": K})
    ms = [m["name"] for m in json.load(urllib.request.urlopen(req, timeout=60)).get("models", [])]
    print("flash/pro models:", [m for m in ms if "flash" in m or "pro" in m][:30])
except Exception as e:
    print("list failed", type(e).__name__, str(e)[:200])
for model in ("gemini-3.8-flash",):
    s, dt, r = call("https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
                    {"model": model, "messages": [{"role": "user", "content": "Reply with the single word: ready"}], "max_tokens": 20},
                    {"Authorization": f"Bearer {K}"})
    out = r["choices"][0]["message"]["content"] if s == "OK" else r
    print(f"openai-compatible {model}: {s} in {dt}s -> {str(out)[:300]}")
    if s == "OK": print("usage", r.get("usage"))
PY
