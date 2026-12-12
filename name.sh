set -e
unset GITHUB_TOKEN
gh auth status >/dev/null 2>&1 || gh auth login -h github.com -p https -w
gh auth setup-git
U=divinemarieparedes
D=$(mktemp -d)
gh repo clone $U/curriculum-vitae "$D" -- -q
cd "$D"
sed -i "s|<h3>Hi, I'm Divine Marie</h3>|<h3>Hi, I'm Divine Marie D. Paredes</h3>|" index.html
sed -i 's|href="style.css[^"]*"|href="style.css?v=2"|' index.html
grep -q 'name-fix' style.css || cat >> style.css <<'CSS'

/* name-fix */
h1 .l:nth-child(2){background:none!important;animation:none!important}
.view h1 .l:nth-child(2) span{background:linear-gradient(90deg,#38bdf8,#fff,#ffb3d1,#fff,#38bdf8) 0 0/200%;-webkit-background-clip:text;background-clip:text;color:transparent}
.view.active h1 .l:nth-child(2) span{animation:up 1s cubic-bezier(.2,.8,.2,1) .15s both,sh 4s linear infinite}
CSS
git config user.name $U
git config user.email $U@users.noreply.github.com
git commit -qam "Show full name" || true
git push -q
echo "DONE. Wait 2 minutes, then press Ctrl+Shift+R on your CV page."
