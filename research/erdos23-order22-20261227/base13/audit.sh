set -eu
for i in {0..9}; do
 ./audited < parts/$i.g6 > parts/$i.checked 2> parts/$i.alog &
 pid[$i]=$!
done
for i in {0..9};do wait "${pid[$i]}";done
cat parts/*.checked|LC_ALL=C sort > checkedleft
wc -l checkedleft
