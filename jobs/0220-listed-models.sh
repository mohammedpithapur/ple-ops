# timeout: 600
# Which LISTED competition models does our NVIDIA key serve? One tiny call each (no task data); never prints the key.
export NVIDIA_API_KEY=$(grep '^NVIDIA_API_KEY=' ~/secrets/local.env | head -1 | cut -d= -f2-)
python3 - <<'PY'
import json, os, time, urllib.request, urllib.error
K = os.environ["NVIDIA_API_KEY"]; B = "https://integrate.api.nvidia.com/v1"
req = urllib.request.Request(B + "/models", headers={"Authorization": f"Bearer {K}"})
ids = [m["id"] for m in json.load(urllib.request.urlopen(req, timeout=60))["data"]]
want = [i for i in ids if any(w in i.lower() for w in ("gpt-oss", "glm", "gemma-4", "gemma4", "llama-4-maverick", "maverick"))]
print("candidates:", want)
for m in want:
    body = {"model": m, "messages": [{"role": "user", "content": "Reply with the single word: ready"}], "max_tokens": 200}
    r = urllib.request.Request(B + "/chat/completions", json.dumps(body).encode(), {"Content-Type": "application/json", "Authorization": f"Bearer {K}"})
    t = time.time()
    try:
        out = json.load(urllib.request.urlopen(r, timeout=120))
        msg = out["choices"][0]["message"]; txt = (msg.get("content") or msg.get("reasoning_content") or "")[:40]
        print(f"OK   {m:55s} {time.time()-t:5.1f}s {txt!r}")
    except urllib.error.HTTPError as e:
        print(f"HTTP {e.code} {m:50s} {e.read().decode()[:120]!r}")
    except Exception as e:
        print(f"ERR  {m:55s} {type(e).__name__}")
PY
