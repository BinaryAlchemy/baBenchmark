max=$((500*1024*1024)); sum=0; n=1
push() {
  git commit -qm "Upload Teil $n" && git push origin HEAD:main || exit 1
  n=$((n+1)); sum=0
}
while IFS= read -r -d '' f <&3; do
  s=$(stat -c %s -- "$f" 2>/dev/null || echo 0)
  if (( sum > 0 && sum + s > max )); then push; fi
  git add -A -- "$f"
  sum=$((sum + s))
done 3< <(git ls-files -z -m -o -d --exclude-standard | sort -zu)
git diff --cached --quiet || push

