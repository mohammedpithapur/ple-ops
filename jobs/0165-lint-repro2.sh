# timeout: 120
cd /tmp && rm -rf lintrep && mkdir lintrep && cd lintrep
Z=$(find /home/ple/ple/runs/full2/artifacts/frame-extension-method -name submission.zip | head -1); python3 -c "import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extract(\"constraint_register.csv\", \".\")" $Z
head -3 constraint_register.csv | cut -c1-200; file constraint_register.csv
python3 - <<'PY'
import re,sys
sys.path.insert(0,'/home/ple/ple-flood'); src=open('/home/ple/ple-flood/harness.py').read()
lint=src.split('REGISTER_LINT = r"""',1)[1].split('"""',1)[0]
open('lint.py','w').write(lint)
PY
python3 lint.py '["/tmp/lintrep/constraint_register.csv"]' | cut -c1-600
