# timeout: 200
# conventions only (which pairs the clash gate excuses, which elements it checks); never read truth.json
F=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing/tests/evaluator/frontier_eval/dc_model/dcgrade/score.py
sed -n '60,80p;279,290p;683,830p' $F | cut -c1-160
python3 -c "import ifcopenshell; print('host ifcopenshell', ifcopenshell.version)" 2>&1 | tail -1
