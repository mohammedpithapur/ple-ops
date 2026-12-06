# timeout: 120
for r in full2 lad-glm53 lad-step5; do z=$(ls /home/ple/ple/runs/$r/attempt*/jobs/*/heat*/artifacts/filesystem/*/output/submission.zip 2>/dev/null | head -1); [ -z "$z" ] && z=$(find /home/ple/ple/runs/$r -path '*heat*' -name submission.zip | head -1); echo "== $r $z"; python3 -c "
import zipfile,sys; z=zipfile.ZipFile(sys.argv[1]); [print('  ',i.filename,i.file_size) for i in z.infolist()]" $z 2>&1 | head -14; done
d=$(ls -d /home/ple/ple/runs/lad-glm53/attempt*/jobs/*/heat*/ | head -1); tail -c 2500 $d/verifier/test-stdout.txt | tail -25 | cut -c1-220
