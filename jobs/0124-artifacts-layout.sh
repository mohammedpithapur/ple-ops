# timeout: 120
cd ~/ple; grep -n -i "artifacts" eval/run.py | head -25
B=/home/ple/ple/runs/verify-gated-engineer-20261205-041408; find $B/artifacts -maxdepth 4 | head -12
find /home/ple/ple/runs/all29 -maxdepth 3 -type d | head -12
C=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/frame-extension-method/environment/filesystem; find $C -maxdepth 3 | head -15
