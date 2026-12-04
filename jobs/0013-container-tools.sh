# timeout: 180
# What a task container offers (for writers, recalculation, limits). Read-only.
C=$(docker ps --format '{{.Names}}' | grep env-main | head -1); echo "container: $C"
docker exec $C sh -c 'which soffice libreoffice localc python3 pdftotext 2>&1; python3 --version;
python3 - <<PY
import importlib
for m in ["openpyxl","pandas","numpy","scipy","ezdxf","ifcopenshell","reportlab","fpdf","matplotlib","docx","pdfplumber","pycel","formulas","shapely","sympy"]:
    try:
        mod = importlib.import_module(m); print(m, getattr(mod, "__version__", "ok"))
    except Exception as e:
        print(m, "MISSING")
PY
nproc; free -m | head -2; cat /sys/fs/cgroup/memory.max 2>/dev/null; cat /sys/fs/cgroup/cpu.max 2>/dev/null'
