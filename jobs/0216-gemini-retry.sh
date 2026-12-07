# timeout: 1500
# one tiny call (no task data) to gemini-3.8-flash, retried; never prints the key
export GEMINI_API_KEY=$(grep '^GEMINI_API_KEY=' ~/secrets/local.env | tail -1 | cut -d= -f2-)
python3 - <<'PY'
import json, os, time, urllib.request, urllib.error
K = os.environ["GEMINI_API_KEY"]
req = urllib.request.Request("https://generativelanguage.googleapis.com/v1beta/models?pageSize=300", headers={"x-goog-api-key": K})
ms = [m["name"] for m in json.load(urllib.request.urlopen(req, timeout=60)).get("models", [])]
print("3.x models:", [m for m in ms if "gemini-3" in m or "gemini-4" in m])
for attempt in range(12):
    body = {"model": "gemini-3.8-flash", "messages": [{"role": "user", "content": "Reply with the single word: ready"}]}
    r = urllib.request.Request("https://generativelanguage.googleapis.com/v1beta/openai/chat/completions", json.dumps(body).encode(),
                               {"Content-Type": "application/json", "Authorization": f"Bearer {K}"})
    t = time.time()
    try:
        out = json.load(urllib.request.urlopen(r, timeout=120))
        print(f"attempt {attempt}: OK in {time.time()-t:.1f}s ->", out["choices"][0]["message"]["content"][:80], "| usage", out.get("usage")); break
    except urllib.error.HTTPError as e:
        print(f"attempt {attempt}: HTTP {e.code}", e.read().decode()[:200].replace("\n", " "))
    time.sleep(90)
PY
