#!/usr/bin/env bash
# Creates 3 public repos, pushes the files, turns on GitHub Pages, checks the live links.
set -euo pipefail
CV="${CV:-portfolio}"
U="$(gh api user -q .login)"
UL="${U,,}"
W="$(mktemp -d)"
mkdir -p "$W/portfolio" "$W/calculator" "$W/rock-paper-scissors"
cat > "$W/portfolio/README.md" <<'END_OF_FILE'
# Divine Marie D. Paredes — Portfolio

Personal portfolio of Divine Marie D. Paredes, BSIT student from Ozamis City. Built with HTML, CSS, JavaScript and Three.js (3D scene).

**Live site:** https://__USER__.github.io/__CV__/

## Projects
Each project is hosted in its own repository and linked from the Works section:

| Project | Live | Code |
|---|---|---|
| Calculator | https://__USER__.github.io/calculator/ | https://github.com/__USER__/calculator |
| Rock Paper Scissors | https://__USER__.github.io/rock-paper-scissors/ | https://github.com/__USER__/rock-paper-scissors |
END_OF_FILE
cat > "$W/portfolio/index.html" <<'END_OF_FILE'
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>Divine Marie D. Paredes | Portfolio</title>
<meta name="claude:search" content="Real-time 3D WebGL portfolio of Divine Marie D. Paredes, a BSIT student from Ozamis City. Dark blue scene with a realistic laptop, framed portrait, floating skill cubes, graduation cap, target and globe; the camera flies to each section.">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<link rel="icon" href="data:,"><link rel="stylesheet" href="style.css"></head><body>
<canvas id="gl"></canvas><div id="inkbg"><i></i><i></i><i></i><i></i></div><div id="grain"></div><div id="scrim"></div><div id="bfs"><i style="--w:110px;--o:.2;--d:19s;--f:1.7s;left:6%;top:64%"></i><i style="--w:130px;--o:.14;--d:25s;--f:2s;right:6%;top:30%"></i></div>
<img id="photo" alt="Divine Marie D. Paredes" src="data:image/jpeg;base64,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" style="display:none">
<div id="cnt"><b id="cn">01</b><span>/ 07</span><em id="cname">Home</em></div><canvas id="sw"></canvas><svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs><linearGradient id="cbg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ffc2dc"/><stop offset="1" stop-color="#38bdf8"/></linearGradient><linearGradient id="cbg2" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#bfe9ff"/><stop offset="1" stop-color="#ff9ec7"/></linearGradient></defs></svg><div id="fl"></div><canvas id="tr"></canvas>
<nav id="nav"><span id="pill"></span>
 <a href="#home" class="on">Home</a><a href="#about">About</a><a href="#skills">Skills</a><a href="#education">Education</a><a href="#goal">Goal</a><a href="#works">Works</a><a href="#contact">Contact</a>
</nav>
<main>
<section class="view active" id="home">
 <span class="hello st" style="--i:0"><b></b>Ready to learn, ready to grow</span>
 <h1 class="st" style="--i:1"><span class="l"><span>Divine Marie</span></span><span class="l"><span>D. Paredes</span></span></h1>
 <div class="role st" style="--i:2"><b id="typed"></b></div>
 <p class="lead st" style="--i:3">A BSIT student from Ozamis City who turns curiosity into skills, and skills into a future in technology.</p>
 <div class="btns st" style="--i:4"><button class="btn f" data-go="about">Explore my story</button><button class="btn" data-go="contact">Say hello</button></div>
</section>
<section class="view" id="about">
 <div class="lbl st">About me</div><h2 class="st" style="--i:1">The person <span class="sky">behind the screen</span></h2>
 <div class="g t3 st" style="--i:2"><img class="av" id="av" alt="Divine Marie D. Paredes"><h3>Hi, I'm Divine Marie</h3><p>I'm a Bachelor of Science in Information Technology student who loves solving problems, learning new technologies and working with others. My goal is to apply what I learn and grow in the world of IT.</p></div>
 <div class="row st" style="--i:3"><div class="g t3"><div class="big" id="age" data-n="19">0</div><small>years old</small></div><div class="g t3"><h3>January 5, 2007</h3><small>Birthday</small></div></div>
 <div class="row st" style="--i:4;margin-top:14px"><div class="g t3"><h3>BS Information Technology</h3><small>Course</small></div><div class="g t3"><h3>Ozamis City</h3><small>Molicay, Misamis Occidental, 7200</small></div></div>
<div class="g t3 st" style="--i:5;margin-top:14px"><dl><dt>Nationality</dt><dd>Filipino</dd><dt>Gender</dt><dd>Female</dd><dt>Marital status</dt><dd>Single</dd><dt>Place of birth</dt><dd>P-5 Molicay, Ozamis City, Misamis Occidental</dd></dl></div>
</section>
<section class="view" id="skills">
 <div class="lbl st">Skills</div><h2 class="st" style="--i:1">Skills &amp; <span class="sky">Technologies</span></h2>
 <p class="sub st" style="--i:2">Tap a card to flip it, tap again to flip it back.</p>
 <div class="chips st" style="--i:3"><button class="chip on" data-f="all">All</button><button class="chip" data-f="t">Technical</button><button class="chip" data-f="s">Personal</button></div>
 <div class="sg">
  <div class="fc st" style="--i:4" data-c="t"><div class="fi"><div class="face"><span class="e" data-i="computer"></span><h3>Computer Operations</h3></div><div class="face bk">Basic computer operations and productivity tools</div></div></div>
  <div class="fc st" style="--i:5" data-c="t"><div class="fi"><div class="face"><span class="e" data-i="bulb"></span><h3>Problem Solving</h3></div><div class="face bk">Problem solving and logical thinking</div></div></div>
  <div class="fc st" style="--i:6" data-c="s"><div class="fi"><div class="face"><span class="e" data-i="book"></span><h3>Fast Learner</h3></div><div class="face bk">Willingness to learn and adapt to new technologies</div></div></div>
  <div class="fc st" style="--i:7" data-c="s"><div class="fi"><div class="face"><span class="e" data-i="team"></span><h3>Teamwork</h3></div><div class="face bk">Communication and team collaboration</div></div></div>
  <div class="fc st" style="--i:8" data-c="s"><div class="fi"><div class="face"><span class="e" data-i="clock"></span><h3>Time Management</h3></div><div class="face bk">Organizational and time management skills</div></div></div>
 </div>
</section>
<section class="view" id="education">
 <div class="lbl st">Education</div><h2 class="st" style="--i:1">My <span class="sky">journey</span></h2>
 <div class="stp st" style="--i:2"><span><i></i>Primary</span><span><i></i>Junior High</span><span><i></i>Senior High</span><span class="cur"><i></i>College</span></div>
 <div class="tl st" style="--i:3">
  <div class="g t3 ed cur" style="--n:0"><b class="dot"></b><span class="yr">2025 – 2029</span><div class="et"><span class="ei" data-i="cap"></span><div><h3>Bachelor of Science in Information Technology</h3><p>University of Northwestern Mindanao (UNM), Labuyo, Tangub City</p><span class="tg">Currently taking</span></div></div></div>
  <div class="g t3 ed" style="--n:1"><b class="dot"></b><span class="yr">2023 – 2025</span><div class="et"><span class="ei" data-i="book"></span><div><h3>Senior High School</h3><p>Labo National High School (LNHS)</p></div></div></div>
  <div class="g t3 ed" style="--n:2"><b class="dot"></b><span class="yr">2019 – 2023</span><div class="et"><span class="ei" data-i="book"></span><div><h3>Junior High School</h3><p>Labo National High School (LNHS)</p></div></div></div>
  <div class="g t3 ed" style="--n:3"><b class="dot"></b><span class="yr">2013 – 2019</span><div class="et"><span class="ei" data-i="book"></span><div><h3>Primary</h3><p>Domingo A. Barloa Integrated School (DABIS), Molicay, Ozamis City</p></div></div></div>
 </div>
</section>
<section class="view" id="goal">
 <div class="lbl st">Goal</div><h2 class="st" style="--i:1">Career <span class="sky">objective</span></h2>
 <div class="g t3 st" style="--i:2"><p class="q" id="q">To secure a position where I can apply my knowledge, develop new skills, and contribute to the success of an organization while gaining valuable professional experience in the field of Information Technology.</p></div>
</section>
<section class="view" id="works">
 <div class="lbl st">Portfolio</div><h2 class="st" style="--i:1">Selected <span class="sky">works</span></h2>
 <p class="sub st" style="--i:2">Tap a project to open the live site.</p>
 <div class="pjs">
 <div class="pjw st" style="--i:3">
 <a class="g t3 pj" style="--c1:#8b7cf6;--c2:#38bdf8" href="https://__USER__.github.io/calculator/" aria-label="Open Calculator live site">
  <div class="pv"><span class="no">01</span><div class="mc"><div class="ms"><small id="mh"></small><b id="md">0</b></div><div class="kk" id="kk"></div></div></div>
  <div class="pt"><div><h3>Calculator</h3></div><span class="go" data-i="arrow"></span></div></a>
 <a class="src" href="https://github.com/__USER__/calculator">Source code on GitHub</a>
 </div>
 <div class="pjw st" style="--i:4">
 <a class="g t3 pj" style="--c1:#ff9ec7;--c2:#7dd3fc" href="https://__USER__.github.io/rock-paper-scissors/" aria-label="Open Rock Paper Scissors live site">
  <div class="pv"><span class="no">02</span><div class="mr"><div class="mt"><i><b>3</b>Wins</i><i><b>1</b>Draws</i><i><b>2</b>Losses</i></div>
   <div class="ma"><div class="mcd"><span class="fa">?</span><span class="fb" id="e1">✊</span></div><em>VS</em><div class="mcd"><span class="fa">?</span><span class="fb" id="e2">✌️</span></div></div>
   <div class="mb"><u>✊</u><u>✋</u><u>✌️</u></div></div></div>
  <div class="pt"><div><h3>Rock Paper Scissors</h3></div><span class="go" data-i="arrow"></span></div></a>
 <a class="src" href="https://github.com/__USER__/rock-paper-scissors">Source code on GitHub</a>
 </div>
 </div>
</section>
<section class="view" id="contact">
 <div class="lbl st">Contact</div><h2 class="st" style="--i:1">Let's <span class="sky">connect</span></h2>
 <div class="g t3 st" style="--i:2"><dl><dt>Email</dt><dd><a href="mailto:divinemarieparedes@gmail.com">divinemarieparedes@gmail.com</a></dd><dt>Phone</dt><dd><a href="tel:+63813593323">+63813593323</a></dd><dt>Address</dt><dd>Molicay, Ozamis City, Misamis Occidental, 7200</dd></dl></div>
 <div class="g st" style="--i:3"><form id="f"><input id="n" placeholder="Your name" required><input id="e" type="email" placeholder="Your email" required><textarea id="m" rows="3" placeholder="Your message" required></textarea><button class="btn f" type="submit">Send message</button></form></div>
</section>
</main>
<footer>© 2026 Divine Marie D. Paredes</footer>
<script defer src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
<script defer src="theme.js"></script>
<script defer src="script.js"></script></body></html>
END_OF_FILE
cat > "$W/portfolio/script.js" <<'END_OF_FILE'
const ICON={"computer": "M5 4h14a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2zM8 20h8M12 16v4", "bulb": "M9 18h6M10 21h4M12 3a6 6 0 0 0-4 10.5c.7.7 1 1.5 1 2.5h6c0-1 .3-1.8 1-2.5A6 6 0 0 0 12 3z", "book": "M2 5c3-1 6-1 10 1 4-2 7-2 10-1v14c-3-1-6-1-10 1-4-2-7-2-10-1zM12 6v14", "team": "M9 5a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM17 6.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5zM3 20c0-3.5 3-6 6-6s6 2.5 6 6zM15.5 14.2c3 0 5.5 1.8 5.5 5", "clock": "M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 7v5l3 2", "rock": "M6 15c-1-3 0-7 4-8 3-1 7 0 8 3 1 3 0 6-3 7-3 1-8 1-9-2zM9 11l2 2 3-3", "paper": "M7 3h7l4 4v14H7zM14 3v4h4M10 12h5M10 16h5", "scissors": "M6 3a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM6 15a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM8.2 8.2 20 19M8.2 15.8 20 5", "arrow": "M7 17 17 7M8 7h9v9", "cap": "M2 9l10-5 10 5-10 5zM6 11.5V16c0 1.5 3 3 6 3s6-1.5 6-3v-4.5M22 9v6", "award": "M12 14a6 6 0 1 0 0-12 6 6 0 0 0 0 12zM8.5 13 7 22l5-3 5 3-1.5-9", "pin": "M12 21s7-6.2 7-11a7 7 0 1 0-14 0c0 4.8 7 11 7 11zM12 12a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5z", "calendar": "M4 6h16v14H4zM4 10h16M8 3v4M16 3v4", "volume": "M4 9v6h4l5 4V5L8 9zM16.5 8.5a5 5 0 0 1 0 7M19 6a8.5 8.5 0 0 1 0 12", "mute": "M4 9v6h4l5 4V5L8 9zM17 9l5 6M22 9l-5 6"};const svg=n=>`<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="${ICON[n]}"/></svg>`;
const $=s=>document.querySelector(s),$$=s=>[...document.querySelectorAll(s)];
$("#av").src=$("#photo").src;$$("[data-i]").forEach(e=>e.innerHTML=svg(e.dataset.i));
const ids=$$(".view").map(v=>v.id),links=$$("nav a"),pill=$("#pill");
let cur="home",busy=false,station=0;
function mv(){const a=$("nav a.on");pill.style.left=a.offsetLeft+"px";pill.style.width=a.offsetWidth+"px"}
function enter(id){
 if(id==="about"){const c=$("#age");let i=0;const s=setInterval(()=>{c.textContent=++i;if(i>=+c.dataset.n)clearInterval(s)},60)}
 $$("#"+id+" .lbl,#"+id+" h3").forEach(e=>scr(e));
 if(id==="goal")$$("#q span").forEach((w,i)=>{w.classList.remove("on");setTimeout(()=>w.classList.add("on"),500+i*65)})}
function go(id){
 if(!ids.includes(id)||id===cur||busy)return;busy=true;
 const a=$("#"+cur),b=$("#"+id);a.classList.remove("active");a.classList.add("leave");
 links.forEach(l=>l.classList.toggle("on",l.getAttribute("href")==="#"+id));mv();station=ids.indexOf(id);window.__kick=3;{const f=$("#fl");f.classList.remove("on");void f.offsetWidth;f.classList.add("on")}swarm();cnt(id);SND.play("whoosh");setTimeout(()=>SND.play("chime"),300);
 setTimeout(()=>{a.classList.remove("leave");scrollTo(0,0);b.classList.add("active");cur=id;busy=false;enter(id)},380);
 history.replaceState(null,"","#"+id)}
links.forEach(l=>l.addEventListener("click",e=>{e.preventDefault();go(l.getAttribute("href").slice(1))}));
$$("[data-go]").forEach(b=>b.onclick=()=>go(b.dataset.go));
addEventListener("resize",mv);
addEventListener("load",()=>{mv();const h=location.hash.slice(1);if(h&&h!=="home")go(h)});
const q=$("#q");q.innerHTML=q.textContent.split(" ").map(w=>"<span"+(["knowledge","skills","organization","Information","Technology."].includes(w)?' class="k"':"")+">"+w+"</span>").join(" ");
addEventListener("pointerdown",e=>{const d=document.createElement("div");d.className="ck";d.style.left=e.clientX+"px";d.style.top=e.clientY+"px";document.body.appendChild(d);setTimeout(()=>d.remove(),700);SND.play("click")});
$$(".btn,.go,.chip").forEach(b=>{b.addEventListener("pointermove",e=>{const r=b.getBoundingClientRect();b.style.transform=`translate(${(e.clientX-r.left-r.width/2)*.25}px,${(e.clientY-r.top-r.height/2)*.35}px)`});b.addEventListener("pointerleave",()=>b.style.transform="")});
$$(".lead,.sub").forEach(p=>{p.innerHTML=p.textContent.split(" ").map((w,i)=>`<span class="ww" style="--k:${i}">${w}</span>`).join(" ")});
const sw=$("#sw"),sx=sw.getContext("2d");let sB=[],sRun=false;const noMo=matchMedia("(prefers-reduced-motion: reduce)").matches;
const swSize=()=>{sw.width=innerWidth;sw.height=innerHeight};swSize();addEventListener("resize",swSize);
const BC=v=>window.THEME?THEME.c(v,"bf"):v;
function bfly2(x,y,s,fl,rot,al,ink){sx.save();sx.translate(x,y);sx.rotate(rot);sx.globalAlpha=al;
 for(const m of[1,-1]){sx.save();sx.scale(m*Math.max(.15,Math.abs(Math.cos(fl))),1);
  const g=sx.createRadialGradient(0,0,0,0,0,s);if(ink){g.addColorStop(0,BC("#12306b"));g.addColorStop(1,BC("#020a1c"))}else{g.addColorStop(0,BC("#bfe9ff"));g.addColorStop(1,BC("#0369a1"))}
  sx.fillStyle=g;sx.strokeStyle=ink?BC("#38bdf8"):"#fff";sx.lineWidth=1.2;
  sx.beginPath();sx.moveTo(0,0);sx.bezierCurveTo(s*.1,-s*.9,s,-s,s,-s*.4);sx.bezierCurveTo(s*.9,-s*.05,s*.4,0,0,0);sx.fill();sx.stroke();
  sx.beginPath();sx.moveTo(0,0);sx.bezierCurveTo(s*.5,s*.05,s*.95,s*.35,s*.7,s*.8);sx.bezierCurveTo(s*.4,s*.95,0,s*.6,0,0);sx.fill();sx.stroke();sx.restore()}
 sx.restore()}
function swarm(){return;const n=innerWidth<820?4:6;for(let i=0;i<n;i++)sB.push({x:-40-Math.random()*220,y:innerHeight*(.35+Math.random()*.65),vx:3+Math.random()*3.5,vy:-(.8+Math.random()*1.8),ph:Math.random()*6,s:10+Math.random()*16,ink:i%3===0,l:0,fl:Math.random()*6});if(!sRun){sRun=true;requestAnimationFrame(swTick)}}
function swTick(){sx.clearRect(0,0,sw.width,sw.height);sB=sB.filter(b=>b.x<innerWidth+60&&b.y>-60);
 sB.forEach(b=>{b.l+=.016;b.fl+=.5;b.x+=b.vx;b.y+=b.vy+Math.sin(b.l*5+b.ph)*1.4;bfly2(b.x,b.y,b.s,b.fl,Math.atan2(b.vx,-b.vy),Math.min(1,b.l*3),b.ink)});
 if(sB.length)requestAnimationFrame(swTick);else sRun=false}
function cnt(id){const c=$("#cn");c.textContent=String(ids.indexOf(id)+1).padStart(2,"0");scr($("#cname"),id[0].toUpperCase()+id.slice(1));c.classList.remove("pk");void c.offsetWidth;c.classList.add("pk")}
$$(".g>p:not(.q)").forEach(p=>{p.innerHTML=p.textContent.split(" ").map((w,i)=>`<span class="wr" style="--k:${i}">${w}</span>`).join(" ")});
function scr(el,txt){if(noMo)return;const full=txt||(el.dataset.o=el.dataset.o||el.textContent),ch="01<>/{}#$%";let f=0;clearInterval(el._s);el._s=setInterval(()=>{f++;const k=Math.floor(f/1.4);el.textContent=full.split("").map((c,i)=>c===" "||i<k?c:ch[Math.floor(Math.random()*ch.length)]).join("");if(k>=full.length){clearInterval(el._s);el.textContent=full}},35)}
const SND=(()=>{let ac,mg,on=true;const init=()=>{if(ac){if(ac.state==="suspended")ac.resume();return}try{ac=new(window.AudioContext||window.webkitAudioContext)();mg=ac.createGain();mg.gain.value=.55;mg.connect(ac.destination)}catch(e){}};
const T=(f,t=0,d=.15,ty="sine",v=.15,f2)=>{if(!ac||!on)return;const o=ac.createOscillator(),g=ac.createGain(),s=ac.currentTime+t;o.type=ty;o.frequency.setValueAtTime(f,s);if(f2)o.frequency.exponentialRampToValueAtTime(f2,s+d);g.gain.setValueAtTime(0,s);g.gain.linearRampToValueAtTime(v,s+.008);g.gain.exponentialRampToValueAtTime(.0001,s+d);o.connect(g);g.connect(mg);o.start(s);o.stop(s+d+.05)};
const N=(t=0,d=.3,f0=800,f1=3000,v=.12,q=2)=>{if(!ac||!on)return;const n=Math.floor(ac.sampleRate*d),b=ac.createBuffer(1,n,ac.sampleRate),a=b.getChannelData(0);for(let i=0;i<n;i++)a[i]=Math.random()*2-1;const s=ac.createBufferSource();s.buffer=b;const bp=ac.createBiquadFilter();bp.type="bandpass";bp.Q.value=q;const s0=ac.currentTime+t;bp.frequency.setValueAtTime(f0,s0);bp.frequency.exponentialRampToValueAtTime(f1,s0+d);const g=ac.createGain();g.gain.setValueAtTime(0,s0);g.gain.linearRampToValueAtTime(v,s0+d*.3);g.gain.exponentialRampToValueAtTime(.0001,s0+d);s.connect(bp);bp.connect(g);g.connect(mg);s.start(s0)};
const S={click:()=>{T(880,0,.09,"sine",.12,1320);T(1320,.05,.1,"sine",.08)},hover:()=>T(1500,0,.04,"sine",.035),
whoosh:()=>N(0,.55,300,2600,.16,1.2),chime:()=>[1046,1318,1568,2093].forEach((f,i)=>{T(f,i*.07,.5,"triangle",.09);T(f*2,i*.07,.3,"sine",.03)}),
heart:()=>{T(110,0,.18,"sine",.35,55);T(100,.17,.22,"sine",.3,50)},flutter:()=>{for(let i=0;i<5;i++)N(i*.07,.08,2500,3500,.07,3)},
flip:()=>{N(0,.16,600,2200,.1,1);T(700,0,.08,"sine",.06,1000)},
bell:(i=0)=>{const f=[523,587,659,784,880,1047,1175][i%7];T(f,0,.9,"sine",.15);T(f*2.4,0,.5,"sine",.05);T(f*3,0,.3,"sine",.03)},
win:()=>[523,659,784,1046,1318].forEach((f,i)=>T(f,i*.09,.45,"triangle",.14)),lose:()=>{T(330,0,.25,"sawtooth",.07,220);T(247,.22,.35,"sawtooth",.06,165)},
draw:()=>{T(523,0,.18,"sine",.1);T(523,.2,.18,"sine",.1)},tick:h=>T(h?1100:700,0,.1,"square",.05),key:(i=0)=>T(600+i*40,0,.07,"triangle",.1,900)};
return{init,play:(n,a)=>{init();S[n]&&S[n](a)}}})();
["pointerdown","keydown","touchstart"].forEach(ev=>addEventListener(ev,()=>SND.init(),{passive:true}));
let lastH=null;document.addEventListener("pointerover",e=>{const t=e.target.closest&&e.target.closest("a,button,.fc,.chip,.pj");if(t&&t!==lastH)SND.play("hover");lastH=t||null});
const roles=["BSIT Student","Aspiring IT Professional","Quick Learner"];let ri=0,ci=0,d=false;
(function t(){const w=roles[ri];$("#typed").textContent=w.slice(0,ci);
 if(!d&&ci===w.length){d=true;return setTimeout(t,1400)}
 if(d&&ci===0){d=false;ri=(ri+1)%roles.length}
 ci+=d?-1:1;setTimeout(t,d?35:85)})();
$$(".t3").forEach(t=>{t.addEventListener("pointermove",e=>{const r=t.getBoundingClientRect(),x=(e.clientX-r.left)/r.width,y=(e.clientY-r.top)/r.height;
 t.style.setProperty("--ry",(x-.5)*5+"deg");t.style.setProperty("--rx",(.5-y)*5+"deg");t.style.setProperty("--x",x*100+"%");t.style.setProperty("--y",y*100+"%")});
 t.addEventListener("pointerleave",()=>{t.style.setProperty("--rx","0deg");t.style.setProperty("--ry","0deg")})});
$$("h2").forEach(e=>{let j=0;(function sp(n){[...n.childNodes].forEach(c=>{if(c.nodeType===3){const f=document.createDocumentFragment();c.textContent.split(/(\s+)/).forEach(w=>{if(!w)return;if(/^\s+$/.test(w))f.append(w);else{const s=document.createElement("span");s.className="w";s.style.setProperty("--j",j++);s.textContent=w;f.append(s)}});c.replaceWith(f)}else sp(c)})})(e)});

{const lay=["C f","± f","% f","÷ o","7","8","9","× o","4","5","6","− o","1","2","3","+ o","0 w",". ","= e"];
 $("#kk").innerHTML=lay.map(l=>{const[a,c]=l.split(" ");return`<i class="${c||""}" data-k="${a}">${a}</i>`}).join("");
 const seq=[["","7","7"],["","78","7"],["78 ×","78","×"],["78 ×","6","6"],["78 × 6","468","="]];let si=0;
 setInterval(()=>{const s=seq[si++%seq.length];$("#mh").textContent=s[0];$("#md").textContent=s[1];const b=$("#kk").querySelector(`[data-k="${s[2]}"]`);if(b){b.classList.remove("hit");void b.offsetWidth;b.classList.add("hit")}},900);
 const em=["✊","✋","✌️"];["#e1","#e2"].forEach(i=>{const e=$(i);e.parentElement.addEventListener("animationiteration",()=>{e.textContent=em[Math.floor(Math.random()*3)]})})}
$$(".fc").forEach(c=>{c.tabIndex=0;c.setAttribute("role","button");c.onclick=()=>{SND.play("flip");c.classList.toggle("flip")};c.onkeydown=e=>{if(e.key==="Enter"||e.key===" "){e.preventDefault();c.click()}}});
$$(".chip").forEach(c=>c.onclick=()=>{$$(".chip").forEach(x=>x.classList.toggle("on",x===c));$$("h2").forEach(e=>{let j=0;(function sp(n){[...n.childNodes].forEach(c=>{if(c.nodeType===3){const f=document.createDocumentFragment();c.textContent.split(/(\s+)/).forEach(w=>{if(!w)return;if(/^\s+$/.test(w))f.append(w);else{const s=document.createElement("span");s.className="w";s.style.setProperty("--j",j++);s.textContent=w;f.append(s)}});c.replaceWith(f)}else sp(c)})})(e)});
$$(".fc").forEach(s=>s.classList.toggle("hide",c.dataset.f!=="all"&&s.dataset.c!==c.dataset.f))});
$("#f").onsubmit=ev=>{ev.preventDefault();location.href="mailto:divinemarieparedes@gmail.com?subject="+encodeURIComponent("Portfolio message from "+$("#n").value)+"&body="+encodeURIComponent($("#m").value+"\n\n— "+$("#n").value+" ("+$("#e").value+")")};

/* ============ REAL 3D SCENE ============ */
(function(){
/* The 3D scene can lose its WebGL context (GPU reset, driver hiccup, too much GPU load,
   switching tabs). When that happens the browser blanks the canvas and the 3D objects vanish.
   We rebuild the whole scene on a fresh canvas instead of leaving it empty. */
let gen=0,tries=0,waiting=false;
function fallback(){gen++;document.body.style.background="radial-gradient(circle at 70% 30%,#0b2a5c,#030a1c)";const c=$("#gl");if(c)c.style.display="none"}
function restart(){
 if(waiting)return;
 if(document.hidden){waiting=true;document.addEventListener("visibilitychange",function v(){if(document.hidden)return;document.removeEventListener("visibilitychange",v);waiting=false;restart()});return}
 if(tries>=6)return fallback();
 const old=$("#gl"),nc=document.createElement("canvas");nc.id="gl";old.replaceWith(nc);boot()}
function boot(){
tries++;const ME=++gen,live=()=>ME===gen;
try{
if(!window.THREE)throw "no-three";
const cv=$("#gl"),R=new THREE.WebGLRenderer({canvas:cv,antialias:true,powerPreference:"high-performance"});
cv.addEventListener("webglcontextlost",e=>{e.preventDefault();if(!live())return;gen++;setTimeout(restart,500)},false);
setTimeout(()=>{if(live())tries=0},20000); // stayed healthy for 20s: reset the retry budget
R.setPixelRatio(1);R.shadowMap.enabled=false;R.shadowMap.type=THREE.PCFSoftShadowMap;
R.toneMapping=THREE.ACESFilmicToneMapping;R.toneMappingExposure=1.15;R.outputEncoding=THREE.sRGBEncoding;
const S=new THREE.Scene();S.background=new THREE.Color(0x030a1c);S.fog=new THREE.FogExp2(0x030a1c,.04);
const cam=new THREE.PerspectiveCamera(42,1,.1,300);
const cvs=(w,h,f)=>{const c=document.createElement("canvas");c.width=w;c.height=h;f(c.getContext("2d"),w,h);const t=new THREE.CanvasTexture(c);t.encoding=THREE.sRGBEncoding;t.anisotropy=8;return t};
// environment for realistic reflections
const env=cvs(512,256,(g,w,h)=>{const gr=g.createLinearGradient(0,0,0,h);gr.addColorStop(0,"#0b2a5c");gr.addColorStop(.5,"#0f4c96");gr.addColorStop(1,"#020814");g.fillStyle=gr;g.fillRect(0,0,w,h);
 g.fillStyle="#9bd4f5";[[90,60,70,30],[300,50,120,20],[430,90,50,40]].forEach(a=>{g.filter="blur(8px)";g.fillRect(...a)})});
env.mapping=THREE.EquirectangularReflectionMapping;
const pm=new THREE.PMREMGenerator(R);S.environment=pm.fromEquirectangular(env).texture;
// lights
S.add(new THREE.HemisphereLight(0x7dd3fc,0x020814,.35));
const key=new THREE.DirectionalLight(0xffffff,1.3);key.castShadow=true;key.shadow.mapSize.set(1024,1024);
Object.assign(key.shadow.camera,{left:-9,right:9,top:9,bottom:-9,near:1,far:40});key.shadow.bias=-.0004;S.add(key,key.target);
const rim=new THREE.PointLight(0x38bdf8,20,30);S.add(rim);
// floor
const floor=new THREE.Mesh(new THREE.PlaneGeometry(900,80),new THREE.MeshStandardMaterial({color:0x04122b,metalness:.5,roughness:.4}));
floor.rotation.x=-Math.PI/2;floor.receiveShadow=true;S.add(floor);
const grid=new THREE.GridHelper(900,450,0x38bdf8,0x0e4a80);grid.position.y=.01;grid.material.transparent=true;grid.material.opacity=.14;S.add(grid);
const M=(c,m=.9,r=.25,e)=>new THREE.MeshStandardMaterial({color:c,metalness:m,roughness:r,emissive:e||0,envMapIntensity:.7});
const sh=o=>{o.traverse(x=>{if(x.isMesh){x.castShadow=true;x.receiveShadow=true}});return o};
const X=i=>i*14;const st=[];for(let i=0;i<7;i++){const g=new THREE.Group();g.position.x=X(i);S.add(g);st.push(g)}
const SCRN=(()=>{const c=document.createElement("canvas");c.width=760;c.height=480;const x=c.getContext("2d"),tex=new THREE.CanvasTexture(c);tex.encoding=THREE.sRGBEncoding;
const L=["const portfolio = {","  name: 'Divine Marie D. Paredes',","  course: 'BS Information Technology',","  location: 'Ozamis City',","  goal: 'learn, build, grow',","};","portfolio.start();"],tot=L.join("").length;
return{tex,draw(t){const g=x.createLinearGradient(0,0,760,480);g.addColorStop(0,"#1a0f4a");g.addColorStop(.55,"#0a3a8a");g.addColorStop(1,"#0ea5e9");x.fillStyle=g;x.fillRect(0,0,760,480);
x.fillStyle="rgba(255,255,255,.08)";x.fillRect(0,0,760,40);["#fb7185","#fbbf24","#34d399"].forEach((cl,i)=>{x.fillStyle=cl;x.beginPath();x.arc(24+i*24,20,7,0,7);x.fill()});
x.font="24px monospace";const n=Math.floor(t*16)%(tot+34);let k=0,cx=30,cy=90;
L.forEach((ln,i)=>{const ty=Math.max(0,Math.min(ln.length,n-k));k+=ln.length;x.fillStyle=i%2?"#cfe9ff":"#7dd3fc";x.fillText(ln.slice(0,ty),30,90+i*40);if(ty>0&&ty<=ln.length){cx=30+ty*14.4;cy=90+i*40}});
if(Math.floor(t*2.5)%2){x.fillStyle="#38bdf8";x.fillRect(cx+2,cy-20,12,26)}
x.fillStyle="rgba(125,211,252,.07)";x.fillRect(0,(t*120)%480,760,8);tex.needsUpdate=true}}})();
// ===== REALISTIC OBJECTS =====
const rr=(w,h,r)=>{const s=new THREE.Shape(),x=-w/2,y=-h/2;s.moveTo(x+r,y);s.lineTo(x+w-r,y);s.quadraticCurveTo(x+w,y,x+w,y+r);s.lineTo(x+w,y+h-r);s.quadraticCurveTo(x+w,y+h,x+w-r,y+h);s.lineTo(x+r,y+h);s.quadraticCurveTo(x,y+h,x,y+h-r);s.lineTo(x,y+r);s.quadraticCurveTo(x,y,x+r,y);return s};
const rbox=(w,h,d,r,b)=>{const g=new THREE.ExtrudeGeometry(rr(w-2*b,h-2*b,Math.max(r-b,.001)),{depth:d-2*b,bevelEnabled:true,bevelThickness:b,bevelSize:b,bevelSegments:4,curveSegments:10});g.translate(0,0,-(d-2*b)/2);return g};
const alu=(c=0xaeb9ca,r=.3)=>new THREE.MeshStandardMaterial({color:c,metalness:1,roughness:r});
const blk=(c=0x070c1a,r=.55)=>new THREE.MeshStandardMaterial({color:c,metalness:.2,roughness:r});
const cyl=(a,b,l,m,seg=32)=>new THREE.Mesh(new THREE.CylinderGeometry(a,b,l,seg),m);
// 0 LAPTOP
{const g=st[0],L=new THREE.Group();
 const bg=rbox(4,2.7,.16,.12,.04);bg.rotateX(-Math.PI/2);const base=new THREE.Mesh(bg,alu());base.position.y=.08;L.add(base);
 const well=new THREE.Mesh(new THREE.PlaneGeometry(3.6,1.55),blk(0x060b18,.7));well.rotation.x=-Math.PI/2;well.position.set(0,.166,-.28);L.add(well);
 const gl=new THREE.Mesh(new THREE.PlaneGeometry(3.5,1.45),new THREE.MeshBasicMaterial({color:0x38bdf8,transparent:true,opacity:.3}));gl.rotation.x=-Math.PI/2;gl.position.set(0,.17,-.28);L.add(gl);
 const keys=new THREE.InstancedMesh(new THREE.BoxGeometry(.21,.05,.2),new THREE.MeshStandardMaterial({color:0x111c36,roughness:.45,metalness:.3}),70),mt=new THREE.Matrix4();
 let n=0;for(let a=0;a<5;a++)for(let k=0;k<14;k++){mt.setPosition(-1.69+k*.26,.2,-.88+a*.25);keys.setMatrixAt(n++,mt)}L.add(keys);
 const tpd=new THREE.Mesh(rbox(1.3,.75,.02,.06,.008),alu(0xc7d3e4,.2));tpd.geometry.rotateX(-Math.PI/2);tpd.position.set(0,.17,.95);L.add(tpd);
 [[-1.8,-1.15],[1.8,-1.15],[-1.8,1.15],[1.8,1.15]].forEach(p=>{const f=cyl(.08,.08,.04,blk(0x05070f,.9),12);f.position.set(p[0],-.01,p[1]);L.add(f)});
 const lid=new THREE.Group();lid.position.set(0,.17,-1.34);
 const back=new THREE.Mesh(rbox(4,2.6,.1,.12,.04),alu());back.position.y=1.3;lid.add(back);
 const bez=new THREE.Mesh(rbox(3.9,2.5,.03,.1,.012),blk(0x03050c,.25));bez.position.set(0,1.3,.062);lid.add(bez);
 const scr=new THREE.Mesh(new THREE.PlaneGeometry(3.7,2.28),new THREE.MeshBasicMaterial({map:SCRN.tex}));scr.position.set(0,1.3,.082);lid.add(scr);
 const logo=new THREE.Mesh(new THREE.CircleGeometry(.17,32),new THREE.MeshBasicMaterial({color:0xff9ec7,side:THREE.DoubleSide}));logo.position.set(0,1.3,-.056);logo.rotation.y=Math.PI;lid.add(logo);
 const hg=cyl(.06,.06,3.4,alu(0x6b7a91,.4),16);hg.rotation.z=Math.PI/2;lid.add(hg);
 lid.rotation.x=-.28;L.add(lid);
 const lg=new THREE.PointLight(0x7dd3fc,8,9);lg.position.set(0,1.6,1.6);L.add(lg);
 L.position.y=.3;g.add(sh(L));g.userData.f=t=>{if((SCRN.n=(SCRN.n||0)+1)%3===0)SCRN.draw(t);L.position.y=.3+Math.sin(t)*.05;L.rotation.y=Math.sin(t*.5)*.1-.3;gl.material.color.setHSL((t*.06)%1,.85,.7)}}
// 1 FRAMED PORTRAIT
{const g=st[1],F=new THREE.Group();
 const fs=rr(3,3.6,.12);fs.holes.push(rr(2.5,3.1,.06));
 const fg=new THREE.ExtrudeGeometry(fs,{depth:.18,bevelEnabled:true,bevelThickness:.04,bevelSize:.04,bevelSegments:3,curveSegments:10});fg.translate(0,0,-.09);
 F.add(new THREE.Mesh(fg,new THREE.MeshStandardMaterial({color:0xe0a0b8,metalness:.95,roughness:.22})));
 const mat=new THREE.Mesh(new THREE.PlaneGeometry(2.62,3.22),new THREE.MeshStandardMaterial({color:0xdfe9f5,roughness:.9}));mat.position.z=-.03;F.add(mat);
 const tx=new THREE.Texture($("#photo"));tx.encoding=THREE.sRGBEncoding;tx.repeat.set(.8125,1);tx.offset.set(.09375,0);if($("#photo").complete)tx.needsUpdate=true;else $("#photo").addEventListener("load",()=>tx.needsUpdate=true);
 const ph=new THREE.Mesh(new THREE.PlaneGeometry(2.3,2.83),new THREE.MeshBasicMaterial({map:tx}));ph.position.z=.005;F.add(ph);
 const gls=new THREE.Mesh(new THREE.PlaneGeometry(2.5,3.1),new THREE.MeshPhysicalMaterial({color:0xffffff,metalness:0,roughness:0,transparent:true,opacity:.1,clearcoat:1,depthWrite:false}));gls.position.z=.05;F.add(gls);
 [-1,1].forEach(s=>{const lg=new THREE.Mesh(new THREE.BoxGeometry(.09,3.5,.09),alu(0xc79ab8,.3));lg.position.set(s*1.0,-.15,-.58);lg.rotation.x=.3;F.add(lg)});
 F.position.y=2.25;g.add(sh(F));
 const pl=cyl(.95,1.15,.2,alu(0x8b6fb0,.3),64);pl.position.y=.26;pl.receiveShadow=true;g.add(pl);
 g.userData.f=t=>{F.position.y=2.25+Math.sin(t*.8)*.04}}
// 2 SKILL CUBES (glass acrylic around glowing icon cubes)
{const g=st[2],R2=new THREE.Group();const it=[["computer","Computer"],["bulb","Logic"],["book","Learner"],["team","Teamwork"],["clock","Time"]];
 const PC=[["#0b3a7a","#0ea5e9"],["#8a1c5a","#ff7ab0"],["#3b2a8a","#a78bfa"],["#0f6b55","#5eead4"],["#9a4a14","#fdba74"]];
 const cubes=it.map((s,ci)=>{const t=cvs(256,256,(c,w,h)=>{const gr=c.createLinearGradient(0,0,w,h);gr.addColorStop(0,PC[ci][0]);gr.addColorStop(1,PC[ci][1]);c.fillStyle=gr;c.fillRect(0,0,w,h);c.strokeStyle="#7dd3fc";c.lineWidth=6;c.strokeRect(10,10,w-20,h-20);
   c.save();c.translate(64,28);c.scale(5.5,5.5);c.lineWidth=1.5;c.lineCap="round";c.lineJoin="round";c.strokeStyle="#cfeeff";c.stroke(new Path2D(ICON[s[0]]));c.restore();c.fillStyle="#fff";c.font="bold 34px sans-serif";c.textAlign="center";c.fillText(s[1],128,222)});
  const G=new THREE.Group();G.add(new THREE.Mesh(new THREE.BoxGeometry(1.25,1.25,1.25),new THREE.MeshStandardMaterial({map:t,emissive:0x0a2a5a,emissiveMap:t,emissiveIntensity:.7,roughness:.4})));
  G.add(new THREE.Mesh(rbox(1.55,1.55,1.55,.2,.07),new THREE.MeshPhysicalMaterial({color:[0xa8dcff,0xffc2dc,0xd9ccff,0xb8f5e6,0xffd8b0][ci],metalness:.1,roughness:.04,clearcoat:1,transparent:true,opacity:.2,envMapIntensity:1.6,depthWrite:false})));
  R2.add(G);return G});
 R2.position.y=2.1;g.add(sh(R2));
 g.userData.f=t=>{R2.rotation.y=t*.25;cubes.forEach((m,i)=>{const a=i/5*Math.PI*2;m.position.set(Math.cos(a)*2.9,Math.sin(t+i)*.2,Math.sin(a)*2.9);m.rotation.y=-t*.25+Math.sin(t*.7+i)*.3;m.rotation.x=Math.sin(t*.5+i)*.12})}}
// 3 GRADUATION CAP
{const g=st[3],C=new THREE.Group(),cloth=new THREE.MeshStandardMaterial({color:0x0a1a3a,roughness:.88,metalness:0});
 const bd=new THREE.Mesh(rbox(3.3,3.3,.1,.05,.02),cloth);bd.geometry.rotateX(-Math.PI/2);bd.position.y=.45;C.add(bd);
 const cr=cyl(1,1.12,.85,cloth,48);cr.position.y=-.02;C.add(cr);
 const rim=new THREE.Mesh(new THREE.TorusGeometry(1.12,.05,12,64),cloth);rim.rotation.x=Math.PI/2;rim.position.y=-.44;C.add(rim);
 const bt=new THREE.Mesh(new THREE.SphereGeometry(.11,24,24),alu(0xf5c97a,.25));bt.position.y=.52;C.add(bt);
 const silk=new THREE.MeshStandardMaterial({color:0xff7fb2,roughness:.35,metalness:.1});
 const cord=new THREE.Mesh(new THREE.TubeGeometry(new THREE.CatmullRomCurve3([new THREE.Vector3(0,.55,0),new THREE.Vector3(.5,.58,.5),new THREE.Vector3(1.1,.53,1.1),new THREE.Vector3(1.55,.2,1.55),new THREE.Vector3(1.6,-.25,1.6)]),30,.028,8),silk);C.add(cord);
 const tas=new THREE.Group();tas.position.set(1.6,-.25,1.6);
 const cap=cyl(.07,.1,.16,alu(0xf5c97a,.25),16);tas.add(cap);
 for(let i=0;i<28;i++){const a=i/28*6.283,s=cyl(.008,.008,.62,silk,5);s.position.set(Math.cos(a)*.06,-.38,Math.sin(a)*.06);s.rotation.set(Math.sin(a)*.06,0,-Math.cos(a)*.06);tas.add(s)}
 C.add(tas);C.position.y=2.2;C.rotation.y=.6;g.add(sh(C));
 g.userData.f=t=>{C.rotation.y=.6+t*.35;C.position.y=2.2+Math.sin(t)*.12;C.rotation.z=Math.sin(t*.7)*.06;tas.rotation.z=Math.sin(t*2)*.08}}
// 4 ARCHERY TARGET
{const g=st[4],T=new THREE.Group();
 const straw=cyl(2.05,2.05,.35,new THREE.MeshStandardMaterial({color:0x4a4030,roughness:1}),64);straw.rotation.x=Math.PI/2;T.add(straw);
 [[1.9,0xf1f6ff],[1.5,0xff9ec7],[1.1,0xc4b5fd],[.7,0x38bdf8],[.32,0xffffff]].forEach(([r,c],i)=>{const d=cyl(r,r,.04,new THREE.MeshStandardMaterial({color:c,roughness:.7,metalness:.05}),64);d.rotation.x=Math.PI/2;d.position.z=.19+i*.012;T.add(d)});
 const rm=new THREE.Mesh(new THREE.TorusGeometry(2.05,.07,12,80),alu(0x1b3f73,.35));rm.position.z=.0;T.add(rm);
 const arrow=new THREE.Group(),shaft=cyl(.028,.028,3.1,alu(0xdbeafe,.25),10);shaft.rotation.x=Math.PI/2;shaft.position.z=1.6;arrow.add(shaft);
 const tip=new THREE.Mesh(new THREE.ConeGeometry(.06,.25,12),alu(0xcbd5e1,.2));tip.rotation.x=-Math.PI/2;tip.position.z=.07;arrow.add(tip);
 for(let i=0;i<3;i++){const v=new THREE.Mesh(new THREE.PlaneGeometry(.5,.18),new THREE.MeshStandardMaterial({color:i?0xf1f6ff:0xff9ec7,side:THREE.DoubleSide,roughness:.6}));v.position.z=2.95;v.rotation.z=i*Math.PI*2/3;v.geometry.translate(0,.09,0);v.rotation.y=Math.PI/2;arrow.add(v)}
 arrow.position.set(.28,.22,.22);arrow.rotation.set(-.1,.3,0);T.add(arrow);
 for(let i=0;i<3;i++){const a=i/3*6.283+Math.PI/2,l=cyl(.06,.06,4,alu(0x24457a,.4),10);l.position.set(Math.cos(a)*.9,-1.0,-.9);l.rotation.set(.0,0,Math.cos(a)*.18);l.rotation.x=-.25;T.add(l)}
 T.position.y=2.6;g.add(sh(T));
 g.userData.f=t=>{T.rotation.y=Math.sin(t*.5)*.35;T.position.y=2.6+Math.sin(t*.9)*.06;arrow.rotation.z=Math.sin(t*13)*.01*Math.max(0,1-((t%5)/1.2))}}
// 5 WORKS (pedestal for the glowing butterfly)
{const g=st[5],p1=cyl(1.5,1.7,.3,alu(0x0c2a5c,.25),64),p2=cyl(1.1,1.3,.3,alu(0x8b6fb0,.2),64);p1.position.y=.3;p2.position.y=.6;g.add(sh(p1),sh(p2))}
// 6 GLOBE
{const g=st[6],B=new THREE.Group(),Rd=1.6;
 const ball=new THREE.Mesh(new THREE.SphereGeometry(Rd,64,64),new THREE.MeshPhysicalMaterial({color:0x2a3f9e,metalness:.2,roughness:.22,clearcoat:1,clearcoatRoughness:.08,envMapIntensity:1.1}));
 const p=[];for(let la=-60;la<=60;la+=30){const y=Math.sin(la*Math.PI/180)*Rd*1.003,r=Math.cos(la*Math.PI/180)*Rd*1.003;for(let i=0;i<64;i++){const a=i/64*6.2832,b=(i+1)/64*6.2832;p.push(new THREE.Vector3(Math.cos(a)*r,y,Math.sin(a)*r),new THREE.Vector3(Math.cos(b)*r,y,Math.sin(b)*r))}}
 for(let lo=0;lo<180;lo+=30){const c=lo*Math.PI/180;for(let i=0;i<64;i++){const a=i/64*6.2832,b=(i+1)/64*6.2832,f=t=>new THREE.Vector3(Math.cos(t)*Rd*1.003*Math.cos(c),Math.sin(t)*Rd*1.003,Math.cos(t)*Rd*1.003*Math.sin(c));p.push(f(a),f(b))}}
 const grat=new THREE.LineSegments(new THREE.BufferGeometry().setFromPoints(p),new THREE.LineBasicMaterial({color:0xc4b5fd,transparent:true,opacity:.55}));
 const globe=new THREE.Group();globe.add(ball,grat);
 const pin=new THREE.Group(),pm=new THREE.MeshStandardMaterial({color:0xff5a6a,roughness:.3,metalness:.3,emissive:0x400008});
 const pc=new THREE.Mesh(new THREE.ConeGeometry(.1,.4,16),pm);pc.rotation.x=Math.PI;pc.position.y=.2;const ph=new THREE.Mesh(new THREE.SphereGeometry(.13,20,20),pm);ph.position.y=.46;pin.add(pc,ph);
 pin.position.set(0,Rd*.8,Rd*.6);pin.rotation.x=.64;globe.add(pin);
 const stand=new THREE.Group();const arc=new THREE.Mesh(new THREE.TorusGeometry(Rd+.25,.055,16,80,Math.PI),alu(0xe9b4c8,.28));arc.rotation.z=Math.PI/2;
 const stem=cyl(.07,.07,1.1,alu(0xe9b4c8,.3),16);stem.position.y=-Rd-.5;const foot=cyl(.9,1.05,.14,alu(0x7a4f8a,.28),48);foot.position.y=-Rd-1.05;
 stand.add(arc,stem,foot);
 B.add(stand,globe);B.rotation.z=.2;B.position.y=2.95;g.add(sh(B));
 g.userData.f=t=>{globe.rotation.y=t*.3;B.position.y=2.95+Math.sin(t)*.06}}
// contact shadows
{const k=document.createElement("canvas");k.width=k.height=128;const x=k.getContext("2d"),gr=x.createRadialGradient(64,64,0,64,64,64);gr.addColorStop(0,"rgba(0,0,0,.75)");gr.addColorStop(1,"rgba(0,0,0,0)");x.fillStyle=gr;x.fillRect(0,0,128,128);const bt=new THREE.CanvasTexture(k);
 st.forEach(g=>{const b=new THREE.Mesh(new THREE.PlaneGeometry(4.6,4.6),new THREE.MeshBasicMaterial({map:bt,transparent:true,depthWrite:false,opacity:.55}));b.rotation.x=-Math.PI/2;b.position.y=.19;g.add(b)})}
// particles
{const n=140,p=new Float32Array(n*3);for(let i=0;i<n;i++){p[i*3]=Math.random()*100-8;p[i*3+1]=Math.random()*9;p[i*3+2]=Math.random()*24-12}
 const gm=new THREE.BufferGeometry();gm.setAttribute("position",new THREE.BufferAttribute(p,3));
 S.add(new THREE.Points(gm,new THREE.PointsMaterial({color:0x7dd3fc,size:.05,transparent:true,opacity:.4,depthWrite:false})))}
// ===== FX =====
const gt=c=>{const k=document.createElement("canvas");k.width=k.height=128;const x=k.getContext("2d"),g=x.createRadialGradient(64,64,0,64,64,64);g.addColorStop(0,"rgba(255,255,255,1)");g.addColorStop(.25,c);g.addColorStop(1,"rgba(0,0,0,0)");x.fillStyle=g;x.fillRect(0,0,128,128);return new THREE.CanvasTexture(k)};
const glowT=gt("rgba(56,189,248,.55)"),dotT=gt("rgba(125,211,252,.9)");
const spr=(t,s,o)=>{const m=new THREE.Sprite(new THREE.SpriteMaterial({map:t,blending:THREE.AdditiveBlending,transparent:true,depthWrite:false,opacity:o}));m.scale.set(s,s,1);return m};
const PAL=[0x7dd3fc,0xff9ec7,0xc4b5fd,0x86efac,0xfdba74,0x7dd3fc,0xff9ec7],rgba=(c,a)=>`rgba(${c>>16&255},${c>>8&255},${c&255},${a})`,GT=PAL.map(c=>gt(rgba(c,.55)));
const halos=[],waves=[];
st.forEach((g,gi)=>{
 const pd=new THREE.Mesh(new THREE.CylinderGeometry(3.5,3.7,.16,64),M(0x08224a,.6,.4));pd.position.y=.08;pd.receiveShadow=true;g.add(pd);
 const rg=new THREE.Mesh(new THREE.TorusGeometry(3.5,.05,12,96),new THREE.MeshBasicMaterial({color:PAL[gi]}));rg.rotation.x=Math.PI/2;rg.position.y=.17;g.add(rg);
 const fl=spr(GT[gi],9,.3);fl.position.y=.3;g.add(fl);
 const hl=spr(GT[gi],6,.22);hl.position.y=2.3;g.add(hl);halos.push(hl)});
const N2=90,sp=new Float32Array(N2*3);for(let i=0;i<N2;i++){sp[i*3]=Math.random()*96-6;sp[i*3+1]=Math.random()*7;sp[i*3+2]=Math.random()*16-8}
const sg=new THREE.BufferGeometry();sg.setAttribute("position",new THREE.BufferAttribute(sp,3));
S.add(new THREE.Points(sg,new THREE.PointsMaterial({map:dotT,size:.35,transparent:true,blending:THREE.AdditiveBlending,depthWrite:false,opacity:.9})));
const stars=[0,1].map(()=>{const m=new THREE.Mesh(new THREE.PlaneGeometry(3,.05),new THREE.MeshBasicMaterial({color:0xbfe9ff,transparent:true,opacity:0,blending:THREE.AdditiveBlending,depthWrite:false}));m.userData={t:Math.random()*4};S.add(m);return m});
const mlight=new THREE.PointLight(0x7dd3fc,5,10);S.add(mlight);let popT=-9;
const WGEO=[],BODY=[];
const mkWing=ty=>{const G=new THREE.Group(),ink=ty===1,bl=ty===2;
 const up=new THREE.Shape();up.moveTo(0,.02);up.bezierCurveTo(.07,.5,.7,.62,1.18,.44);up.bezierCurveTo(1.2,.18,.8,.06,.3,0);up.lineTo(0,.02);
 const lo=new THREE.Shape();lo.moveTo(0,-.02);lo.bezierCurveTo(.33,-.01,.82,-.1,.97,-.36);lo.bezierCurveTo(.9,-.58,.4,-.6,.06,-.22);lo.lineTo(0,-.02);
 const H0=ink?0x12306b:bl?0xfff0f7:0xbfe9ff,H1=ink?0x06173a:bl?0xff9ec7:0x38bdf8,H2=ink?0x020a1c:bl?0x5bb8f0:0x04427a,c0=new THREE.Color(H0),c1=new THREE.Color(H1),c2=new THREE.Color(H2),rim=ink?0x7dd3fc:0xffffff;
 [up,lo].forEach(sh=>{const geo=new THREE.ShapeGeometry(sh,18),p=geo.attributes.position,col=new Float32Array(p.count*3),tmp=new THREE.Color();
  for(let i=0;i<p.count;i++){const d=Math.min(1,Math.hypot(p.getX(i),p.getY(i))/1.2);if(d<.5)tmp.copy(c0).lerp(c1,d*2);else tmp.copy(c1).lerp(c2,(d-.5)*2);col[i*3]=tmp.r;col[i*3+1]=tmp.g;col[i*3+2]=tmp.b}
  geo.setAttribute("color",new THREE.BufferAttribute(col,3));WGEO.push({geo,H:[H0,H1,H2]});
  G.add(new THREE.Mesh(geo,new THREE.MeshBasicMaterial({vertexColors:true,side:THREE.DoubleSide})));
  const pts=sh.getPoints(24).map(v=>new THREE.Vector3(v.x,v.y,.006));G.add(new THREE.LineLoop(new THREE.BufferGeometry().setFromPoints(pts),new THREE.LineBasicMaterial({color:rim})))});
 [[.9,.38],[1.02,.3],[.82,-.34],[.62,-.4]].forEach(([x,y])=>{const d=new THREE.Mesh(new THREE.CircleGeometry(.04,10),new THREE.MeshBasicMaterial({color:rim,side:THREE.DoubleSide}));d.position.set(x,y,.008);G.add(d)});
 return G};
const WG=[mkWing(0),mkWing(1),mkWing(2)];
const bf=(ty,s)=>{const g=new THREE.Group(),wr=WG[ty].clone(),wl=WG[ty].clone();wl.scale.x=-1;const bc=ty===1?0x7dd3fc:ty===2?0xff7fb2:0x04122e;
 const bd=new THREE.Mesh(new THREE.CylinderGeometry(.03,.05,.55,8),new THREE.MeshBasicMaterial({color:bc}));BODY.push({m:bd.material,h:bc});
 const an=new THREE.LineSegments(new THREE.BufferGeometry().setFromPoints([new THREE.Vector3(0,.27,0),new THREE.Vector3(-.2,.62,.02),new THREE.Vector3(0,.27,0),new THREE.Vector3(.2,.62,.02)]),new THREE.LineBasicMaterial({color:bc}));BODY.push({m:an.material,h:bc});
 const gl=spr(GT[ty===2?1:ty===1?2:0],3.6,.5);g.add(wr,wl,bd,an,gl);g.scale.setScalar(s);g.userData={wr,wl,gl};return g};
const flies=[];const addF=(i,ty,s,r,y,sp,ph)=>{const g=bf(ty,s);st[i].add(g);flies.push({g,r,y,sp,ph})};
st.forEach((_,i)=>addF(i,[0,2,1,2,0,2,1][i],.75,3.3,2.8,i%2?.5:-.5,i));
addF(0,2,1.5,2.1,3.2,.3,0);addF(5,2,2.4,0,3.3,.25,0);
const pk=new THREE.PointLight(0xff9ec7,6,16);S.add(pk);
// colour customizer: recolour 3D butterflies + accent lights/grid when the theme changes
function recolor(){if(!live()||!window.THEME)return;const C=(h,c)=>new THREE.Color(THEME.hex(h,c)),tmp=new THREE.Color();
 WGEO.forEach(({geo,H})=>{const c0=C(H[0],"bf"),c1=C(H[1],"bf"),c2=C(H[2],"bf"),p=geo.attributes.position,col=geo.attributes.color;
  for(let i=0;i<p.count;i++){const d=Math.min(1,Math.hypot(p.getX(i),p.getY(i))/1.2);if(d<.5)tmp.copy(c0).lerp(c1,d*2);else tmp.copy(c1).lerp(c2,(d-.5)*2);col.setXYZ(i,tmp.r,tmp.g,tmp.b)}col.needsUpdate=true});
 BODY.forEach(b=>b.m.color.set(THEME.hex(b.h,"bf")));
 {const ca=grid.geometry.attributes.color,o=grid.userData.o||(grid.userData.o=ca.array.slice()),A=new THREE.Color(THEME.hex(0x38bdf8)),B=new THREE.Color(THEME.hex(0x0e4a80));for(let i=0;i<ca.count;i++){const k=o[i*3]>.1?A:B;ca.setXYZ(i,k.r,k.g,k.b)}ca.needsUpdate=true}rim.color.set(THEME.hex(0x38bdf8));mlight.color.set(THEME.hex(0x7dd3fc));pk.color.set(THEME.hex(0xff9ec7))}
recolor();addEventListener("themechange",recolor);

R.toneMappingExposure=.95;
// camera rig
const pos=new THREE.Vector3(-6,4,12),look=new THREE.Vector3(0,1.8,0),tp=new THREE.Vector3(),tl=new THREE.Vector3();
let mx=0,my=0;addEventListener("pointermove",e=>{mx=e.clientX/innerWidth-.5;my=e.clientY/innerHeight-.5});
function size(){const w=innerWidth,h=innerHeight;R.setSize(w,h,false);cam.aspect=w/h;
 const mob=w<820;cam.fov=cam.userData.b=mob?55:42;cam.clearViewOffset();cam.setViewOffset(w,h,mob?0:-w*.2,mob?h*.2:0,w,h);cam.updateProjectionMatrix()}
size();addEventListener("resize",()=>{if(live())size()});
const rc=new THREE.Raycaster(),m2=new THREE.Vector2();
addEventListener("pointerdown",e=>{if(!live())return;if(e.target.closest&&e.target.closest("a,button,input,textarea,.fc,.chip,nav,.g"))return;
 m2.set(e.clientX/innerWidth*2-1,-(e.clientY/innerHeight)*2+1);rc.setFromCamera(m2,cam);
 const hit=rc.intersectObjects(S.children,true).find(x=>x.object.isMesh&&x.object!==floor&&x.object.material.depthWrite!==false&&x.object.material.blending!==THREE.AdditiveBlending);if(!hit)return;
 let o=hit.object;
 const F=flies.find(k=>{let p=o;while(p){if(p===k.g)return true;p=p.parent}});if(F){F.b=1;SND.play("flutter");return}
 let p=o;while(p&&!st.includes(p))p=p.parent;SND.play("bell",p?st.indexOf(p):0);window.__pop=1});
const clk=new THREE.Clock();
let last=0;function loop(now){if(!live())return;if(now-last<32){requestAnimationFrame(loop);return}last=now||0;const t=clk.getElapsedTime(),x=X(station);
 if(station===1){tp.set(x+mx*.15,2.25,8.4);tl.set(x,2.25,0)}else{tp.set(x+mx*.9,3.1-my*.5+(station===0?0:.3),station===0?8.4:9.2);tl.set(x,station===0?1.2:2.1,0)}
 pos.lerp(tp,.09);look.lerp(tl,.12);cam.position.copy(pos);cam.lookAt(look);cam.rotateZ(window.__roll||0);window.__roll*=.9;cam.fov=cam.userData.b+(window.__kick||0);window.__kick*=.92;cam.updateProjectionMatrix();
 key.position.set(look.x+5,10,7);key.target.position.set(look.x,0,0);rim.position.set(look.x-4,3,4);
 if(window.__pop){popT=t;window.__pop=0;st.forEach(g=>g.scale.setScalar(1))}
 {const x=Math.min(1,(t-popT)/1.1),e=1+2.70158*Math.pow(x-1,3)+1.70158*Math.pow(x-1,2);if(x<1)st[station].scale.setScalar(.55+.45*e)}
 flies.forEach((f,i)=>{const a=t*f.sp+f.ph,sg=f.sp>0?1:-1,fl=Math.sin(t*(11+i%4+(f.b=(f.b||0)*.96)*14)+i)*.95;f.g.userData.wr.rotation.y=fl;f.g.userData.wl.rotation.y=-fl;f.g.position.set(Math.cos(a)*f.r,f.y+Math.sin(a*2.1)*.5,Math.sin(a)*f.r*.8+1.2);f.g.rotation.set(-.7,Math.sin(a)*.5,-Math.cos(a)*.4*sg);f.g.userData.gl.material.opacity=.32+Math.sin(t*3+i)*.14});
 stars.forEach(m=>{const u=m.userData;u.t-=.016;if(u.t<0){u.t=3+Math.random()*5;u.x=look.x-10+Math.random()*10;u.y=5+Math.random()*3;u.p=0}
  if(u.p!==undefined&&u.p<1){u.p+=.02;m.position.set(u.x+u.p*14,u.y-u.p*4,-7);m.rotation.z=-.28;m.material.opacity=Math.sin(u.p*Math.PI)*.9}else m.material.opacity=0});
 mlight.position.set(look.x+mx*9,3-my*3,5);pk.position.set(look.x-5,2.5,4);
 st.forEach(g=>g.userData.f&&g.userData.f(t));
 halos.forEach((hh,i)=>hh.material.opacity=.2+Math.sin(t*1.6+i)*.06);
 for(let i=0;i<N2;i++){let y=sp[i*3+1]+.004+(i%5)*.0008;if(y>7)y=0;sp[i*3+1]=y}sg.attributes.position.needsUpdate=true;
 R.render(S,cam);requestAnimationFrame(loop)}
loop();
}catch(e){if(!live())return;if(e==="no-three")return fallback();gen++;setTimeout(restart,1500)}
}
boot();
})();
END_OF_FILE
cat > "$W/portfolio/style.css" <<'END_OF_FILE'
:root{--bg:#030a1c;--line:rgba(125,211,252,.22);--sky:#38bdf8;--sky2:#7dd3fc;--mut:#b4c7e3;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*,*::before,*::after{box-sizing:inherit}
body{margin:0;background:var(--bg);color:#fff;font-family:"Segoe UI",Roboto,system-ui,sans-serif;line-height:1.6;overflow-x:hidden;min-height:100vh}
h1,h2,h3{margin:0;line-height:1.05;font-family:"Palatino Linotype","Book Antiqua",Palatino,Georgia,serif;letter-spacing:0}
.sky{color:var(--sky)}
#gl{position:fixed;inset:0;width:100%;height:100%;z-index:-1;display:block}
nav{position:fixed;top:calc(14px + env(safe-area-inset-top,0px));left:50%;transform:translateX(-50%);z-index:50;display:flex;gap:2px;padding:6px;border-radius:50px;background:rgba(9,26,58,.6);border:1px solid var(--line);max-width:calc(100vw - 16px);box-shadow:0 10px 40px rgba(0,0,0,.5)}
nav a{position:relative;z-index:1;color:var(--mut);text-decoration:none;font-size:.85rem;padding:9px 16px;border-radius:40px;transition:color .3s;white-space:nowrap}
nav a.on,nav a:hover{color:#fff}
#pill{position:absolute;z-index:0;top:6px;bottom:6px;border-radius:40px;background:linear-gradient(135deg,#0284c7,#38bdf8);transition:left .5s cubic-bezier(.7,0,.2,1),width .5s cubic-bezier(.7,0,.2,1);box-shadow:0 0 22px rgba(56,189,248,.6)}
main{padding:0 6vw;perspective:1400px}
.av{width:110px;height:110px;border-radius:50%;object-fit:cover;object-position:50% 10%;border:3px solid var(--sky);box-shadow:0 0 30px rgba(56,189,248,.35);margin-bottom:14px;display:block}
.pj{display:block;color:#fff;text-decoration:none}
.pv{height:240px;border-radius:16px;background:radial-gradient(circle at 50% 0,#0e3270,#030a1c 75%);display:grid;place-items:center;overflow:hidden;margin-bottom:16px;border:1px solid var(--line);perspective:700px;position:relative}
.pv::after{content:"";position:absolute;inset:0;background-image:linear-gradient(rgba(56,189,248,.12) 1px,transparent 1px),linear-gradient(90deg,rgba(56,189,248,.12) 1px,transparent 1px);background-size:26px 26px;mask-image:linear-gradient(to top,#000,transparent 70%);-webkit-mask-image:linear-gradient(to top,#000,transparent 70%);pointer-events:none}
.pt{display:flex;align-items:center;gap:14px}.pt>div{flex:1}
.go{width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#0284c7,#38bdf8);color:#03122b;display:grid;place-items:center;font-size:1.4rem;box-shadow:0 4px 0 #075985;transition:transform .2s}.pj:hover .go{transform:translateY(-3px) rotate(8deg)}
.pj:hover{border-color:var(--sky)}
.mc{width:150px;padding:10px;border-radius:20px;background:linear-gradient(160deg,#10306a,#06142e);border:1px solid var(--line);box-shadow:0 24px 40px rgba(0,0,0,.6);transform:rotateX(10deg) rotateY(-16deg);animation:mfl 5s ease-in-out infinite;z-index:1}
@keyframes mfl{50%{transform:rotateX(4deg) rotateY(14deg) translateY(-6px)}}
.ms{background:#010510;border-radius:10px;padding:6px 10px;text-align:right;margin-bottom:8px;height:50px;display:flex;flex-direction:column;justify-content:flex-end;box-shadow:inset 0 3px 8px rgba(0,0,0,.6)}
.ms small{color:#7f98bd;font-size:.6rem;min-height:.9em}.ms b{font-size:1.35rem;font-weight:600;text-shadow:0 0 12px rgba(56,189,248,.6)}
.kk{display:grid;grid-template-columns:repeat(4,1fr);gap:4px}
.kk i{height:20px;border-radius:7px;background:linear-gradient(180deg,#1a4280,#12305f);box-shadow:0 2px 0 #0a1f40;display:grid;place-items:center;font:600 .6rem inherit;font-style:normal}
.kk i.o{background:linear-gradient(180deg,#0e86c9,#0369a1);box-shadow:0 2px 0 #054a73}.kk i.f{background:#2b66b8}.kk i.e{background:linear-gradient(135deg,#0284c7,#7dd3fc);color:#03122b}.kk i.w{grid-column:span 2}
.kk i.hit{animation:khit .3s}@keyframes khit{50%{transform:translateY(2px);filter:brightness(1.6)}}
.mr{width:min(300px,86%);z-index:1;transform:rotateX(8deg);animation:mfl2 5s ease-in-out infinite}
@keyframes mfl2{50%{transform:rotateX(2deg) translateY(-5px)}}
.mt{display:grid;grid-template-columns:repeat(3,1fr);gap:6px;margin-bottom:10px}
.mt i{font-style:normal;font-size:.55rem;color:var(--mut);background:#020814;border:1px solid var(--line);border-radius:10px;padding:3px}.mt b{display:block;font-size:1rem;color:var(--sky)}
.ma{display:grid;grid-template-columns:1fr auto 1fr;gap:8px;align-items:center;margin-bottom:10px;perspective:500px}
.ma em{font-style:normal;font-weight:800;color:var(--sky2);font-size:.8rem}
.mcd{position:relative;height:76px;transform-style:preserve-3d;animation:mflip 3.6s ease-in-out infinite}
.mcd:last-child{animation-delay:.25s}
.mcd span{position:absolute;inset:0;display:grid;place-items:center;border-radius:14px;backface-visibility:hidden;-webkit-backface-visibility:hidden;border:1px solid var(--line);font-size:2rem;box-shadow:0 12px 22px rgba(0,0,0,.45)}
.mcd .fa{background:repeating-linear-gradient(45deg,#0c2650,#0c2650 6px,#0f3166 6px,#0f3166 12px);color:var(--sky2);font-size:1.4rem}
.mcd .fb{background:linear-gradient(160deg,#124a96,#0a2a5c);transform:rotateY(180deg)}
@keyframes mflip{0%,30%{transform:rotateY(0)}45%,88%{transform:rotateY(180deg)}100%{transform:rotateY(360deg)}}
.mb{display:flex;gap:8px;justify-content:center}
.mb u{text-decoration:none;width:46px;height:46px;border-radius:14px;background:linear-gradient(180deg,#1a4280,#12305f);box-shadow:0 4px 0 #0a1f40;display:grid;place-items:center;font-size:1.3rem;animation:mbp 3.6s ease-in-out infinite}
.mb u:nth-child(2){animation-delay:.2s}.mb u:nth-child(3){animation-delay:.4s}
@keyframes mbp{0%,100%{transform:none}10%{transform:translateY(-5px)}20%{transform:none}}
#cur{position:fixed;left:0;top:0;width:36px;height:36px;margin:-18px 0 0 -18px;border:1.5px solid var(--sky);border-radius:50%;pointer-events:none;z-index:70;box-shadow:0 0 18px rgba(56,189,248,.5);transition:width .25s,height .25s,margin .25s,background .25s}
#cur.big{width:62px;height:62px;margin:-31px 0 0 -31px;background:rgba(56,189,248,.15)}
@media(hover:none){#cur{display:none}}
#fl{position:fixed;inset:0;z-index:45;pointer-events:none;background:linear-gradient(100deg,transparent 35%,rgba(125,211,252,.22) 50%,transparent 65%);opacity:0}
#fl.on{animation:flsh .9s ease-in-out}
@keyframes flsh{0%{opacity:1;transform:translateX(-100%)}100%{opacity:1;transform:translateX(100%)}}
.ck{position:fixed;width:12px;height:12px;margin:-6px 0 0 -6px;border:2px solid #ff9ec7;border-radius:50%;pointer-events:none;z-index:80;animation:ckr .7s ease-out forwards}
@keyframes ckr{to{transform:scale(7);opacity:0}}
@property --ang{syntax:"<angle>";initial-value:0deg;inherits:false}
.g{position:relative}
.g::after{content:"";position:absolute;inset:0;border-radius:inherit;padding:1.5px;background:conic-gradient(from var(--ang),transparent 0 72%,var(--sky) 90%,transparent 100%);-webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude;animation:ang 6s linear infinite;animation-play-state:paused;pointer-events:none;opacity:.45}
.g:hover::after{animation-play-state:running;opacity:.9}
@keyframes ang{to{--ang:360deg}}
.view.active h2 .sky .w{background:linear-gradient(90deg,#38bdf8,#fff,#ffb3d1,#fff,#38bdf8);font-style:italic;background-size:200%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:wf .9s cubic-bezier(.2,.8,.2,1) both,sh 4s linear infinite;animation-delay:calc(var(--j)*120ms + 300ms),0s}
.btn,.go,.chip{transition:transform .15s,box-shadow .3s,background .3s}
.view.active h1 .l:first-child span{background:linear-gradient(100deg,#fff 0%,#fff 42%,#ffc2dc 50%,#fff 58%,#fff 100%);background-size:250%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:up 1s cubic-bezier(.2,.8,.2,1) both,sw 5s linear 1.2s infinite,gl .9s steps(2) 1.1s}
@keyframes sw{from{background-position:150%}to{background-position:-50%}}
@keyframes gl{0%{text-shadow:3px 0 #38bdf8,-3px 0 #fff;transform:translateX(2px)}50%{text-shadow:-4px 0 #38bdf8,4px 0 #7dd3fc;transform:translateX(-3px)}100%{text-shadow:none;transform:none}}
section .role b{background:linear-gradient(90deg,#7dd3fc,#ffc2dc,#38bdf8,#ff9ec7,#7dd3fc);background-size:300%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:sh 4s linear infinite,bl 1s step-end infinite}
.ww{display:inline-block;animation:ww 4.5s ease-in-out infinite;animation-delay:calc(var(--k)*90ms)}
@keyframes ww{0%,60%,100%{color:var(--mut)}30%{color:#ffc2dc}}
dt{animation:dtp 3s ease-in-out infinite}@keyframes dtp{50%{color:#ffc2dc}}
.row .big{background:linear-gradient(90deg,#38bdf8,#fff,#38bdf8);background-size:200%;-webkit-background-clip:text;background-clip:text;color:transparent;text-shadow:none;animation:sh 3s linear infinite}
.g:hover h3,.face:not(.bk) h3{background:linear-gradient(90deg,#fff,#ffc2dc,#7dd3fc,#fff);background-size:200%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:sh 2.5s linear infinite}
dd a{background:linear-gradient(90deg,#38bdf8,#ff9ec7) no-repeat 0 100%/0 2px;transition:background-size .4s;text-decoration:none}dd a:hover{background-size:100% 2px}
.q span.k.on{animation:kg 2.5s ease-in-out infinite}@keyframes kg{50%{color:#ffd9ea}}
.view .lbl{background:linear-gradient(90deg,var(--sky),#ffb3d1,var(--sky));background-size:200%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:sh 3s linear infinite;width:max-content}
.hello{animation:neon 4s ease-in-out infinite}@keyframes neon{50%{box-shadow:0 0 22px rgba(56,189,248,.45)}}
#tr{position:fixed;inset:0;width:100%;height:100%;pointer-events:none;z-index:65}@media(hover:none){#tr{display:none}}
#inkbg,#grain{position:fixed;inset:0;z-index:-1;pointer-events:none;overflow:hidden}
#inkbg i{position:absolute;border-radius:50%;-webkit-mask-image:radial-gradient(closest-side,#000,transparent);mask-image:radial-gradient(closest-side,#000,transparent);opacity:.28}
#inkbg i:nth-child(1){width:60vmax;height:30vmax;left:-15vmax;top:-12vmax;background:#0a2a63}
#inkbg i:nth-child(2){width:50vmax;height:26vmax;right:-14vmax;top:-8vmax;background:#06214f;animation-delay:-8s}
#inkbg i:nth-child(3){width:70vmax;height:24vmax;left:10vmax;bottom:-14vmax;background:#0b3b86;animation-delay:-14s}
#inkbg i:nth-child(4){width:40vmax;height:22vmax;right:-8vmax;bottom:-6vmax;background:#b34a86;opacity:.14;animation-delay:-4s}
@keyframes ink{to{transform:translate(6vmax,3vmax) scale(1.15) rotate(8deg)}}
#grain{opacity:.035;mix-blend-mode:overlay;background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='160' height='160'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E")}
#brand{position:fixed;top:calc(16px + env(safe-area-inset-top,0px));left:22px;z-index:50;display:flex;align-items:center;gap:8px;padding:8px 16px 8px 12px;border-radius:40px;background:rgba(9,26,58,.6);border:1px solid var(--line);color:var(--sky);pointer-events:none}
#brand svg{width:22px;height:22px;animation:fw 1.3s ease-in-out infinite}#brand b{color:#fff;letter-spacing:.15em;font-size:.85rem}
@keyframes fw{50%{transform:scaleX(.55)}}
#cnt{position:fixed;right:26px;bottom:22px;z-index:40;text-align:right;pointer-events:none;line-height:1}
#cnt b{display:inline-block;font:800 4.2rem "Trebuchet MS",sans-serif;color:transparent;-webkit-text-stroke:1.5px rgba(255,158,199,.6)}
#cnt span{color:var(--mut);margin-left:6px}
#cnt em{display:block;font:normal 600 .7rem ui-monospace,Consolas,monospace;letter-spacing:.3em;text-transform:uppercase;color:#ffb3d1;margin-top:6px}
.pk{animation:pk .7s cubic-bezier(.2,.8,.2,1)}@keyframes pk{from{opacity:0;transform:translateY(24px) rotateX(-70deg)}}
#sw{position:fixed;inset:0;width:100%;height:100%;pointer-events:none;z-index:60}
@media(max-width:820px){#cnt{display:none}#brand{left:12px}}
#scrim{position:fixed;inset:0;z-index:-1;pointer-events:none;background:linear-gradient(90deg,rgba(3,10,28,.86) 0%,rgba(3,10,28,.62) 40%,rgba(3,10,28,0) 74%)}
#bfs{position:fixed;inset:0;z-index:-1;pointer-events:none;overflow:hidden}
#bfs i{position:absolute;width:var(--w);height:var(--w);opacity:var(--o);animation:bdr var(--d) ease-in-out infinite alternate}
#bfs i::before{content:"";position:absolute;inset:0;background:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='%230a2a63' stroke='%2338bdf8' stroke-opacity='.8' stroke-width='.5' stroke-linejoin='round'%3E%3Cpath d='M12 11C10 4 4 2 3 6c-1 4 3 6 6 5-3 1-5 4-4 7 1 3 5 1 7-4zM12 11c2-7 8-9 9-5 1 4-3 6-6 5 3 1 5 4 4 7-1 3-5 1-7-4zM12 7v11'/%3E%3C/svg%3E") center/contain no-repeat;animation:fw var(--f) ease-in-out infinite}
@keyframes bdr{from{transform:translate(0,0) rotate(-14deg)}to{transform:translate(9vw,-16vh) rotate(16deg)}}
#cur{border:0;box-shadow:none;width:30px;height:30px;margin:-15px 0 0 -15px;color:var(--sky);background:none}
#cur svg{width:100%;height:100%;display:block;animation:fw .5s ease-in-out infinite;filter:drop-shadow(0 0 6px rgba(56,189,248,.7))}
#cur.big{width:46px;height:46px;margin:-23px 0 0 -23px;background:none}
.lead,.sub{text-shadow:0 1px 10px rgba(0,0,0,.7)}
@media(max-width:820px){#scrim{background:linear-gradient(0deg,rgba(3,10,28,.94) 0%,rgba(3,10,28,.78) 42%,rgba(3,10,28,0) 76%)}}
.view.active h2::after{content:"";display:block;height:3px;width:0;margin-top:10px;border-radius:3px;background:linear-gradient(90deg,#ff9ec7,#38bdf8,rgba(56,189,248,0));animation:ulg 1s cubic-bezier(.2,.8,.2,1) .9s forwards}
@keyframes ulg{to{width:130px}}
.ww,.wr{display:inline-block;opacity:0}
.view.active .ww{animation:wi .6s cubic-bezier(.2,.8,.2,1) both,ww 4.5s ease-in-out infinite;animation-delay:calc(var(--k)*45ms + 450ms),calc(var(--k)*90ms + 2.2s)}
.view.active .wr{animation:wi .55s cubic-bezier(.2,.8,.2,1) both;animation-delay:calc(var(--k)*28ms + 600ms)}
@keyframes wi{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:none}}
.wr{transition:color .2s}.wr:hover{color:#ffc2dc}
.stp{position:relative;display:grid;grid-template-columns:repeat(4,1fr);margin:6px 0 26px;font-size:.68rem;letter-spacing:.1em;text-transform:uppercase;color:var(--mut);text-align:center}
.stp::before{content:"";position:absolute;left:12.5%;right:12.5%;top:7px;height:2px;background:var(--line)}
.stp::after{content:"";position:absolute;left:12.5%;top:7px;height:2px;width:0;background:var(--sky);box-shadow:0 0 10px var(--sky)}
.view.active .stp::after{animation:sf 1.6s cubic-bezier(.2,.8,.2,1) .8s forwards}@keyframes sf{to{width:75%}}
.stp span{position:relative;z-index:1}.stp i{display:block;width:14px;height:14px;border-radius:50%;background:var(--bg);border:2px solid var(--sky);margin:0 auto 8px}
.stp .cur{color:#fff}.stp .cur i{background:var(--sky);box-shadow:0 0 14px var(--sky)}
.tl{position:relative;padding-left:42px}
.tl::before{content:"";position:absolute;left:11px;top:8px;bottom:22px;width:3px;border-radius:3px;background:linear-gradient(var(--sky),rgba(56,189,248,.15));transform-origin:top;transform:scaleY(0)}
.view.active .tl::before{animation:lg 1.5s cubic-bezier(.2,.8,.2,1) .6s forwards}@keyframes lg{to{transform:scaleY(1)}}
.ed .dot{position:absolute;left:-39px;top:32px;width:16px;height:16px;border-radius:50%;background:var(--sky);box-shadow:0 0 0 5px var(--bg)}
.ed.cur .dot::after{content:"";position:absolute;inset:-8px;border-radius:50%;border:2px solid var(--sky);animation:pr 2s ease-out infinite}
@keyframes pr{from{transform:scale(.4);opacity:1}to{transform:scale(1.7);opacity:0}}
.view.active .ed{animation:eds .7s cubic-bezier(.2,.8,.2,1) both;animation-delay:calc(var(--n)*.2s + .7s)}
@keyframes eds{from{opacity:0;transform:translateX(-34px)}to{opacity:1}}
.ed{overflow:visible}.ed.cur{border-color:rgba(56,189,248,.55);box-shadow:0 18px 40px rgba(0,0,0,.35),0 0 30px rgba(56,189,248,.18)}
.yr{display:inline-block;font:600 .72rem ui-monospace,Consolas,monospace;letter-spacing:.14em;color:#ffb3d1;background:rgba(255,158,199,.1);border:1px solid rgba(255,158,199,.3);border-radius:20px;padding:3px 12px;margin-bottom:10px}
.et{display:flex;gap:14px;align-items:flex-start}.et>div{flex:1}
.ei{width:46px;height:46px;flex:none;border-radius:14px;background:rgba(56,189,248,.12);border:1px solid var(--line);display:grid;place-items:center;color:var(--sky);font-size:1.5rem}
.ei.big{width:56px;height:56px;font-size:1.9rem;animation:bdg 3s ease-in-out infinite}
@keyframes bdg{50%{box-shadow:0 0 26px rgba(56,189,248,.5);transform:translateY(-3px)}}
.tg{display:inline-block;margin-top:10px;padding:3px 12px;border-radius:20px;background:rgba(52,211,153,.14);color:#34d399;font-size:.75rem;border:1px solid rgba(52,211,153,.4)}
.cps{display:flex;gap:8px;flex-wrap:wrap;margin-bottom:10px}
.cp{display:inline-flex;align-items:center;gap:6px;font-size:.78rem;color:#ffc2dc;background:rgba(255,158,199,.1);border:1px solid rgba(255,158,199,.3);border-radius:20px;padding:3px 12px}
.cp b{display:inline-block;width:14px;height:14px}
.ht{position:absolute;bottom:-40px;left:var(--x);width:var(--s);height:var(--s);background:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M12 21C5 15 2 11.5 2 8a5 5 0 0 1 10-1 5 5 0 0 1 10 1c0 3.5-3 7-10 13z' fill='%23ff9ec7'/%3E%3C/svg%3E") center/contain no-repeat;opacity:0;animation:hup var(--d) linear infinite;animation-delay:var(--dl)}
@keyframes hup{0%{transform:translateY(0) translateX(0) scale(.6);opacity:0}10%{opacity:.45}50%{transform:translateY(-55vh) translateX(24px) scale(1)}100%{transform:translateY(-110vh) translateX(-18px) scale(.8);opacity:0}}
#works.view{max-width:820px}
.pjs{display:grid;grid-template-columns:1fr 1fr;gap:18px}
.pjs .pj{margin:0;padding:18px}
.pj .pv{height:270px;margin-bottom:16px;border-radius:20px}
.pj .pv::before{content:"";position:absolute;inset:0;background:radial-gradient(circle at 25% 15%,var(--c1),transparent 55%),radial-gradient(circle at 85% 95%,var(--c2),transparent 55%);opacity:.4;transition:opacity .4s}
.pj:hover .pv::before{opacity:.7}
.pj .pv::after{background-size:26px 26px}
.no{position:absolute;top:12px;left:16px;z-index:2;font:800 1.9rem "Palatino Linotype",Georgia,serif;color:transparent;-webkit-text-stroke:1px rgba(255,255,255,.55)}
.pj .pt h3{font-size:1.45rem}
.pj .go{background:linear-gradient(135deg,var(--c1),var(--c2));color:#06142e;box-shadow:0 4px 0 rgba(0,0,0,.35)}
.pj .pv .mc,.pj .pv .mr{position:relative;z-index:1}
.kk i.o{background:linear-gradient(180deg,#a99bf8,#6d5fe0);box-shadow:0 2px 0 #3f35a3}.kk i.f{background:linear-gradient(180deg,#5ccbfa,#0ea5e9);box-shadow:0 2px 0 #0a6aa0;color:#031a33}
.kk i.e{background:linear-gradient(135deg,#ff9ec7,#ffc2dc);box-shadow:0 2px 0 #c2527f;color:#4a0d2a}
.mb u:nth-child(1){background:linear-gradient(180deg,#a99bf8,#6d5fe0);box-shadow:0 4px 0 #3f35a3}.mb u:nth-child(2){background:linear-gradient(180deg,#5ccbfa,#0ea5e9);box-shadow:0 4px 0 #0a6aa0}.mb u:nth-child(3){background:linear-gradient(180deg,#ffb3d1,#ff7ab0);box-shadow:0 4px 0 #b63f78}
@media(max-width:820px){.pjs{grid-template-columns:1fr}#works.view{max-width:none}}
#bfc{position:fixed;left:0;top:0;width:0;height:0;pointer-events:none;z-index:90}
.cb{position:absolute;left:0;top:0;will-change:transform;filter:drop-shadow(0 0 7px rgba(255,158,199,.8))}
.cb svg{width:100%;height:100%;display:block;overflow:visible;animation:cf .7s ease-in-out infinite}
.cb.mv svg{animation-duration:.22s}
@keyframes cf{50%{transform:scaleX(.45)}}
.cb path{fill:url(#cbg);stroke:#fff;stroke-width:.8;stroke-linejoin:round;stroke-opacity:.9}
.cb.fl path{fill:url(#cbg2)}
.cb.big{filter:drop-shadow(0 0 14px rgba(255,158,199,1)) brightness(1.15)}
@media(hover:hover){*{cursor:none!important}input,textarea{cursor:text!important}}
@media(hover:none){#bfc{display:none}}
.view{display:none;min-height:100vh;padding:130px 0 90px;max-width:540px}
.view.active{display:block;animation:vin .9s cubic-bezier(.2,.8,.2,1) both}
.view.leave{display:block;animation:vout .4s cubic-bezier(.6,0,.8,.4) both;pointer-events:none}
@keyframes vin{from{opacity:0;transform:translateX(40px)}to{opacity:1;transform:none}}
@keyframes vout{to{opacity:0;transform:translateX(-40px)}}
.view.active .st{animation:pop .8s cubic-bezier(.2,.8,.2,1) both;animation-delay:calc(var(--i,0)*90ms + 250ms)}
@keyframes pop{from{opacity:0;transform:translateY(26px)}to{opacity:1}}
.lbl{font:600 .75rem ui-monospace,Consolas,monospace;letter-spacing:.3em;color:var(--sky);text-transform:uppercase;display:flex;align-items:center;gap:12px;margin-bottom:14px}

h2{font-size:clamp(1.9rem,4.2vw,2.7rem);margin-bottom:18px}
.view.active h2 .w{display:inline-block;transform-origin:50% 100%;animation:wf .9s cubic-bezier(.2,.8,.2,1) both;animation-delay:calc(var(--j)*120ms + 300ms)}
@keyframes wf{from{opacity:0;transform:translateY(22px)}to{opacity:1;transform:none}}
.sub{color:var(--mut);margin:0 0 26px}
.hello{display:inline-flex;gap:10px;align-items:center;border:1px solid var(--line);border-radius:30px;padding:6px 16px;font-size:.85rem;color:#ffc2dc;background:rgba(9,26,58,.55);}
.hello b{width:8px;height:8px;border-radius:50%;background:#34d399;animation:pu 2s infinite}
@keyframes pu{0%{box-shadow:0 0 0 0 #34d399}70%,100%{box-shadow:0 0 0 10px transparent}}
h1{font-size:clamp(2.6rem,6vw,4.4rem);margin:18px 0 12px}
h1 .l{display:block;overflow:hidden;padding-bottom:.08em}h1 .l span{display:inline-block}
.view.active h1 .l span{animation:up 1s cubic-bezier(.2,.8,.2,1) both}
.view.active h1 .l:nth-child(2) span{animation-delay:.15s}
@keyframes up{from{transform:translateY(110%) rotate(8deg)}to{transform:none}}
h1 .l:nth-child(2){background:linear-gradient(90deg,#38bdf8,#fff,#ffb3d1,#fff,#38bdf8);background-size:200%;-webkit-background-clip:text;background-clip:text;color:transparent;animation:sh 4s linear infinite}
@keyframes sh{to{background-position:200%}}
.role{font-size:1.25rem;color:var(--sky2);min-height:1.8em}
.role b{font-weight:500;border-right:2px solid var(--sky);padding-right:3px;animation:bl 1s step-end infinite}
@keyframes bl{50%{border-color:transparent}}
.lead{color:var(--mut)}
.btns{display:flex;gap:12px;flex-wrap:wrap;margin-top:26px}
.btn{display:inline-block;padding:14px 28px;border-radius:50px;border:1px solid var(--sky);color:#fff;transition:transform .2s,box-shadow .3s;background:rgba(9,26,58,.5);font:600 1rem inherit;font-family:inherit;cursor:pointer}
.btn.f{background:linear-gradient(135deg,#0284c7,#38bdf8);border-color:transparent;box-shadow:0 6px 0 #075985}
.btn:hover{transform:translateY(-4px)}.btn.f:hover{box-shadow:0 10px 0 #075985,0 18px 34px rgba(56,189,248,.4)}
.g{background:rgba(5,16,38,.9);border:1px solid var(--line);border-radius:28px;padding:24px;box-shadow:0 18px 40px rgba(0,0,0,.35);margin-bottom:14px}
.g p{margin:0;color:var(--mut)}.g small{color:var(--mut)}.g h3{font-size:1.25rem;margin-bottom:6px}
.t3{transform:perspective(900px) rotateX(var(--rx,0deg)) rotateY(var(--ry,0deg));transition:transform .25s ease-out;position:relative;transform-style:preserve-3d}
.t3:hover{box-shadow:0 34px 60px rgba(0,0,0,.5),0 0 40px rgba(56,189,248,.18)}
.t3::before{content:"";position:absolute;inset:0;border-radius:inherit;background:radial-gradient(260px circle at var(--x,50%) var(--y,50%),rgba(56,189,248,.25),transparent 60%);opacity:0;transition:.3s;pointer-events:none}.t3:hover::before{opacity:1}
.row{display:grid;grid-template-columns:1fr 1fr;gap:14px}.row .g{margin:0}
.big{font-size:3.6rem;font-weight:800;color:var(--sky);line-height:1;text-shadow:0 0 30px rgba(56,189,248,.6)}
.chips{display:flex;gap:10px;margin-bottom:18px;flex-wrap:wrap}
.chip{background:rgba(9,26,58,.6);border:1px solid var(--line);color:var(--mut);padding:9px 20px;border-radius:30px;cursor:pointer;font:inherit;font-size:.88rem;transition:.3s}
.chip.on{background:var(--sky);color:#03122b;font-weight:700;border-color:var(--sky)}
.sg{display:grid;grid-template-columns:1fr 1fr;gap:14px;perspective:1200px}
.fc{height:150px;cursor:pointer;position:relative}.fc.hide{display:none}
.fi{position:absolute;inset:0;transform-style:preserve-3d;transition:transform .8s cubic-bezier(.2,.8,.2,1)}
.fc.flip .fi{transform:rotateY(180deg)}
.fc{transition:transform .3s}.fc:hover{transform:translateY(-4px)}
.face:not(.bk)::after{content:"tap to flip";font-size:.62rem;letter-spacing:.2em;text-transform:uppercase;color:#ffc2dc;margin-top:8px}
.face.bk::after{content:"tap to flip back";font-size:.62rem;letter-spacing:.2em;text-transform:uppercase;color:#ffe3ef;margin-top:10px}
.face{position:absolute;inset:0;backface-visibility:hidden;-webkit-backface-visibility:hidden;display:flex;flex-direction:column;justify-content:center;align-items:center;text-align:center;border-radius:20px;padding:14px;border:1px solid var(--line);background:linear-gradient(160deg,rgba(14,40,84,.8),rgba(5,16,40,.8));}
.face.bk{transform:rotateY(180deg);background:linear-gradient(160deg,#0369a1,#0c4a8a);border-color:var(--sky);font-size:.9rem}
.face .e{font-size:2.6rem;color:var(--sky)}[data-i] svg{width:1em;height:1em;display:block}.face h3{font-size:1rem;margin:4px 0 0}
dl{margin:0;display:grid;grid-template-columns:auto 1fr;gap:12px 16px}
dt{color:var(--sky);font-size:.72rem;letter-spacing:.14em;text-transform:uppercase;padding-top:4px}dd{margin:0;word-break:break-word}dd a{color:#fff}
.q{font-size:clamp(1.15rem,2.4vw,1.5rem);font-weight:600;line-height:1.5;margin:0!important;color:#fff!important}
.q span{display:inline-block;margin-right:.28em;opacity:0;transform:translateY(16px) rotateX(-70deg);transition:opacity .5s,transform .6s cubic-bezier(.2,.8,.2,1)}
.q span.on{opacity:1;transform:none}.q span.k{color:#ffb3d1}
form{display:grid;gap:12px}
input,textarea{width:100%;background:rgba(3,11,30,.7);border:1px solid var(--line);border-radius:14px;padding:14px;color:#fff;font:inherit}
input:focus,textarea:focus{outline:0;border-color:var(--sky);box-shadow:0 0 0 4px rgba(56,189,248,.15)}
footer{display:none}
@media(max-width:820px){
 nav{top:auto;bottom:calc(12px + env(safe-area-inset-bottom,0px))}nav a{padding:10px;font-size:.7rem}
 .view{padding:42vh 0 110px;max-width:none}.row,.sg{grid-template-columns:1fr 1fr}footer{display:none}
 h1{font-size:2.8rem}
}
@media(prefers-reduced-motion:reduce){*{animation:none!important}.q span{opacity:1;transform:none}}


@media(max-width:820px){#thBtn{bottom:calc(76px + env(safe-area-inset-bottom,0px))!important}}@media(max-width:420px){nav a{padding:10px 6px;font-size:.66rem}}
#grain{display:none}
#inkbg i{animation:none}
.pjw{display:flex;flex-direction:column;gap:8px}.pjs .pjw .pj{flex:1}
.src{align-self:center;color:#ffc2dc;font-size:.85rem;padding:6px}
END_OF_FILE
cat > "$W/portfolio/theme.js" <<'END_OF_FILE'
/* =====================================================================
   Color customizer — Divine Marie D. Paredes
   Lets the visitor pick colors for: UI, Highlights, Butterflies, Text.
   The choice is saved in the browser and shared by every page on the
   same site (portfolio + project pages on the same github.io account).
   ===================================================================== */
(function(){
"use strict";
const KEY="dmp-theme";
const GROUPS=[
 {id:"ui",label:"UI",base:"#38bdf8",sw:["#38bdf8","#a78bfa","#34d399","#f472b6","#fb923c","#f87171","#facc15"]},
 {id:"hl",label:"Highlights",base:"#ff9ec7",sw:["#ff9ec7","#c4b5fd","#7dd3fc","#86efac","#fdba74","#fca5a5","#fde68a"]},
 {id:"bf",label:"Butterflies",base:"#ff9ec7",sw:["#ff9ec7","#a78bfa","#7dd3fc","#34d399","#fbbf24","#f87171","#ffffff"]},
 {id:"tx",label:"Text",base:"#ffffff",sw:["#ffffff","#fde7f0","#e0f2fe","#fef3c7","#d9f99d","#ddd6fe","#fecdd3"]}
];
let SAVED={};try{SAVED=JSON.parse(localStorage.getItem(KEY))||{}}catch(e){SAVED={}}
let T={...SAVED},dirty=false; // T = colours on screen (preview), SAVED = colours kept in the browser

/* ---------- color math ---------- */
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));
function parse(str){str=str.trim();let m;
 if(str[0]==="#"){let h=str.slice(1);if(h.length===3||h.length===4)h=h.split("").map(c=>c+c).join("");
  return{r:parseInt(h.slice(0,2),16),g:parseInt(h.slice(2,4),16),b:parseInt(h.slice(4,6),16),a:h.length===8?parseInt(h.slice(6,8),16)/255:1}}
 if((m=str.match(/rgba?\(([^)]+)\)/i))){const p=m[1].split(/[\s,\/]+/).filter(Boolean).map(parseFloat);return{r:p[0],g:p[1],b:p[2],a:p.length>3?p[3]:1}}
 return null}
function toHsl({r,g,b}){r/=255;g/=255;b/=255;const mx=Math.max(r,g,b),mn=Math.min(r,g,b),l=(mx+mn)/2;let h=0,s=0;
 if(mx!==mn){const d=mx-mn;s=l>.5?d/(2-mx-mn):d/(mx+mn);h=mx===r?(g-b)/d+(g<b?6:0):mx===g?(b-r)/d+2:(r-g)/d+4;h*=60}
 return{h,s:s*100,l:l*100}}
function fromHsl(h,s,l){s/=100;l/=100;const k=n=>(n+h/30)%12,a=s*Math.min(l,1-l),f=n=>l-a*Math.max(-1,Math.min(k(n)-3,Math.min(9-k(n),1)));
 return{r:Math.round(f(0)*255),g:Math.round(f(8)*255),b:Math.round(f(4)*255)}}
const hex=c=>"#"+[c.r,c.g,c.b].map(v=>clamp(Math.round(v),0,255).toString(16).padStart(2,"0")).join("");
const out=(c,a)=>a<1?`rgba(${c.r},${c.g},${c.b},${+a.toFixed(3)})`:hex(c);
const mix=(a,b,k)=>({r:a.r+(b.r-a.r)*k,g:a.g+(b.g-a.g)*k,b:a.b+(b.b-a.b)*k});
const BG={r:3,g:10,b:28};
const SKY=toHsl(parse("#38bdf8")),PINK=toHsl(parse("#ff9ec7"));

/* shift a color from its family (base) onto the chosen target, keeping its relative shade */
function shift(o,base,target){const dl=clamp(target.l-base.l,-28,18);
 const nl=clamp(o.l+dl*(o.l/base.l),4,97),ns=target.s<4?0:clamp(target.s*(o.s/base.s),0,100);
 return fromHsl(target.h,ns,nl)}
const fam=o=>(o.s>=35&&o.h>=180&&o.h<=232&&o.l>=16)?"sky":(o.s>=35&&(o.h>=295||o.h<=10)&&o.l>=30)?"pink":null;

/* map one color. ctx: "auto" | "bf" | "text" (text = a text colour property) */
function mapColor(c,ctx){const o=toHsl(c),f=fam(o);
 if(ctx==="bf"){if(!T.bf||!f)return null;const t=toHsl(parse(T.bf));
  return f==="pink"?shift(o,PINK,t):shift(o,SKY,{h:t.h,s:t.s,l:clamp(t.l+12,0,92)})}
 if(f==="sky"&&T.ui)return shift(o,SKY,toHsl(parse(T.ui)));
 if(f==="pink"&&T.hl)return shift(o,PINK,toHsl(parse(T.hl)));
 if(ctx==="text"&&T.tx&&o.s<=50&&o.l>=60){const t=parse(T.tx);return o.l>=93?t:mix(t,BG,clamp((100-o.l)/100*1.25,0,.6))}
 return null}
const RX=/#[0-9a-f]{3,8}\b|rgba?\([^)]+\)/gi;
function mapValue(v,ctx){return v.replace(RX,s=>{const c=parse(s);if(!c||isNaN(c.r))return s;const m=mapColor(c,ctx);return m?out(m,c.a):s})}

/* ---------- apply to stylesheets ---------- */
const ORIG=new Map(); // CSSStyleDeclaration -> {prop: original}
const BF_SEL=/\.cb\b|#bfc|\.bf\b|\.perch/;
const TEXT_PROPS=/^(color|-webkit-text-fill-color|--mut|--tx|caret-color)$/;
function walk(rules,fn){for(const r of rules){if(r.style)fn(r);if(r.cssRules)walk(r.cssRules,fn)}}
function applyCSS(){for(const sh of document.styleSheets){let rules;
  if(sh.ownerNode&&sh.ownerNode.id==="theme-ui-css")continue;
  try{rules=sh.cssRules}catch(e){continue}
  walk(rules,r=>{const st=r.style;let o=ORIG.get(st);
   if(!o){o={};for(let i=0;i<st.length;i++){const p=st[i],v=st.getPropertyValue(p);if(RX.test(v))o[p]=v;RX.lastIndex=0}ORIG.set(st,o)}
   const sel=r.selectorText||"",bf=BF_SEL.test(sel),clip=/text/.test(st.getPropertyValue("-webkit-background-clip")+st.getPropertyValue("background-clip"));
   for(const p in o){const ctx=bf?"bf":(TEXT_PROPS.test(p)||(clip&&/^background/.test(p)))?"text":"auto";
    const nv=mapValue(o[p],ctx);if(nv!==st.getPropertyValue(p))st.setProperty(p,nv,st.getPropertyPriority(p))}})}}

/* ---------- inline SVG attributes and inline custom properties ---------- */
let ATTR=null;
function applyAttrs(){
 if(!ATTR){ATTR=[];
  document.querySelectorAll("stop[stop-color],[fill^='#'],[stroke^='#']").forEach(el=>{["stop-color","fill","stroke"].forEach(a=>{const v=el.getAttribute(a);if(v&&RX.test(v))ATTR.push({el,a,v,bf:!!el.closest("linearGradient[id^='cbg'],.cb,.bf,.perch")});RX.lastIndex=0})});
  document.querySelectorAll("[style*='--c']").forEach(el=>{["--c1","--c2"].forEach(p=>{const v=el.style.getPropertyValue(p);if(v)ATTR.push({el,p,v})})})}
 ATTR.forEach(x=>{if(x.a)x.el.setAttribute(x.a,mapValue(x.v,x.bf?"bf":"auto"));else x.el.style.setProperty(x.p,mapValue(x.v,"auto"))})}

function apply(){applyCSS();applyAttrs();paint();window.dispatchEvent(new CustomEvent("themechange"))}

/* ---------- public helpers for canvas / 3D code ---------- */
window.THEME={
 c(str,ctx){const c=parse(str);if(!c)return str;const m=mapColor(c,ctx||"auto");return m?out(m,c.a):str},
 hex(n,ctx){const s=typeof n==="number"?"#"+n.toString(16).padStart(6,"0"):n,c=parse(s),m=mapColor(c,ctx||"auto");return m?hex(m):hex(c)},
 get:()=>({...T}),saved:()=>({...SAVED})
};

/* ---------- panel ---------- */
const css=`
#thBtn{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(18px + env(safe-area-inset-bottom,0px));z-index:120;width:52px;height:52px;border-radius:50%;border:1px solid rgba(255,255,255,.25);background:conic-gradient(from 0deg,#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);box-shadow:0 8px 24px rgba(0,0,0,.45),inset 0 0 0 4px rgba(3,10,28,.55);cursor:pointer;display:grid;place-items:center;transition:transform .25s}
#thBtn:hover{transform:rotate(30deg) scale(1.06)}
#thBtn svg{width:24px;height:24px;filter:drop-shadow(0 1px 2px rgba(0,0,0,.6))}
#thPanel{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(82px + env(safe-area-inset-bottom,0px));z-index:120;width:min(356px,calc(100vw - 36px));max-height:calc(100dvh - 120px);overflow:auto;padding:18px 18px 14px;border-radius:22px;background:rgba(6,18,42,.92);border:1px solid rgba(255,255,255,.14);box-shadow:0 24px 60px rgba(0,0,0,.6);color:#eaf3ff;font:14px/1.4 "Segoe UI",Roboto,system-ui,sans-serif;transform-origin:left bottom;transition:transform .3s cubic-bezier(.2,.8,.2,1),opacity .25s}
#thPanel[hidden]{display:block;opacity:0;transform:scale(.85) translateY(10px);pointer-events:none;visibility:hidden}
#thPanel h4{margin:0 0 12px;font-size:15px;font-weight:700;letter-spacing:.02em}
.th-row{margin-bottom:14px}.th-row b{display:block;font-size:11px;letter-spacing:.16em;text-transform:uppercase;color:#9fb3d1;margin-bottom:7px;font-weight:600}
.th-sw{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.th-sw button,.th-sw label{width:30px;height:30px;border-radius:50%;border:2px solid rgba(255,255,255,.18);padding:0;cursor:pointer;position:relative;transition:transform .15s,border-color .15s;flex:none}
.th-sw button:hover,.th-sw label:hover{transform:scale(1.12)}
.th-sw .on{border-color:#fff;box-shadow:0 0 0 3px rgba(255,255,255,.25)}
.th-sw label{background:conic-gradient(#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);overflow:hidden}
.th-sw label input{position:absolute;inset:0;opacity:0;width:100%;height:100%;cursor:pointer;border:0;padding:0}
.th-foot{display:flex;justify-content:space-between;align-items:center;gap:10px;padding-top:4px;border-top:1px solid rgba(255,255,255,.1);margin-top:4px}
.th-foot small{color:#8aa0c2;font-size:12px}
.th-foot small{flex:1}.th-foot small.dirty{color:#fcd34d}.th-foot small.ok{color:#6ee7b7}
.th-foot button{border:1px solid rgba(255,255,255,.25);background:transparent;color:#eaf3ff;border-radius:50px;padding:7px 14px;cursor:pointer;font:inherit;font-size:13px;margin-top:10px}
.th-foot button:hover{background:rgba(255,255,255,.08)}
.th-foot #thSave{background:linear-gradient(135deg,#34d399,#38bdf8);color:#03122b;border:0;font-weight:700;padding:8px 18px;box-shadow:0 4px 0 #0e7490;transition:transform .1s,box-shadow .1s,opacity .2s}
.th-foot #thSave:active{transform:translateY(3px);box-shadow:0 1px 0 #0e7490}
.th-foot #thSave:disabled{opacity:.4;cursor:default;box-shadow:none}
`;
function build(){
 const s=document.createElement("style");s.id="theme-ui-css";s.textContent=css;document.head.appendChild(s);
 const b=document.createElement("button");b.id="thBtn";b.type="button";b.title="Customize colors";b.setAttribute("aria-label","Customize colors");b.setAttribute("aria-expanded","false");
 b.innerHTML='<svg viewBox="0 0 24 24" fill="#fff"><path d="M12 3a9 9 0 0 0 0 18c1.1 0 1.8-.8 1.8-1.7 0-.5-.2-.8-.5-1.2-.3-.3-.5-.7-.5-1.1 0-.9.8-1.7 1.7-1.7h2A4.5 4.5 0 0 0 21 10.8C21 6.5 17 3 12 3zM6.5 12a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3-4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm5 0a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3 4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3z"/></svg>';
 const p=document.createElement("div");p.id="thPanel";p.hidden=true;p.setAttribute("role","dialog");p.setAttribute("aria-label","Customize colors");
 p.innerHTML="<h4>Customize colors</h4>"+GROUPS.map(g=>`<div class="th-row" data-g="${g.id}"><b>${g.label}</b><div class="th-sw">${
   g.sw.map((c,i)=>`<button type="button" data-c="${i?c:""}" style="background:${c}" title="${i?c:"Default"}" aria-label="${g.label} ${i?c:"default"}"></button>`).join("")
  }<label title="Pick any color" aria-label="${g.label} custom color"><input type="color" value="${g.base}"></label></div></div>`).join("")+
  '<div class="th-foot"><small id="thMsg">Saved on this device</small><button type="button" id="thReset">Reset</button><button type="button" id="thSave" disabled>Save</button></div>';
 document.body.append(b,p);
 const close=()=>{p.hidden=true;b.setAttribute("aria-expanded","false");if(dirty){T={...SAVED};dirty=false;apply()}}; // closing without saving = undo the preview
 b.onclick=e=>{e.stopPropagation();if(p.hidden){p.hidden=false;b.setAttribute("aria-expanded","true")}else close()};
 document.addEventListener("pointerdown",e=>{if(!p.hidden&&!p.contains(e.target)&&e.target!==b&&!b.contains(e.target))close()});
 document.addEventListener("keydown",e=>{if(e.key==="Escape"&&!p.hidden){close();b.focus()}});
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g;
  row.querySelectorAll("button").forEach(btn=>btn.onclick=()=>set(g,btn.dataset.c||null));
  const inp=row.querySelector("input");inp.addEventListener("input",()=>set(g,inp.value))});
 p.querySelector("#thReset").onclick=()=>{T={};mark();paint();apply()};
 p.querySelector("#thSave").onclick=()=>{SAVED={...T};save();dirty=false;paint();const m=p.querySelector("#thMsg");m.textContent="Saved ✓";m.className="ok";setTimeout(()=>{if(!dirty){m.textContent="Saved on this device";m.className=""}},1600)};
}
function paint(){const p=document.getElementById("thPanel");if(!p)return;
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g,v=(T[g]||"").toLowerCase();let hit=false;
  row.querySelectorAll("button").forEach(btn=>{const on=(btn.dataset.c||"")===v;btn.classList.toggle("on",on);hit=hit||on});
  const lab=row.querySelector("label");lab.classList.toggle("on",!hit&&!!v);if(v){lab.querySelector("input").value=v;if(!hit)lab.style.background=v}else lab.style.background=""});
 const sv=p.querySelector("#thSave"),m=p.querySelector("#thMsg");sv.disabled=!dirty;if(dirty){m.textContent="Unsaved changes";m.className="dirty"}else if(m.className!=="ok"){m.textContent="Saved on this device";m.className=""}}
const same=(a,b)=>["ui","hl","bf","tx"].every(k=>(a[k]||"")===(b[k]||""));
function mark(){dirty=!same(T,SAVED)}
let raf=0;
function set(g,v){if(v)T[g]=v;else delete T[g];mark();paint();cancelAnimationFrame(raf);raf=requestAnimationFrame(apply)}
function save(){try{localStorage.setItem(KEY,JSON.stringify(T))}catch(e){}}
addEventListener("storage",e=>{if(e.key!==KEY)return;try{SAVED=JSON.parse(e.newValue)||{}}catch(_){SAVED={}}if(!dirty){T={...SAVED};apply()}});

function start(){build();apply()}
if(document.readyState==="loading")document.addEventListener("DOMContentLoaded",start);else start();
})();
END_OF_FILE
cat > "$W/calculator/README.md" <<'END_OF_FILE'
# Calculator

A 3D glass-style calculator with keyboard support, calculation history, percent and sign toggle, and a butterfly theme.
Part of the portfolio of Divine Marie D. Paredes.

**Live:** https://__USER__.github.io/calculator/
**Portfolio:** https://__USER__.github.io/__CV__/

Built with HTML, CSS and JavaScript (no libraries).
END_OF_FILE
cat > "$W/calculator/index.html" <<'END_OF_FILE'
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><link rel="icon" href="data:,"><title>Calculator | Divine Marie D. Paredes</title>
<meta name="claude:search" content="3D glass-style dark blue calculator web app with keyboard support, calculation history, percent and sign toggle; tilts with the pointer. Part of Divine Marie D. Paredes' portfolio.">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<style>
:root{--bg:#030a1c;--line:rgba(125,211,252,.22);--sky:#38bdf8;--sky2:#7dd3fc;--mut:#a9bedd;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*,*::before,*::after{box-sizing:inherit}
body{margin:0;min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;background:var(--bg);color:#fff;font-family:"Segoe UI",Roboto,system-ui,sans-serif;padding:20px;overflow-x:hidden;perspective:1200px}
.bg{position:fixed;inset:0;z-index:-1;overflow:hidden;perspective:600px;background:radial-gradient(circle at 50% 0,#0b2a5c,transparent 65%)}
.bg i{position:absolute;border-radius:50%;-webkit-mask-image:radial-gradient(closest-side,#000,transparent);mask-image:radial-gradient(closest-side,#000,transparent);opacity:.4;animation:dr 14s ease-in-out infinite alternate}
.bg i:nth-child(1){width:42vmax;height:42vmax;background:#0ea5e9;left:-12vmax;top:-12vmax}
.bg i:nth-child(2){width:34vmax;height:34vmax;background:#1d4ed8;right:-10vmax;bottom:-8vmax;animation-delay:-5s}
@keyframes dr{to{transform:translate(7vmax,5vmax) scale(1.2)}}
.floor{position:absolute;left:-50%;right:-50%;bottom:-10%;height:60%;transform:rotateX(72deg);transform-origin:bottom;background-image:linear-gradient(rgba(56,189,248,.3) 1px,transparent 1px),linear-gradient(90deg,rgba(56,189,248,.3) 1px,transparent 1px);background-size:60px 60px;animation:fm 3s linear infinite;mask-image:linear-gradient(to top,#000,transparent 85%);-webkit-mask-image:linear-gradient(to top,#000,transparent 85%)}
@keyframes fm{to{background-position:0 60px}}
.back{display:inline-flex;align-items:center;gap:8px;padding:12px 24px;border-radius:50px;background:linear-gradient(135deg,#0284c7,#38bdf8);color:#03122b;text-decoration:none;font-weight:700;box-shadow:0 5px 0 #075985;transition:transform .1s,box-shadow .1s;margin-bottom:22px;animation:drop .7s cubic-bezier(.2,.8,.2,1) both}
.back:hover{transform:translateY(-2px)}.back:active{transform:translateY(4px);box-shadow:0 1px 0 #075985}
@keyframes drop{from{opacity:0;transform:translateY(-30px)}}
.dev{position:relative;border-radius:32px;background:linear-gradient(160deg,rgba(16,44,92,.9),rgba(5,16,40,.95));border:1px solid var(--line);box-shadow:0 50px 90px rgba(0,0,0,.6),0 0 60px rgba(56,189,248,.12),inset 0 1px 0 rgba(255,255,255,.15);transform-style:preserve-3d;transition:transform .2s ease-out;animation:rise .9s cubic-bezier(.2,.8,.2,1) .1s both}
.dev::before{content:"";position:absolute;inset:0;border-radius:inherit;background:radial-gradient(320px circle at var(--x,50%) var(--y,0%),rgba(125,211,252,.18),transparent 60%);pointer-events:none}
@keyframes rise{from{opacity:0;transform:translateY(60px) rotateX(25deg) scale(.92)}}
h1{font-size:.8rem;letter-spacing:.3em;text-transform:uppercase;color:var(--sky);margin:0 0 14px;text-align:center;font-weight:600}

.dev{width:min(350px,100%);padding:22px}
.scr{background:linear-gradient(180deg,#010510,#04112a);border-radius:20px;padding:14px 18px;text-align:right;margin-bottom:16px;border:1px solid var(--line);min-height:104px;display:flex;flex-direction:column;justify-content:flex-end;overflow:hidden;box-shadow:inset 0 6px 20px rgba(0,0,0,.6)}
#h{color:#7f98bd;font-size:.95rem;min-height:1.4em;word-break:break-all}
#d{font-size:2.7rem;font-weight:600;line-height:1.1;word-break:break-all;text-shadow:0 0 24px rgba(56,189,248,.5)}
#d.pop{animation:np .3s cubic-bezier(.2,.8,.2,1)}
@keyframes np{from{transform:translateY(14px) scale(.94);opacity:.3}}
.k{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}
.k button{position:relative;overflow:hidden;height:62px;border:0;border-radius:18px;font:600 1.25rem inherit;font-family:inherit;color:#fff;cursor:pointer;background:linear-gradient(180deg,#1a4280,#12305f);box-shadow:0 6px 0 #0a1f40,0 10px 16px rgba(0,0,0,.35),inset 0 1px 0 rgba(255,255,255,.18);transition:transform .08s,box-shadow .08s,filter .2s;opacity:0;animation:kin .5s cubic-bezier(.2,.8,.2,1) forwards;animation-delay:calc(var(--n)*30ms + 350ms)}
@keyframes kin{from{opacity:0;transform:translateY(24px) rotateX(-40deg)}to{opacity:1}}
.k button:hover{filter:brightness(1.25)}
.k button:active,.k button.p{transform:translateY(5px);box-shadow:0 1px 0 #0a1f40,inset 0 1px 0 rgba(255,255,255,.18)}
.k button.o{background:linear-gradient(180deg,#0e86c9,#0369a1);box-shadow:0 6px 0 #054a73,0 10px 16px rgba(0,0,0,.35),inset 0 1px 0 rgba(255,255,255,.25)}
.k button.o.act{background:#fff;color:#0369a1}
.k button.f{background:linear-gradient(180deg,#2b66b8,#1b4a8a);box-shadow:0 6px 0 #10305c,0 10px 16px rgba(0,0,0,.35),inset 0 1px 0 rgba(255,255,255,.2)}
.k button.e{background:linear-gradient(135deg,#0284c7,#7dd3fc);box-shadow:0 6px 0 #075985,0 10px 16px rgba(0,0,0,.35);color:#03122b}
.k .w2{grid-column:span 2}
.rp{position:absolute;border-radius:50%;background:rgba(255,255,255,.45);transform:scale(0);animation:rp .55s ease-out forwards;pointer-events:none}
@keyframes rp{to{transform:scale(4);opacity:0}}
.hist{margin-top:18px;border-top:1px solid var(--line);padding-top:12px;font-size:.85rem;color:var(--mut);max-height:110px;overflow:auto}
.hist div{display:flex;justify-content:space-between;gap:10px;padding:3px 0;animation:np .4s both}.hist b{color:var(--sky2)}
.hist:empty::before{content:"History will appear here";opacity:.6}
@media(prefers-reduced-motion:reduce){*{animation-duration:.01ms!important}}
.hts{position:fixed;inset:0;z-index:-1;pointer-events:none;overflow:hidden}
.ht{position:absolute;bottom:-40px;left:var(--x);width:var(--s);height:var(--s);background:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M12 21C5 15 2 11.5 2 8a5 5 0 0 1 10-1 5 5 0 0 1 10 1c0 3.5-3 7-10 13z' fill='%23ff9ec7'/%3E%3C/svg%3E") center/contain no-repeat;opacity:0;animation:hup var(--d) linear infinite;animation-delay:var(--dl)}
@keyframes hup{0%{transform:translateY(0) translateX(0) scale(.6);opacity:0}10%{opacity:.45}50%{transform:translateY(-55vh) translateX(24px) scale(1)}100%{transform:translateY(-110vh) translateX(-18px) scale(.8);opacity:0}}
.k button.o{background:linear-gradient(180deg,#a99bf8,#6d5fe0)!important;box-shadow:0 6px 0 #3f35a3,0 10px 16px rgba(0,0,0,.35),inset 0 1px 0 rgba(255,255,255,.3)!important}
.k button.o.act{background:#fff!important;color:#6d5fe0}
.k button.e{background:linear-gradient(135deg,#ff9ec7,#ffc2dc)!important;color:#4a0d2a!important;box-shadow:0 6px 0 #c2527f,0 10px 16px rgba(0,0,0,.35)!important}
.k button.f{background:linear-gradient(180deg,#5ccbfa,#0ea5e9)!important;color:#031a33!important;box-shadow:0 6px 0 #0a6aa0,0 10px 16px rgba(0,0,0,.35),inset 0 1px 0 rgba(255,255,255,.3)!important}
#d{text-shadow:0 0 24px rgba(255,158,199,.55)}
#bfc{position:fixed;left:0;top:0;width:0;height:0;pointer-events:none;z-index:90}
.cb{position:absolute;left:0;top:0;will-change:transform;filter:drop-shadow(0 0 7px rgba(255,158,199,.8))}
.cb svg{width:100%;height:100%;display:block;overflow:visible;animation:cf .7s ease-in-out infinite}
.cb.mv svg{animation-duration:.22s}
@keyframes cf{50%{transform:scaleX(.45)}}
.cb path{fill:url(#cbg);stroke:#fff;stroke-width:.8;stroke-linejoin:round;stroke-opacity:.9}
.cb.fl path{fill:url(#cbg2)}
.cb.big{filter:drop-shadow(0 0 14px rgba(255,158,199,1)) brightness(1.15)}
@media(hover:hover){*{cursor:none!important}input,textarea{cursor:text!important}}
@media(hover:none){#bfc{display:none}}

/* ===== full-screen project layout ===== */
html,body{height:100%}
body{min-height:100dvh;padding:88px 20px 24px;overflow-x:hidden;overflow-y:auto}
.topbar{position:fixed;top:0;left:0;right:0;z-index:50;display:flex;align-items:center;justify-content:space-between;gap:12px;padding:calc(env(safe-area-inset-top,0px) + 16px) clamp(14px,3vw,32px) 14px;background:linear-gradient(180deg,rgba(3,10,28,.9) 40%,rgba(3,10,28,0));pointer-events:none}
.topbar>*{pointer-events:auto}
.topbar .back{margin:0;padding:11px 22px}
.topbar .back svg{width:18px;height:18px;transition:transform .2s}
.topbar .back:hover svg{transform:translateX(-4px)}
.ttl{flex:1;text-align:center;font-size:.78rem;letter-spacing:.32em;text-transform:uppercase;color:var(--sky2);font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fs{width:46px;height:46px;flex:none;border-radius:50%;border:1px solid var(--line);background:rgba(8,28,62,.75);color:#bfe9ff;display:grid;place-items:center;cursor:pointer;transition:background .2s,transform .1s}
.fs:hover{background:rgba(14,60,120,.9)}.fs:active{transform:scale(.92)}
.fs svg{width:20px;height:20px}.fs[hidden]{display:none}
.fs:not([hidden])~.sp{display:none}.sp{width:46px;flex:none}
@media(max-width:560px){.ttl{display:none}.topbar .back{padding:11px 16px}}

.dev{width:min(440px,94vw);padding:clamp(18px,3vh,28px)}
.scr{min-height:clamp(96px,15vh,140px)}
#d{font-size:clamp(2.6rem,6vh,3.6rem)}
.k{gap:clamp(8px,1.4vh,12px)}
.k button{height:clamp(52px,7.6vh,76px);font-size:clamp(1.2rem,2.6vh,1.6rem)}
.hist{max-height:clamp(80px,14vh,150px)}
/* ===== butterfly theme ===== */
.sky{position:fixed;inset:0;z-index:0;pointer-events:none;overflow:hidden}
.dev{z-index:1}
.bf{position:absolute;left:0;top:0;will-change:transform;filter:drop-shadow(0 0 10px rgba(255,158,199,.45))}
.bf svg,.perch svg{width:100%;height:100%;overflow:visible;display:block}
.bf .wl,.bf .wr{transform-box:view-box;transform-origin:12px 12px;animation:flap var(--f,.45s) ease-in-out infinite alternate}
.bf .wr{animation-name:flapr}
@keyframes flap{to{transform:scaleX(.25) skewY(-6deg)}}
@keyframes flapr{to{transform:scaleX(.25) skewY(6deg)}}
.bf.burst{z-index:80}
.perch{position:absolute;width:46px;height:46px;z-index:3;pointer-events:none;filter:drop-shadow(0 0 12px rgba(255,158,199,.6))}
.perch.a{top:-24px;right:26px;transform:rotate(18deg)}.perch.b{top:-17px;left:30px;width:34px;height:34px;transform:rotate(-24deg)}
.perch .wl,.perch .wr{transform-box:view-box;transform-origin:12px 12px;animation:rest 3.2s ease-in-out infinite}
.perch .wr{animation-name:restr}.perch.b .wl,.perch.b .wr{animation-delay:-1.4s}
@keyframes rest{0%,70%,100%{transform:none}78%,92%{transform:scaleX(.3) skewY(-6deg)}85%{transform:scaleX(.9)}}
@keyframes restr{0%,70%,100%{transform:none}78%,92%{transform:scaleX(.3) skewY(6deg)}85%{transform:scaleX(.9)}}
.dev{border-color:rgba(255,158,199,.3);box-shadow:0 50px 90px rgba(0,0,0,.6),0 0 70px rgba(255,158,199,.14),0 0 60px rgba(56,189,248,.12),inset 0 1px 0 rgba(255,255,255,.15)}
.topbar .back{background:linear-gradient(135deg,#ff9ec7,#7dd3fc);color:#1a0b2e;box-shadow:0 5px 0 #b8487a}
.topbar .back:active{box-shadow:0 1px 0 #b8487a}
.ttl{display:flex;align-items:center;justify-content:center;gap:10px;color:#ffc2dc}
.ttl svg{width:22px;height:22px;flex:none;filter:drop-shadow(0 0 6px rgba(255,158,199,.7))}
@media(max-width:560px){.ttl{display:none}}
@media(prefers-reduced-motion:reduce){.sky{display:none}}

.topbar .code{width:46px;height:46px;flex:none;border-radius:50%;border:1px solid var(--line);background:rgba(8,28,62,.75);color:#ffc2dc;display:grid;place-items:center;transition:background .2s}
.topbar .code:hover{background:rgba(14,60,120,.9)}.topbar .code svg{width:20px;height:20px}
.topbar:has(.code) .ttl{margin-right:-58px}
</style><style>.bg i{animation:none}</style></head><body><svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs><linearGradient id="cbg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ffc2dc"/><stop offset="1" stop-color="#38bdf8"/></linearGradient><linearGradient id="cbg2" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#bfe9ff"/><stop offset="1" stop-color="#ff9ec7"/></linearGradient></defs></svg>
<div class="bg"><i></i><i></i><div class="floor"></div></div>
<header class="topbar">
 <a class="back" href="https://__USER__.github.io/__CV__/#works" id="backBtn" aria-label="Back to CV"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M19 12H5M12 19l-7-7 7-7"/></svg><span>Back to CV</span></a>
 <div class="ttl">Works · 01 / 02</div>
 <button class="fs" id="fsBtn" type="button" aria-label="Enter full screen" title="Full screen" hidden></button><span class="sp"></span>
</header>
<div class="dev" id="dev"><h1>Calculator</h1><div class="scr"><div id="h"></div><div id="d">0</div></div>
<div class="k" id="k"></div><div class="hist" id="hist"></div></div>
<script>
const SND=(()=>{let ac,mg,on=true;const init=()=>{if(ac){if(ac.state==="suspended")ac.resume();return}try{ac=new(window.AudioContext||window.webkitAudioContext)();mg=ac.createGain();mg.gain.value=.55;mg.connect(ac.destination)}catch(e){}};
const T=(f,t=0,d=.15,ty="sine",v=.15,f2)=>{if(!ac||!on)return;const o=ac.createOscillator(),g=ac.createGain(),s=ac.currentTime+t;o.type=ty;o.frequency.setValueAtTime(f,s);if(f2)o.frequency.exponentialRampToValueAtTime(f2,s+d);g.gain.setValueAtTime(0,s);g.gain.linearRampToValueAtTime(v,s+.008);g.gain.exponentialRampToValueAtTime(.0001,s+d);o.connect(g);g.connect(mg);o.start(s);o.stop(s+d+.05)};
const N=(t=0,d=.3,f0=800,f1=3000,v=.12,q=2)=>{if(!ac||!on)return;const n=Math.floor(ac.sampleRate*d),b=ac.createBuffer(1,n,ac.sampleRate),a=b.getChannelData(0);for(let i=0;i<n;i++)a[i]=Math.random()*2-1;const s=ac.createBufferSource();s.buffer=b;const bp=ac.createBiquadFilter();bp.type="bandpass";bp.Q.value=q;const s0=ac.currentTime+t;bp.frequency.setValueAtTime(f0,s0);bp.frequency.exponentialRampToValueAtTime(f1,s0+d);const g=ac.createGain();g.gain.setValueAtTime(0,s0);g.gain.linearRampToValueAtTime(v,s0+d*.3);g.gain.exponentialRampToValueAtTime(.0001,s0+d);s.connect(bp);bp.connect(g);g.connect(mg);s.start(s0)};
const S={click:()=>{T(880,0,.09,"sine",.12,1320);T(1320,.05,.1,"sine",.08)},hover:()=>T(1500,0,.04,"sine",.035),
whoosh:()=>N(0,.55,300,2600,.16,1.2),chime:()=>[1046,1318,1568,2093].forEach((f,i)=>{T(f,i*.07,.5,"triangle",.09);T(f*2,i*.07,.3,"sine",.03)}),
heart:()=>{T(110,0,.18,"sine",.35,55);T(100,.17,.22,"sine",.3,50)},flutter:()=>{for(let i=0;i<5;i++)N(i*.07,.08,2500,3500,.07,3)},
flip:()=>{N(0,.16,600,2200,.1,1);T(700,0,.08,"sine",.06,1000)},
bell:(i=0)=>{const f=[523,587,659,784,880,1047,1175][i%7];T(f,0,.9,"sine",.15);T(f*2.4,0,.5,"sine",.05);T(f*3,0,.3,"sine",.03)},
win:()=>[523,659,784,1046,1318].forEach((f,i)=>T(f,i*.09,.45,"triangle",.14)),lose:()=>{T(330,0,.25,"sawtooth",.07,220);T(247,.22,.35,"sawtooth",.06,165)},
draw:()=>{T(523,0,.18,"sine",.1);T(523,.2,.18,"sine",.1)},tick:h=>T(h?1100:700,0,.1,"square",.05),key:(i=0)=>T(600+i*40,0,.07,"triangle",.1,900)};
return{init,play:(n,a)=>{init();S[n]&&S[n](a)}}})();
["pointerdown","keydown","touchstart"].forEach(ev=>addEventListener(ev,()=>SND.init(),{passive:true}));

const layout=[["C","f"],["±","f"],["%","f"],["÷","o"],["7"],["8"],["9"],["×","o"],["4"],["5"],["6"],["−","o"],["1"],["2"],["3"],["+","o"],["0","w2"],["."],["=","e"]];
const K=document.getElementById("k");
K.innerHTML=layout.map((l,i)=>`<button style="--n:${i}" class="${l[1]||""}" data-k="${l[0]}">${l[0]}</button>`).join("");
let cur="0",prev=null,op=null,fresh=true;
const d=document.getElementById("d"),h=document.getElementById("h"),hist=document.getElementById("hist");
const fmt=n=>isFinite(n)?String(+n.toPrecision(12)):"Error";
const calc=(a,b,o)=>o==="+"?a+b:o==="−"?a-b:o==="×"?a*b:b===0?NaN:a/b;
function show(){d.textContent=cur;d.classList.remove("pop");void d.offsetWidth;d.classList.add("pop");
 h.textContent=prev!==null&&op?fmt(prev)+" "+op:"";
 K.querySelectorAll(".o").forEach(b=>b.classList.toggle("act",b.dataset.k===op&&fresh))}
function log(a,o,b,r){const e=document.createElement("div");e.innerHTML=`<span>${fmt(a)} ${o} ${fmt(b)}</span><b>= ${r}</b>`;hist.prepend(e);while(hist.children.length>5)hist.lastChild.remove()}
function key(k){
 if(k==="=")SND.play("chime");else if(k==="C")SND.play("flip");else SND.play("key",/\d/.test(k)?+k:3);
 if(cur==="Error"&&k!=="C")cur="0";
 if(/\d/.test(k)){if(fresh){cur=k;fresh=false}else if(cur.replace(/[-.]/g,"").length<12)cur=cur==="0"?k:cur+k}
 else if(k==="."){if(fresh){cur="0.";fresh=false}else if(!cur.includes("."))cur+="."}
 else if(k==="C"){cur="0";prev=null;op=null;fresh=true}
 else if(k==="⌫"){cur=!fresh&&cur.length>1?cur.slice(0,-1):"0";if(cur==="-")cur="0"}
 else if(k==="±"){if(cur!=="0")cur=cur[0]==="-"?cur.slice(1):"-"+cur}
 else if(k==="%"){cur=fmt(parseFloat(cur)/100);fresh=true}
 else if(k==="="){if(op&&prev!==null){const b=parseFloat(cur),r=calc(prev,b,op);cur=isNaN(r)?"Error":fmt(r);log(prev,op,b,cur);prev=null;op=null;fresh=true}}
 else{if(op&&prev!==null&&!fresh){const r=calc(prev,parseFloat(cur),op);cur=isNaN(r)?"Error":fmt(r)}
  prev=parseFloat(cur);op=k;fresh=true;if(cur==="Error"){prev=null;op=null}}
 if(cur==="Error")SND.play("lose");show()}
K.addEventListener("click",e=>{const b=e.target.closest("button");if(!b)return;
 const r=b.getBoundingClientRect(),s=document.createElement("span");s.className="rp";const z=Math.max(r.width,r.height);
 s.style.cssText=`width:${z}px;height:${z}px;left:${e.clientX-r.left-z/2}px;top:${e.clientY-r.top-z/2}px`;b.appendChild(s);setTimeout(()=>s.remove(),600);key(b.dataset.k)});
addEventListener("keydown",e=>{const m={"*":"×","/":"÷","-":"−","Enter":"=","Backspace":"⌫","Escape":"C"};let k=m[e.key]||e.key;
 if(/^[0-9.+%=]$/.test(k)||["×","÷","−","⌫","C"].includes(k)){e.preventDefault();key(k);
  const b=K.querySelector(`[data-k="${k}"]`);if(b){b.classList.add("p");setTimeout(()=>b.classList.remove("p"),120)}}});
const dev=document.getElementById("dev");
addEventListener("pointermove",e=>{const x=e.clientX/innerWidth-.5,y=e.clientY/innerHeight-.5;dev.style.transform=`rotateY(${x*10}deg) rotateX(${-y*10}deg)`;dev.style.setProperty("--x",(x+.5)*100+"%");dev.style.setProperty("--y",(y+.5)*100+"%")});
</script><script>
/* back + full-screen controls */
(function(){
 const fs=document.getElementById("fsBtn");
 const de=document.documentElement,can=!!(de.requestFullscreen||de.webkitRequestFullscreen);
 const IN='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5"/></svg>',
       OUT='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M9 4v5H4M15 4v5h5M9 20v-5H4M15 20v-5h5"/></svg>';
 const on=()=>!!(document.fullscreenElement||document.webkitFullscreenElement);
 const paint=()=>{fs.innerHTML=on()?OUT:IN;fs.setAttribute("aria-label",on()?"Exit full screen":"Enter full screen");fs.title=on()?"Exit full screen":"Full screen"};
 if(can){fs.hidden=false;paint();
  fs.onclick=()=>{if(on())(document.exitFullscreen||document.webkitExitFullscreen).call(document);else(de.requestFullscreen||de.webkitRequestFullscreen).call(de)};
  document.addEventListener("fullscreenchange",paint);document.addEventListener("webkitfullscreenchange",paint)}
})();
</script>
<script>
/* butterfly theme: drifting butterflies, perched butterflies, celebration bursts */
(function(){
 const SVG=g=>`<svg viewBox="0 0 24 24"><g class="wl"><path fill="url(#${g})" stroke="rgba(255,255,255,.85)" stroke-width=".5" d="M12 11C10 4 4 2 3 6c-1 4 3 6 6 5-3 1-5 4-4 7 1 3 5 1 7-4z"/></g><g class="wr"><path fill="url(#${g})" stroke="rgba(255,255,255,.85)" stroke-width=".5" d="M12 11c2-7 8-9 9-5 1 4-3 6-6 5 3 1 5 4 4 7-1 3-5 1-7-4z"/></g><path d="M12 7.5v10" stroke="#2a1440" stroke-width="1.2" stroke-linecap="round"/></svg>`;
 const ttlIcon=document.querySelector(".ttl");if(ttlIcon)ttlIcon.insertAdjacentHTML("afterbegin",SVG("cbg"));
 const dev=document.getElementById("dev");
 [["a","cbg"],["b","cbg2"]].forEach(([c,g])=>{const p=document.createElement("div");p.className="perch "+c;p.innerHTML=SVG(g);dev.appendChild(p)});
 if(matchMedia("(prefers-reduced-motion: reduce)").matches)return;
 const sky=document.createElement("div");sky.className="sky";sky.setAttribute("aria-hidden","true");document.body.prepend(sky);
 const n=0,B=[];
 for(let i=0;i<n;i++){const e=document.createElement("div"),s=16+Math.random()*26;e.className="bf";e.style.width=e.style.height=s+"px";e.style.opacity=.35+Math.random()*.5;e.style.setProperty("--f",(.28+Math.random()*.3)+"s");e.innerHTML=SVG(i%2?"cbg":"cbg2");sky.appendChild(e);
  B.push({e,x:Math.random()*innerWidth,y:Math.random()*innerHeight,vx:(Math.random()<.5?-1:1)*(.3+Math.random()*.6),ph:Math.random()*7,r:0})}
 let t=0;(function tick(){t+=.016;const W=innerWidth,H=innerHeight;
  B.forEach(b=>{const vy=Math.sin(t*1.3+b.ph)*.7-.2;b.x+=b.vx;b.y+=vy;
   if(b.x<-60)b.x=W+50;if(b.x>W+60)b.x=-50;if(b.y<-60)b.y=H+50;if(b.y>H+60)b.y=-50;
   b.r+=(Math.atan2(b.vx,-vy)*.6-b.r)*.06;b.e.style.transform=`translate(${b.x}px,${b.y}px) rotate(${b.r}rad)`});
  })();
 function burst(el){if(!el)return;const r=el.getBoundingClientRect(),cx=r.left+r.width/2,cy=r.top+r.height/2;
  for(let i=0;i<9;i++){const e=document.createElement("div"),s=14+Math.random()*20;e.className="bf burst";e.style.cssText=`position:fixed;width:${s}px;height:${s}px;--f:.16s`;e.innerHTML=SVG(i%2?"cbg":"cbg2");document.body.appendChild(e);
   const a=-Math.PI/2+(Math.random()-.5)*2.6,d=120+Math.random()*180,x=Math.cos(a)*d,y=Math.sin(a)*d;
   e.animate([{transform:`translate(${cx}px,${cy}px) scale(.3)`,opacity:1},{transform:`translate(${cx+x*.6}px,${cy+y*.6-20}px) rotate(${x/90}rad) scale(1)`,opacity:1,offset:.5},{transform:`translate(${cx+x}px,${cy+y-90}px) rotate(${x/60}rad) scale(.8)`,opacity:0}],{duration:1400+Math.random()*500,easing:"cubic-bezier(.2,.8,.3,1)"}).onfinish=()=>e.remove()}}
 if(typeof SND!=="undefined"){const play=SND.play;SND.play=(k,a)=>{play(k,a);
  if(k==="chime")burst(document.querySelector('[data-k="="]'));
  if(k==="win")burst(document.getElementById("me"))}}
})();
</script>
<script>
/* When hosted on GitHub Pages, show a link to this project's source repository. */
(function(){const h=location.hostname;if(!/\.github\.io$/.test(h))return;
 const user=h.split(".")[0],repo=location.pathname.split("/").filter(Boolean)[0];if(!repo)return;
 const a=document.createElement("a");a.className="code";a.href=`https://github.com/${user}/${repo}`;a.target="_blank";a.rel="noopener";a.title="View source on GitHub";a.setAttribute("aria-label","View source on GitHub");
 a.innerHTML='<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 .5a11.5 11.5 0 0 0-3.6 22.4c.6.1.8-.3.8-.6v-2c-3.2.7-3.9-1.5-3.9-1.5-.5-1.3-1.3-1.7-1.3-1.7-1-.7.1-.7.1-.7 1.2.1 1.8 1.2 1.8 1.2 1 1.8 2.8 1.3 3.5 1 .1-.8.4-1.3.7-1.6-2.6-.3-5.3-1.3-5.3-5.7 0-1.3.5-2.3 1.2-3.1-.1-.3-.5-1.5.1-3.1 0 0 1-.3 3.3 1.2a11.4 11.4 0 0 1 6 0C17.3 4.7 18.3 5 18.3 5c.6 1.6.2 2.8.1 3.1.8.8 1.2 1.8 1.2 3.1 0 4.4-2.7 5.4-5.3 5.7.4.4.8 1.1.8 2.2v3.2c0 .3.2.7.8.6A11.5 11.5 0 0 0 12 .5z"/></svg>';
 const fs=document.getElementById("fsBtn");fs.parentNode.insertBefore(a,fs)})();
</script>
<script defer src="theme.js"></script>
</body></html>
END_OF_FILE
cat > "$W/calculator/theme.js" <<'END_OF_FILE'
/* =====================================================================
   Color customizer — Divine Marie D. Paredes
   Lets the visitor pick colors for: UI, Highlights, Butterflies, Text.
   The choice is saved in the browser and shared by every page on the
   same site (portfolio + project pages on the same github.io account).
   ===================================================================== */
(function(){
"use strict";
const KEY="dmp-theme";
const GROUPS=[
 {id:"ui",label:"UI",base:"#38bdf8",sw:["#38bdf8","#a78bfa","#34d399","#f472b6","#fb923c","#f87171","#facc15"]},
 {id:"hl",label:"Highlights",base:"#ff9ec7",sw:["#ff9ec7","#c4b5fd","#7dd3fc","#86efac","#fdba74","#fca5a5","#fde68a"]},
 {id:"bf",label:"Butterflies",base:"#ff9ec7",sw:["#ff9ec7","#a78bfa","#7dd3fc","#34d399","#fbbf24","#f87171","#ffffff"]},
 {id:"tx",label:"Text",base:"#ffffff",sw:["#ffffff","#fde7f0","#e0f2fe","#fef3c7","#d9f99d","#ddd6fe","#fecdd3"]}
];
let SAVED={};try{SAVED=JSON.parse(localStorage.getItem(KEY))||{}}catch(e){SAVED={}}
let T={...SAVED},dirty=false; // T = colours on screen (preview), SAVED = colours kept in the browser

/* ---------- color math ---------- */
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));
function parse(str){str=str.trim();let m;
 if(str[0]==="#"){let h=str.slice(1);if(h.length===3||h.length===4)h=h.split("").map(c=>c+c).join("");
  return{r:parseInt(h.slice(0,2),16),g:parseInt(h.slice(2,4),16),b:parseInt(h.slice(4,6),16),a:h.length===8?parseInt(h.slice(6,8),16)/255:1}}
 if((m=str.match(/rgba?\(([^)]+)\)/i))){const p=m[1].split(/[\s,\/]+/).filter(Boolean).map(parseFloat);return{r:p[0],g:p[1],b:p[2],a:p.length>3?p[3]:1}}
 return null}
function toHsl({r,g,b}){r/=255;g/=255;b/=255;const mx=Math.max(r,g,b),mn=Math.min(r,g,b),l=(mx+mn)/2;let h=0,s=0;
 if(mx!==mn){const d=mx-mn;s=l>.5?d/(2-mx-mn):d/(mx+mn);h=mx===r?(g-b)/d+(g<b?6:0):mx===g?(b-r)/d+2:(r-g)/d+4;h*=60}
 return{h,s:s*100,l:l*100}}
function fromHsl(h,s,l){s/=100;l/=100;const k=n=>(n+h/30)%12,a=s*Math.min(l,1-l),f=n=>l-a*Math.max(-1,Math.min(k(n)-3,Math.min(9-k(n),1)));
 return{r:Math.round(f(0)*255),g:Math.round(f(8)*255),b:Math.round(f(4)*255)}}
const hex=c=>"#"+[c.r,c.g,c.b].map(v=>clamp(Math.round(v),0,255).toString(16).padStart(2,"0")).join("");
const out=(c,a)=>a<1?`rgba(${c.r},${c.g},${c.b},${+a.toFixed(3)})`:hex(c);
const mix=(a,b,k)=>({r:a.r+(b.r-a.r)*k,g:a.g+(b.g-a.g)*k,b:a.b+(b.b-a.b)*k});
const BG={r:3,g:10,b:28};
const SKY=toHsl(parse("#38bdf8")),PINK=toHsl(parse("#ff9ec7"));

/* shift a color from its family (base) onto the chosen target, keeping its relative shade */
function shift(o,base,target){const dl=clamp(target.l-base.l,-28,18);
 const nl=clamp(o.l+dl*(o.l/base.l),4,97),ns=target.s<4?0:clamp(target.s*(o.s/base.s),0,100);
 return fromHsl(target.h,ns,nl)}
const fam=o=>(o.s>=35&&o.h>=180&&o.h<=232&&o.l>=16)?"sky":(o.s>=35&&(o.h>=295||o.h<=10)&&o.l>=30)?"pink":null;

/* map one color. ctx: "auto" | "bf" | "text" (text = a text colour property) */
function mapColor(c,ctx){const o=toHsl(c),f=fam(o);
 if(ctx==="bf"){if(!T.bf||!f)return null;const t=toHsl(parse(T.bf));
  return f==="pink"?shift(o,PINK,t):shift(o,SKY,{h:t.h,s:t.s,l:clamp(t.l+12,0,92)})}
 if(f==="sky"&&T.ui)return shift(o,SKY,toHsl(parse(T.ui)));
 if(f==="pink"&&T.hl)return shift(o,PINK,toHsl(parse(T.hl)));
 if(ctx==="text"&&T.tx&&o.s<=50&&o.l>=60){const t=parse(T.tx);return o.l>=93?t:mix(t,BG,clamp((100-o.l)/100*1.25,0,.6))}
 return null}
const RX=/#[0-9a-f]{3,8}\b|rgba?\([^)]+\)/gi;
function mapValue(v,ctx){return v.replace(RX,s=>{const c=parse(s);if(!c||isNaN(c.r))return s;const m=mapColor(c,ctx);return m?out(m,c.a):s})}

/* ---------- apply to stylesheets ---------- */
const ORIG=new Map(); // CSSStyleDeclaration -> {prop: original}
const BF_SEL=/\.cb\b|#bfc|\.bf\b|\.perch/;
const TEXT_PROPS=/^(color|-webkit-text-fill-color|--mut|--tx|caret-color)$/;
function walk(rules,fn){for(const r of rules){if(r.style)fn(r);if(r.cssRules)walk(r.cssRules,fn)}}
function applyCSS(){for(const sh of document.styleSheets){let rules;
  if(sh.ownerNode&&sh.ownerNode.id==="theme-ui-css")continue;
  try{rules=sh.cssRules}catch(e){continue}
  walk(rules,r=>{const st=r.style;let o=ORIG.get(st);
   if(!o){o={};for(let i=0;i<st.length;i++){const p=st[i],v=st.getPropertyValue(p);if(RX.test(v))o[p]=v;RX.lastIndex=0}ORIG.set(st,o)}
   const sel=r.selectorText||"",bf=BF_SEL.test(sel),clip=/text/.test(st.getPropertyValue("-webkit-background-clip")+st.getPropertyValue("background-clip"));
   for(const p in o){const ctx=bf?"bf":(TEXT_PROPS.test(p)||(clip&&/^background/.test(p)))?"text":"auto";
    const nv=mapValue(o[p],ctx);if(nv!==st.getPropertyValue(p))st.setProperty(p,nv,st.getPropertyPriority(p))}})}}

/* ---------- inline SVG attributes and inline custom properties ---------- */
let ATTR=null;
function applyAttrs(){
 if(!ATTR){ATTR=[];
  document.querySelectorAll("stop[stop-color],[fill^='#'],[stroke^='#']").forEach(el=>{["stop-color","fill","stroke"].forEach(a=>{const v=el.getAttribute(a);if(v&&RX.test(v))ATTR.push({el,a,v,bf:!!el.closest("linearGradient[id^='cbg'],.cb,.bf,.perch")});RX.lastIndex=0})});
  document.querySelectorAll("[style*='--c']").forEach(el=>{["--c1","--c2"].forEach(p=>{const v=el.style.getPropertyValue(p);if(v)ATTR.push({el,p,v})})})}
 ATTR.forEach(x=>{if(x.a)x.el.setAttribute(x.a,mapValue(x.v,x.bf?"bf":"auto"));else x.el.style.setProperty(x.p,mapValue(x.v,"auto"))})}

function apply(){applyCSS();applyAttrs();paint();window.dispatchEvent(new CustomEvent("themechange"))}

/* ---------- public helpers for canvas / 3D code ---------- */
window.THEME={
 c(str,ctx){const c=parse(str);if(!c)return str;const m=mapColor(c,ctx||"auto");return m?out(m,c.a):str},
 hex(n,ctx){const s=typeof n==="number"?"#"+n.toString(16).padStart(6,"0"):n,c=parse(s),m=mapColor(c,ctx||"auto");return m?hex(m):hex(c)},
 get:()=>({...T}),saved:()=>({...SAVED})
};

/* ---------- panel ---------- */
const css=`
#thBtn{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(18px + env(safe-area-inset-bottom,0px));z-index:120;width:52px;height:52px;border-radius:50%;border:1px solid rgba(255,255,255,.25);background:conic-gradient(from 0deg,#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);box-shadow:0 8px 24px rgba(0,0,0,.45),inset 0 0 0 4px rgba(3,10,28,.55);cursor:pointer;display:grid;place-items:center;transition:transform .25s}
#thBtn:hover{transform:rotate(30deg) scale(1.06)}
#thBtn svg{width:24px;height:24px;filter:drop-shadow(0 1px 2px rgba(0,0,0,.6))}
#thPanel{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(82px + env(safe-area-inset-bottom,0px));z-index:120;width:min(356px,calc(100vw - 36px));max-height:calc(100dvh - 120px);overflow:auto;padding:18px 18px 14px;border-radius:22px;background:rgba(6,18,42,.92);border:1px solid rgba(255,255,255,.14);box-shadow:0 24px 60px rgba(0,0,0,.6);color:#eaf3ff;font:14px/1.4 "Segoe UI",Roboto,system-ui,sans-serif;transform-origin:left bottom;transition:transform .3s cubic-bezier(.2,.8,.2,1),opacity .25s}
#thPanel[hidden]{display:block;opacity:0;transform:scale(.85) translateY(10px);pointer-events:none;visibility:hidden}
#thPanel h4{margin:0 0 12px;font-size:15px;font-weight:700;letter-spacing:.02em}
.th-row{margin-bottom:14px}.th-row b{display:block;font-size:11px;letter-spacing:.16em;text-transform:uppercase;color:#9fb3d1;margin-bottom:7px;font-weight:600}
.th-sw{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.th-sw button,.th-sw label{width:30px;height:30px;border-radius:50%;border:2px solid rgba(255,255,255,.18);padding:0;cursor:pointer;position:relative;transition:transform .15s,border-color .15s;flex:none}
.th-sw button:hover,.th-sw label:hover{transform:scale(1.12)}
.th-sw .on{border-color:#fff;box-shadow:0 0 0 3px rgba(255,255,255,.25)}
.th-sw label{background:conic-gradient(#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);overflow:hidden}
.th-sw label input{position:absolute;inset:0;opacity:0;width:100%;height:100%;cursor:pointer;border:0;padding:0}
.th-foot{display:flex;justify-content:space-between;align-items:center;gap:10px;padding-top:4px;border-top:1px solid rgba(255,255,255,.1);margin-top:4px}
.th-foot small{color:#8aa0c2;font-size:12px}
.th-foot small{flex:1}.th-foot small.dirty{color:#fcd34d}.th-foot small.ok{color:#6ee7b7}
.th-foot button{border:1px solid rgba(255,255,255,.25);background:transparent;color:#eaf3ff;border-radius:50px;padding:7px 14px;cursor:pointer;font:inherit;font-size:13px;margin-top:10px}
.th-foot button:hover{background:rgba(255,255,255,.08)}
.th-foot #thSave{background:linear-gradient(135deg,#34d399,#38bdf8);color:#03122b;border:0;font-weight:700;padding:8px 18px;box-shadow:0 4px 0 #0e7490;transition:transform .1s,box-shadow .1s,opacity .2s}
.th-foot #thSave:active{transform:translateY(3px);box-shadow:0 1px 0 #0e7490}
.th-foot #thSave:disabled{opacity:.4;cursor:default;box-shadow:none}
`;
function build(){
 const s=document.createElement("style");s.id="theme-ui-css";s.textContent=css;document.head.appendChild(s);
 const b=document.createElement("button");b.id="thBtn";b.type="button";b.title="Customize colors";b.setAttribute("aria-label","Customize colors");b.setAttribute("aria-expanded","false");
 b.innerHTML='<svg viewBox="0 0 24 24" fill="#fff"><path d="M12 3a9 9 0 0 0 0 18c1.1 0 1.8-.8 1.8-1.7 0-.5-.2-.8-.5-1.2-.3-.3-.5-.7-.5-1.1 0-.9.8-1.7 1.7-1.7h2A4.5 4.5 0 0 0 21 10.8C21 6.5 17 3 12 3zM6.5 12a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3-4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm5 0a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3 4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3z"/></svg>';
 const p=document.createElement("div");p.id="thPanel";p.hidden=true;p.setAttribute("role","dialog");p.setAttribute("aria-label","Customize colors");
 p.innerHTML="<h4>Customize colors</h4>"+GROUPS.map(g=>`<div class="th-row" data-g="${g.id}"><b>${g.label}</b><div class="th-sw">${
   g.sw.map((c,i)=>`<button type="button" data-c="${i?c:""}" style="background:${c}" title="${i?c:"Default"}" aria-label="${g.label} ${i?c:"default"}"></button>`).join("")
  }<label title="Pick any color" aria-label="${g.label} custom color"><input type="color" value="${g.base}"></label></div></div>`).join("")+
  '<div class="th-foot"><small id="thMsg">Saved on this device</small><button type="button" id="thReset">Reset</button><button type="button" id="thSave" disabled>Save</button></div>';
 document.body.append(b,p);
 const close=()=>{p.hidden=true;b.setAttribute("aria-expanded","false");if(dirty){T={...SAVED};dirty=false;apply()}}; // closing without saving = undo the preview
 b.onclick=e=>{e.stopPropagation();if(p.hidden){p.hidden=false;b.setAttribute("aria-expanded","true")}else close()};
 document.addEventListener("pointerdown",e=>{if(!p.hidden&&!p.contains(e.target)&&e.target!==b&&!b.contains(e.target))close()});
 document.addEventListener("keydown",e=>{if(e.key==="Escape"&&!p.hidden){close();b.focus()}});
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g;
  row.querySelectorAll("button").forEach(btn=>btn.onclick=()=>set(g,btn.dataset.c||null));
  const inp=row.querySelector("input");inp.addEventListener("input",()=>set(g,inp.value))});
 p.querySelector("#thReset").onclick=()=>{T={};mark();paint();apply()};
 p.querySelector("#thSave").onclick=()=>{SAVED={...T};save();dirty=false;paint();const m=p.querySelector("#thMsg");m.textContent="Saved ✓";m.className="ok";setTimeout(()=>{if(!dirty){m.textContent="Saved on this device";m.className=""}},1600)};
}
function paint(){const p=document.getElementById("thPanel");if(!p)return;
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g,v=(T[g]||"").toLowerCase();let hit=false;
  row.querySelectorAll("button").forEach(btn=>{const on=(btn.dataset.c||"")===v;btn.classList.toggle("on",on);hit=hit||on});
  const lab=row.querySelector("label");lab.classList.toggle("on",!hit&&!!v);if(v){lab.querySelector("input").value=v;if(!hit)lab.style.background=v}else lab.style.background=""});
 const sv=p.querySelector("#thSave"),m=p.querySelector("#thMsg");sv.disabled=!dirty;if(dirty){m.textContent="Unsaved changes";m.className="dirty"}else if(m.className!=="ok"){m.textContent="Saved on this device";m.className=""}}
const same=(a,b)=>["ui","hl","bf","tx"].every(k=>(a[k]||"")===(b[k]||""));
function mark(){dirty=!same(T,SAVED)}
let raf=0;
function set(g,v){if(v)T[g]=v;else delete T[g];mark();paint();cancelAnimationFrame(raf);raf=requestAnimationFrame(apply)}
function save(){try{localStorage.setItem(KEY,JSON.stringify(T))}catch(e){}}
addEventListener("storage",e=>{if(e.key!==KEY)return;try{SAVED=JSON.parse(e.newValue)||{}}catch(_){SAVED={}}if(!dirty){T={...SAVED};apply()}});

function start(){build();apply()}
if(document.readyState==="loading")document.addEventListener("DOMContentLoaded",start);else start();
})();
END_OF_FILE
cat > "$W/rock-paper-scissors/README.md" <<'END_OF_FILE'
# Rock Paper Scissors

An animated Rock Paper Scissors game against the computer, with a countdown, flipping cards, score and win streak tracking, and a butterfly theme.
Part of the portfolio of Divine Marie D. Paredes.

**Live:** https://__USER__.github.io/rock-paper-scissors/
**Portfolio:** https://__USER__.github.io/__CV__/

Built with HTML, CSS and JavaScript (no libraries).
END_OF_FILE
cat > "$W/rock-paper-scissors/index.html" <<'END_OF_FILE'
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><link rel="icon" href="data:,"><title>Rock Paper Scissors | Divine Marie D. Paredes</title>
<meta name="claude:search" content="Animated 3D Rock Paper Scissors game in dark blue: countdown, flipping cards, confetti on a win, win streak and score tracking against the computer. Part of Divine Marie D. Paredes' portfolio.">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<style>
:root{--bg:#030a1c;--line:rgba(125,211,252,.22);--sky:#38bdf8;--sky2:#7dd3fc;--mut:#a9bedd;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*,*::before,*::after{box-sizing:inherit}
body{margin:0;min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;background:var(--bg);color:#fff;font-family:"Segoe UI",Roboto,system-ui,sans-serif;padding:20px;overflow-x:hidden;perspective:1200px}
.bg{position:fixed;inset:0;z-index:-1;overflow:hidden;perspective:600px;background:radial-gradient(circle at 50% 0,#0b2a5c,transparent 65%)}
.bg i{position:absolute;border-radius:50%;-webkit-mask-image:radial-gradient(closest-side,#000,transparent);mask-image:radial-gradient(closest-side,#000,transparent);opacity:.4;animation:dr 14s ease-in-out infinite alternate}
.bg i:nth-child(1){width:42vmax;height:42vmax;background:#0ea5e9;left:-12vmax;top:-12vmax}
.bg i:nth-child(2){width:34vmax;height:34vmax;background:#1d4ed8;right:-10vmax;bottom:-8vmax;animation-delay:-5s}
@keyframes dr{to{transform:translate(7vmax,5vmax) scale(1.2)}}
.floor{position:absolute;left:-50%;right:-50%;bottom:-10%;height:60%;transform:rotateX(72deg);transform-origin:bottom;background-image:linear-gradient(rgba(56,189,248,.3) 1px,transparent 1px),linear-gradient(90deg,rgba(56,189,248,.3) 1px,transparent 1px);background-size:60px 60px;animation:fm 3s linear infinite;mask-image:linear-gradient(to top,#000,transparent 85%);-webkit-mask-image:linear-gradient(to top,#000,transparent 85%)}
@keyframes fm{to{background-position:0 60px}}
.back{display:inline-flex;align-items:center;gap:8px;padding:12px 24px;border-radius:50px;background:linear-gradient(135deg,#0284c7,#38bdf8);color:#03122b;text-decoration:none;font-weight:700;box-shadow:0 5px 0 #075985;transition:transform .1s,box-shadow .1s;margin-bottom:22px;animation:drop .7s cubic-bezier(.2,.8,.2,1) both}
.back:hover{transform:translateY(-2px)}.back:active{transform:translateY(4px);box-shadow:0 1px 0 #075985}
@keyframes drop{from{opacity:0;transform:translateY(-30px)}}
.dev{position:relative;border-radius:32px;background:linear-gradient(160deg,rgba(16,44,92,.9),rgba(5,16,40,.95));border:1px solid var(--line);box-shadow:0 50px 90px rgba(0,0,0,.6),0 0 60px rgba(56,189,248,.12),inset 0 1px 0 rgba(255,255,255,.15);transform-style:preserve-3d;transition:transform .2s ease-out;animation:rise .9s cubic-bezier(.2,.8,.2,1) .1s both}
.dev::before{content:"";position:absolute;inset:0;border-radius:inherit;background:radial-gradient(320px circle at var(--x,50%) var(--y,0%),rgba(125,211,252,.18),transparent 60%);pointer-events:none}
@keyframes rise{from{opacity:0;transform:translateY(60px) rotateX(25deg) scale(.92)}}
h1{font-size:.8rem;letter-spacing:.3em;text-transform:uppercase;color:var(--sky);margin:0 0 14px;text-align:center;font-weight:600}

body{text-align:center}
.dev{width:min(560px,100%);padding:26px}
h2{font-size:clamp(1.7rem,5vw,2.3rem);margin:0 0 4px;letter-spacing:-.02em}h2 span{color:var(--sky)}
.sub{color:var(--mut);margin:0 0 18px}
.sc{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-bottom:20px}
.sc div{background:#020814;border:1px solid var(--line);border-radius:16px;padding:8px 4px}
.sc b{display:block;font-size:1.6rem;color:var(--sky);line-height:1.2}.sc small{color:var(--mut);font-size:.72rem}
.sc b.bump{animation:bump .5s cubic-bezier(.2,.8,.2,1)}
@keyframes bump{40%{transform:scale(1.5);color:#fff}}
.arena{display:grid;grid-template-columns:1fr auto 1fr;align-items:center;gap:10px;margin-bottom:16px;perspective:900px}
.card{position:relative;height:150px;transform-style:preserve-3d;transition:transform .7s cubic-bezier(.2,.8,.2,1)}
.card .s{position:absolute;inset:0;backface-visibility:hidden;-webkit-backface-visibility:hidden;border-radius:22px;display:flex;flex-direction:column;align-items:center;justify-content:center;border:1px solid var(--line);font-size:4.6rem;box-shadow:0 20px 40px rgba(0,0,0,.4)}
.card .bk{background:repeating-linear-gradient(45deg,#0c2650,#0c2650 10px,#0f3166 10px,#0f3166 20px);font-size:2.4rem;color:var(--sky2)}
.card .fr{background:linear-gradient(160deg,#124a96,#0a2a5c);transform:rotateY(180deg)}
.card small{font-size:.7rem;letter-spacing:.2em;text-transform:uppercase;color:var(--sky2);margin-top:4px}
.card.show{transform:rotateY(180deg)}
.card.bounce{animation:bn .6s ease-in-out infinite}
@keyframes bn{50%{transform:translateY(-22px) rotate(-6deg)}}
.card.win .fr{box-shadow:0 0 40px #34d399,0 20px 40px rgba(0,0,0,.4);border-color:#34d399}
.card.lose .fr{opacity:.6}
.vs{font-weight:800;color:var(--sky2);font-size:1.2rem}
#cd{position:absolute;left:0;right:0;top:34px;font-size:5.5rem;font-weight:800;color:#fff;text-shadow:0 0 40px var(--sky);pointer-events:none;opacity:0}
#cd.go{animation:cd .6s ease-out}
@keyframes cd{0%{opacity:0;transform:scale(2.4)}30%{opacity:1}100%{opacity:0;transform:scale(.7)}}
#res{min-height:2.2em;font-size:1.35rem;font-weight:700;margin-bottom:14px}
#res.pop{animation:rs .5s cubic-bezier(.2,.8,.2,1)}
@keyframes rs{from{opacity:0;transform:translateY(16px) scale(.8)}}
.winc{color:#34d399;text-shadow:0 0 24px #34d399}.losec{color:#fb7185}.drawc{color:var(--sky2)}
.pick{display:flex;gap:12px;justify-content:center}
.pick button{width:104px;height:104px;border:0;border-radius:26px;background:linear-gradient(180deg,#1a4280,#12305f);box-shadow:0 8px 0 #0a1f40,0 14px 20px rgba(0,0,0,.4),inset 0 1px 0 rgba(255,255,255,.2);color:#fff;font-size:2.7rem;cursor:pointer;transition:transform .12s,box-shadow .12s,background .2s;opacity:0;animation:kin .6s cubic-bezier(.2,.8,.2,1) forwards;animation-delay:calc(var(--n)*100ms + 500ms)}
@keyframes kin{from{opacity:0;transform:translateY(40px) rotateX(-50deg)}to{opacity:1}}
.pick button span{display:block;font-size:.7rem;letter-spacing:.12em;text-transform:uppercase;margin-top:2px}
.pick button:hover{transform:translateY(-6px) scale(1.05);background:linear-gradient(180deg,#0e86c9,#0369a1)}
.pick button:active{transform:translateY(6px);box-shadow:0 2px 0 #0a1f40}
.pick button:disabled{opacity:.5;pointer-events:none}
.rs{margin-top:20px;background:transparent;border:1px solid var(--sky);color:#fff;padding:10px 22px;border-radius:30px;cursor:pointer;font:inherit;transition:.2s}.rs:hover{background:var(--sky);color:#03122b}
canvas{position:fixed;inset:0;pointer-events:none;z-index:20;width:100%;height:100%}
body.hit{animation:hit .4s}
@keyframes hit{25%{transform:translateX(-10px)}75%{transform:translateX(10px)}}
@media(max-width:480px){.pick button{width:88px;height:88px}.card{height:120px}.card .s{font-size:3.6rem}}
@media(prefers-reduced-motion:reduce){*{animation-duration:.01ms!important}}
.hts{position:fixed;inset:0;z-index:-1;pointer-events:none;overflow:hidden}
.ht{position:absolute;bottom:-40px;left:var(--x);width:var(--s);height:var(--s);background:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M12 21C5 15 2 11.5 2 8a5 5 0 0 1 10-1 5 5 0 0 1 10 1c0 3.5-3 7-10 13z' fill='%23ff9ec7'/%3E%3C/svg%3E") center/contain no-repeat;opacity:0;animation:hup var(--d) linear infinite;animation-delay:var(--dl)}
@keyframes hup{0%{transform:translateY(0) translateX(0) scale(.6);opacity:0}10%{opacity:.45}50%{transform:translateY(-55vh) translateX(24px) scale(1)}100%{transform:translateY(-110vh) translateX(-18px) scale(.8);opacity:0}}
.pick button:nth-child(1){background:linear-gradient(180deg,#a99bf8,#6d5fe0);box-shadow:0 8px 0 #3f35a3,0 14px 20px rgba(0,0,0,.4),inset 0 1px 0 rgba(255,255,255,.3)}
.pick button:nth-child(2){background:linear-gradient(180deg,#5ccbfa,#0ea5e9);box-shadow:0 8px 0 #0a6aa0,0 14px 20px rgba(0,0,0,.4),inset 0 1px 0 rgba(255,255,255,.3)}
.pick button:nth-child(3){background:linear-gradient(180deg,#ffb3d1,#ff7ab0);box-shadow:0 8px 0 #b63f78,0 14px 20px rgba(0,0,0,.4),inset 0 1px 0 rgba(255,255,255,.3)}
.pick button:hover{filter:brightness(1.1)}
#bfc{position:fixed;left:0;top:0;width:0;height:0;pointer-events:none;z-index:90}
.cb{position:absolute;left:0;top:0;will-change:transform;filter:drop-shadow(0 0 7px rgba(255,158,199,.8))}
.cb svg{width:100%;height:100%;display:block;overflow:visible;animation:cf .7s ease-in-out infinite}
.cb.mv svg{animation-duration:.22s}
@keyframes cf{50%{transform:scaleX(.45)}}
.cb path{fill:url(#cbg);stroke:#fff;stroke-width:.8;stroke-linejoin:round;stroke-opacity:.9}
.cb.fl path{fill:url(#cbg2)}
.cb.big{filter:drop-shadow(0 0 14px rgba(255,158,199,1)) brightness(1.15)}
@media(hover:hover){*{cursor:none!important}input,textarea{cursor:text!important}}
@media(hover:none){#bfc{display:none}}

/* ===== full-screen project layout ===== */
html,body{height:100%}
body{min-height:100dvh;padding:88px 20px 24px;overflow-x:hidden;overflow-y:auto}
.topbar{position:fixed;top:0;left:0;right:0;z-index:50;display:flex;align-items:center;justify-content:space-between;gap:12px;padding:calc(env(safe-area-inset-top,0px) + 16px) clamp(14px,3vw,32px) 14px;background:linear-gradient(180deg,rgba(3,10,28,.9) 40%,rgba(3,10,28,0));pointer-events:none}
.topbar>*{pointer-events:auto}
.topbar .back{margin:0;padding:11px 22px}
.topbar .back svg{width:18px;height:18px;transition:transform .2s}
.topbar .back:hover svg{transform:translateX(-4px)}
.ttl{flex:1;text-align:center;font-size:.78rem;letter-spacing:.32em;text-transform:uppercase;color:var(--sky2);font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fs{width:46px;height:46px;flex:none;border-radius:50%;border:1px solid var(--line);background:rgba(8,28,62,.75);color:#bfe9ff;display:grid;place-items:center;cursor:pointer;transition:background .2s,transform .1s}
.fs:hover{background:rgba(14,60,120,.9)}.fs:active{transform:scale(.92)}
.fs svg{width:20px;height:20px}.fs[hidden]{display:none}
.fs:not([hidden])~.sp{display:none}.sp{width:46px;flex:none}
@media(max-width:560px){.ttl{display:none}.topbar .back{padding:11px 16px}}

@media(min-width:481px){
.dev{width:min(860px,96vw);padding:clamp(22px,3.5vh,36px)}
h2{font-size:clamp(2rem,5vh,3rem)}
.card{height:clamp(150px,27vh,250px)}
.s{font-size:clamp(4.6rem,10vh,7.5rem)}
.pick button{width:clamp(104px,14vh,140px);height:clamp(104px,14vh,140px);font-size:clamp(2.7rem,5.5vh,3.6rem)}
}
/* ===== butterfly theme ===== */
.sky{position:fixed;inset:0;z-index:0;pointer-events:none;overflow:hidden}
.dev{z-index:1}
.bf{position:absolute;left:0;top:0;will-change:transform;filter:drop-shadow(0 0 10px rgba(255,158,199,.45))}
.bf svg,.perch svg{width:100%;height:100%;overflow:visible;display:block}
.bf .wl,.bf .wr{transform-box:view-box;transform-origin:12px 12px;animation:flap var(--f,.45s) ease-in-out infinite alternate}
.bf .wr{animation-name:flapr}
@keyframes flap{to{transform:scaleX(.25) skewY(-6deg)}}
@keyframes flapr{to{transform:scaleX(.25) skewY(6deg)}}
.bf.burst{z-index:80}
.perch{position:absolute;width:46px;height:46px;z-index:3;pointer-events:none;filter:drop-shadow(0 0 12px rgba(255,158,199,.6))}
.perch.a{top:-24px;right:26px;transform:rotate(18deg)}.perch.b{top:-17px;left:30px;width:34px;height:34px;transform:rotate(-24deg)}
.perch .wl,.perch .wr{transform-box:view-box;transform-origin:12px 12px;animation:rest 3.2s ease-in-out infinite}
.perch .wr{animation-name:restr}.perch.b .wl,.perch.b .wr{animation-delay:-1.4s}
@keyframes rest{0%,70%,100%{transform:none}78%,92%{transform:scaleX(.3) skewY(-6deg)}85%{transform:scaleX(.9)}}
@keyframes restr{0%,70%,100%{transform:none}78%,92%{transform:scaleX(.3) skewY(6deg)}85%{transform:scaleX(.9)}}
.dev{border-color:rgba(255,158,199,.3);box-shadow:0 50px 90px rgba(0,0,0,.6),0 0 70px rgba(255,158,199,.14),0 0 60px rgba(56,189,248,.12),inset 0 1px 0 rgba(255,255,255,.15)}
.topbar .back{background:linear-gradient(135deg,#ff9ec7,#7dd3fc);color:#1a0b2e;box-shadow:0 5px 0 #b8487a}
.topbar .back:active{box-shadow:0 1px 0 #b8487a}
.ttl{display:flex;align-items:center;justify-content:center;gap:10px;color:#ffc2dc}
.ttl svg{width:22px;height:22px;flex:none;filter:drop-shadow(0 0 6px rgba(255,158,199,.7))}
@media(max-width:560px){.ttl{display:none}}
@media(prefers-reduced-motion:reduce){.sky{display:none}}

.topbar .code{width:46px;height:46px;flex:none;border-radius:50%;border:1px solid var(--line);background:rgba(8,28,62,.75);color:#ffc2dc;display:grid;place-items:center;transition:background .2s}
.topbar .code:hover{background:rgba(14,60,120,.9)}.topbar .code svg{width:20px;height:20px}
.topbar:has(.code) .ttl{margin-right:-58px}
</style><style>.bg i{animation:none}</style></head><body><svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs><linearGradient id="cbg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ffc2dc"/><stop offset="1" stop-color="#38bdf8"/></linearGradient><linearGradient id="cbg2" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#bfe9ff"/><stop offset="1" stop-color="#ff9ec7"/></linearGradient></defs></svg>
<div class="bg"><i></i><i></i><div class="floor"></div></div><canvas id="cf"></canvas>
<header class="topbar">
 <a class="back" href="https://__USER__.github.io/__CV__/#works" id="backBtn" aria-label="Back to CV"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M19 12H5M12 19l-7-7 7-7"/></svg><span>Back to CV</span></a>
 <div class="ttl">Works · 02 / 02</div>
 <button class="fs" id="fsBtn" type="button" aria-label="Enter full screen" title="Full screen" hidden></button><span class="sp"></span>
</header>
<div class="dev" id="dev"><h2>Rock <span>Paper</span> Scissors</h2><p class="sub">Beat the computer. Pick your move!</p>
<div class="sc"><div><b id="w">0</b><small>Wins</small></div><div><b id="d">0</b><small>Draws</small></div><div><b id="l">0</b><small>Losses</small></div><div><b id="st">0</b><small>Streak 🔥</small></div></div>
<div class="arena" style="position:relative"><div class="card" id="me"><div class="s bk">?</div><div class="s fr"><span id="mi">✊</span><small>You</small></div></div><div class="vs">VS</div><div class="card" id="pc"><div class="s bk">?</div><div class="s fr"><span id="pi">✊</span><small>Computer</small></div></div><div id="cd">3</div></div>
<div id="res">Choose rock, paper or scissors</div>
<div class="pick"><button style="--n:0" data-m="0">✊<span>Rock</span></button><button style="--n:1" data-m="1">✋<span>Paper</span></button><button style="--n:2" data-m="2">✌️<span>Scissors</span></button></div>
<button class="rs" id="rs">Reset score</button></div>
<script>
const SND=(()=>{let ac,mg,on=true;const init=()=>{if(ac){if(ac.state==="suspended")ac.resume();return}try{ac=new(window.AudioContext||window.webkitAudioContext)();mg=ac.createGain();mg.gain.value=.55;mg.connect(ac.destination)}catch(e){}};
const T=(f,t=0,d=.15,ty="sine",v=.15,f2)=>{if(!ac||!on)return;const o=ac.createOscillator(),g=ac.createGain(),s=ac.currentTime+t;o.type=ty;o.frequency.setValueAtTime(f,s);if(f2)o.frequency.exponentialRampToValueAtTime(f2,s+d);g.gain.setValueAtTime(0,s);g.gain.linearRampToValueAtTime(v,s+.008);g.gain.exponentialRampToValueAtTime(.0001,s+d);o.connect(g);g.connect(mg);o.start(s);o.stop(s+d+.05)};
const N=(t=0,d=.3,f0=800,f1=3000,v=.12,q=2)=>{if(!ac||!on)return;const n=Math.floor(ac.sampleRate*d),b=ac.createBuffer(1,n,ac.sampleRate),a=b.getChannelData(0);for(let i=0;i<n;i++)a[i]=Math.random()*2-1;const s=ac.createBufferSource();s.buffer=b;const bp=ac.createBiquadFilter();bp.type="bandpass";bp.Q.value=q;const s0=ac.currentTime+t;bp.frequency.setValueAtTime(f0,s0);bp.frequency.exponentialRampToValueAtTime(f1,s0+d);const g=ac.createGain();g.gain.setValueAtTime(0,s0);g.gain.linearRampToValueAtTime(v,s0+d*.3);g.gain.exponentialRampToValueAtTime(.0001,s0+d);s.connect(bp);bp.connect(g);g.connect(mg);s.start(s0)};
const S={click:()=>{T(880,0,.09,"sine",.12,1320);T(1320,.05,.1,"sine",.08)},hover:()=>T(1500,0,.04,"sine",.035),
whoosh:()=>N(0,.55,300,2600,.16,1.2),chime:()=>[1046,1318,1568,2093].forEach((f,i)=>{T(f,i*.07,.5,"triangle",.09);T(f*2,i*.07,.3,"sine",.03)}),
heart:()=>{T(110,0,.18,"sine",.35,55);T(100,.17,.22,"sine",.3,50)},flutter:()=>{for(let i=0;i<5;i++)N(i*.07,.08,2500,3500,.07,3)},
flip:()=>{N(0,.16,600,2200,.1,1);T(700,0,.08,"sine",.06,1000)},
bell:(i=0)=>{const f=[523,587,659,784,880,1047,1175][i%7];T(f,0,.9,"sine",.15);T(f*2.4,0,.5,"sine",.05);T(f*3,0,.3,"sine",.03)},
win:()=>[523,659,784,1046,1318].forEach((f,i)=>T(f,i*.09,.45,"triangle",.14)),lose:()=>{T(330,0,.25,"sawtooth",.07,220);T(247,.22,.35,"sawtooth",.06,165)},
draw:()=>{T(523,0,.18,"sine",.1);T(523,.2,.18,"sine",.1)},tick:h=>T(h?1100:700,0,.1,"square",.05),key:(i=0)=>T(600+i*40,0,.07,"triangle",.1,900)};
return{init,play:(n,a)=>{init();S[n]&&S[n](a)}}})();
["pointerdown","keydown","touchstart"].forEach(ev=>addEventListener(ev,()=>SND.init(),{passive:true}));

const E=["✊","✋","✌️"],N=["Rock","Paper","Scissors"],s={w:0,d:0,l:0,st:0};let lock=false;
const $=i=>document.getElementById(i),btns=[...document.querySelectorAll(".pick button")];
const sleep=t=>new Promise(r=>setTimeout(r,t));
function bump(id){const e=$(id);e.textContent=s[id];e.classList.remove("bump");void e.offsetWidth;e.classList.add("bump")}
async function play(m){if(lock)return;lock=true;btns.forEach(b=>b.disabled=true);
 const me=$("me"),pc=$("pc");[me,pc].forEach(c=>c.className="card");$("res").className="";$("res").textContent="Get ready…";
 [me,pc].forEach(c=>c.classList.add("bounce"));
 for(const n of ["3","2","1"]){SND.play("tick",n==="1");const c=$("cd");c.textContent=n;c.classList.remove("go");void c.offsetWidth;c.classList.add("go");await sleep(600)}
 [me,pc].forEach(c=>c.classList.remove("bounce"));
 const c=Math.floor(Math.random()*3);SND.play("flip");$("mi").textContent=E[m];$("pi").textContent=E[c];me.classList.add("show");await sleep(250);pc.classList.add("show");await sleep(500);
 const r=m===c?"d":(m-c+3)%3===1?"w":"l";s[r]++;SND.play(r==="w"?"win":r==="l"?"lose":"draw");
 if(r==="w"){s.st++;me.classList.add("win");pc.classList.add("lose");boom()}else if(r==="l"){s.st=0;pc.classList.add("win");me.classList.add("lose");document.body.classList.remove("hit");void document.body.offsetWidth;document.body.classList.add("hit")}
 ["w","d","l","st"].forEach(k=>{if(k===r||k==="st")bump(k)});
 const t=$("res");t.className="pop "+{w:"winc",l:"losec",d:"drawc"}[r];
 t.textContent=r==="w"?"🎉 You win! "+N[m]+" beats "+N[c]:r==="l"?"You lose. "+N[c]+" beats "+N[m]:"🤝 It's a draw!";
 btns.forEach(b=>b.disabled=false);lock=false}
btns.forEach(b=>b.onclick=()=>{SND.play("click");play(+b.dataset.m)});
addEventListener("keydown",e=>{const i={r:0,p:1,s:2,1:0,2:1,3:2}[e.key.toLowerCase()];if(i!==undefined)play(i)});
$("rs").onclick=()=>{if(lock)return;s.w=s.d=s.l=s.st=0;["w","d","l","st"].forEach(k=>$(k).textContent=0);$("res").className="";$("res").textContent="Choose rock, paper or scissors";["me","pc"].forEach(i=>$(i).className="card")};
// confetti
const cf=$("cf"),cx=cf.getContext("2d");let ps=[],run=false;
function boom(){cf.width=innerWidth;cf.height=innerHeight;const col=["#ff9ec7","#7dd3fc","#fff","#c4b5fd","#86efac"];
 for(let i=0;i<110;i++)ps.push({x:innerWidth/2,y:innerHeight*.45,vx:(Math.random()-.5)*14,vy:-Math.random()*14-4,g:.35,s:Math.random()*8+4,c:col[i%5],r:Math.random()*6,vr:(Math.random()-.5)*.4,l:100});
 if(!run){run=true;tick()}}
function tick(){cx.clearRect(0,0,cf.width,cf.height);ps=ps.filter(p=>p.l>0);
 ps.forEach(p=>{p.vy+=p.g;p.x+=p.vx;p.y+=p.vy;p.r+=p.vr;p.l--;cx.save();cx.translate(p.x,p.y);cx.rotate(p.r);cx.globalAlpha=Math.min(1,p.l/30);cx.fillStyle=p.c;cx.fillRect(-p.s/2,-p.s/4,p.s,p.s/2);cx.restore()});
 if(ps.length)requestAnimationFrame(tick);else run=false}
const dev=$("dev");addEventListener("pointermove",e=>{const x=e.clientX/innerWidth-.5,y=e.clientY/innerHeight-.5;dev.style.transform=`rotateY(${x*8}deg) rotateX(${-y*8}deg)`;dev.style.setProperty("--x",(x+.5)*100+"%");dev.style.setProperty("--y",(y+.5)*100+"%")});
</script><script>
/* back + full-screen controls */
(function(){
 const fs=document.getElementById("fsBtn");
 const de=document.documentElement,can=!!(de.requestFullscreen||de.webkitRequestFullscreen);
 const IN='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5"/></svg>',
       OUT='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M9 4v5H4M15 4v5h5M9 20v-5H4M15 20v-5h5"/></svg>';
 const on=()=>!!(document.fullscreenElement||document.webkitFullscreenElement);
 const paint=()=>{fs.innerHTML=on()?OUT:IN;fs.setAttribute("aria-label",on()?"Exit full screen":"Enter full screen");fs.title=on()?"Exit full screen":"Full screen"};
 if(can){fs.hidden=false;paint();
  fs.onclick=()=>{if(on())(document.exitFullscreen||document.webkitExitFullscreen).call(document);else(de.requestFullscreen||de.webkitRequestFullscreen).call(de)};
  document.addEventListener("fullscreenchange",paint);document.addEventListener("webkitfullscreenchange",paint)}
})();
</script>
<script>
/* butterfly theme: drifting butterflies, perched butterflies, celebration bursts */
(function(){
 const SVG=g=>`<svg viewBox="0 0 24 24"><g class="wl"><path fill="url(#${g})" stroke="rgba(255,255,255,.85)" stroke-width=".5" d="M12 11C10 4 4 2 3 6c-1 4 3 6 6 5-3 1-5 4-4 7 1 3 5 1 7-4z"/></g><g class="wr"><path fill="url(#${g})" stroke="rgba(255,255,255,.85)" stroke-width=".5" d="M12 11c2-7 8-9 9-5 1 4-3 6-6 5 3 1 5 4 4 7-1 3-5 1-7-4z"/></g><path d="M12 7.5v10" stroke="#2a1440" stroke-width="1.2" stroke-linecap="round"/></svg>`;
 const ttlIcon=document.querySelector(".ttl");if(ttlIcon)ttlIcon.insertAdjacentHTML("afterbegin",SVG("cbg"));
 const dev=document.getElementById("dev");
 [["a","cbg"],["b","cbg2"]].forEach(([c,g])=>{const p=document.createElement("div");p.className="perch "+c;p.innerHTML=SVG(g);dev.appendChild(p)});
 if(matchMedia("(prefers-reduced-motion: reduce)").matches)return;
 const sky=document.createElement("div");sky.className="sky";sky.setAttribute("aria-hidden","true");document.body.prepend(sky);
 const n=0,B=[];
 for(let i=0;i<n;i++){const e=document.createElement("div"),s=16+Math.random()*26;e.className="bf";e.style.width=e.style.height=s+"px";e.style.opacity=.35+Math.random()*.5;e.style.setProperty("--f",(.28+Math.random()*.3)+"s");e.innerHTML=SVG(i%2?"cbg":"cbg2");sky.appendChild(e);
  B.push({e,x:Math.random()*innerWidth,y:Math.random()*innerHeight,vx:(Math.random()<.5?-1:1)*(.3+Math.random()*.6),ph:Math.random()*7,r:0})}
 let t=0;(function tick(){t+=.016;const W=innerWidth,H=innerHeight;
  B.forEach(b=>{const vy=Math.sin(t*1.3+b.ph)*.7-.2;b.x+=b.vx;b.y+=vy;
   if(b.x<-60)b.x=W+50;if(b.x>W+60)b.x=-50;if(b.y<-60)b.y=H+50;if(b.y>H+60)b.y=-50;
   b.r+=(Math.atan2(b.vx,-vy)*.6-b.r)*.06;b.e.style.transform=`translate(${b.x}px,${b.y}px) rotate(${b.r}rad)`});
  })();
 function burst(el){if(!el)return;const r=el.getBoundingClientRect(),cx=r.left+r.width/2,cy=r.top+r.height/2;
  for(let i=0;i<9;i++){const e=document.createElement("div"),s=14+Math.random()*20;e.className="bf burst";e.style.cssText=`position:fixed;width:${s}px;height:${s}px;--f:.16s`;e.innerHTML=SVG(i%2?"cbg":"cbg2");document.body.appendChild(e);
   const a=-Math.PI/2+(Math.random()-.5)*2.6,d=120+Math.random()*180,x=Math.cos(a)*d,y=Math.sin(a)*d;
   e.animate([{transform:`translate(${cx}px,${cy}px) scale(.3)`,opacity:1},{transform:`translate(${cx+x*.6}px,${cy+y*.6-20}px) rotate(${x/90}rad) scale(1)`,opacity:1,offset:.5},{transform:`translate(${cx+x}px,${cy+y-90}px) rotate(${x/60}rad) scale(.8)`,opacity:0}],{duration:1400+Math.random()*500,easing:"cubic-bezier(.2,.8,.3,1)"}).onfinish=()=>e.remove()}}
 if(typeof SND!=="undefined"){const play=SND.play;SND.play=(k,a)=>{play(k,a);
  if(k==="chime")burst(document.querySelector('[data-k="="]'));
  if(k==="win")burst(document.getElementById("me"))}}
})();
</script>
<script>
/* When hosted on GitHub Pages, show a link to this project's source repository. */
(function(){const h=location.hostname;if(!/\.github\.io$/.test(h))return;
 const user=h.split(".")[0],repo=location.pathname.split("/").filter(Boolean)[0];if(!repo)return;
 const a=document.createElement("a");a.className="code";a.href=`https://github.com/${user}/${repo}`;a.target="_blank";a.rel="noopener";a.title="View source on GitHub";a.setAttribute("aria-label","View source on GitHub");
 a.innerHTML='<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 .5a11.5 11.5 0 0 0-3.6 22.4c.6.1.8-.3.8-.6v-2c-3.2.7-3.9-1.5-3.9-1.5-.5-1.3-1.3-1.7-1.3-1.7-1-.7.1-.7.1-.7 1.2.1 1.8 1.2 1.8 1.2 1 1.8 2.8 1.3 3.5 1 .1-.8.4-1.3.7-1.6-2.6-.3-5.3-1.3-5.3-5.7 0-1.3.5-2.3 1.2-3.1-.1-.3-.5-1.5.1-3.1 0 0 1-.3 3.3 1.2a11.4 11.4 0 0 1 6 0C17.3 4.7 18.3 5 18.3 5c.6 1.6.2 2.8.1 3.1.8.8 1.2 1.8 1.2 3.1 0 4.4-2.7 5.4-5.3 5.7.4.4.8 1.1.8 2.2v3.2c0 .3.2.7.8.6A11.5 11.5 0 0 0 12 .5z"/></svg>';
 const fs=document.getElementById("fsBtn");fs.parentNode.insertBefore(a,fs)})();
</script>
<script defer src="theme.js"></script>
</body></html>
END_OF_FILE
cat > "$W/rock-paper-scissors/theme.js" <<'END_OF_FILE'
/* =====================================================================
   Color customizer — Divine Marie D. Paredes
   Lets the visitor pick colors for: UI, Highlights, Butterflies, Text.
   The choice is saved in the browser and shared by every page on the
   same site (portfolio + project pages on the same github.io account).
   ===================================================================== */
(function(){
"use strict";
const KEY="dmp-theme";
const GROUPS=[
 {id:"ui",label:"UI",base:"#38bdf8",sw:["#38bdf8","#a78bfa","#34d399","#f472b6","#fb923c","#f87171","#facc15"]},
 {id:"hl",label:"Highlights",base:"#ff9ec7",sw:["#ff9ec7","#c4b5fd","#7dd3fc","#86efac","#fdba74","#fca5a5","#fde68a"]},
 {id:"bf",label:"Butterflies",base:"#ff9ec7",sw:["#ff9ec7","#a78bfa","#7dd3fc","#34d399","#fbbf24","#f87171","#ffffff"]},
 {id:"tx",label:"Text",base:"#ffffff",sw:["#ffffff","#fde7f0","#e0f2fe","#fef3c7","#d9f99d","#ddd6fe","#fecdd3"]}
];
let SAVED={};try{SAVED=JSON.parse(localStorage.getItem(KEY))||{}}catch(e){SAVED={}}
let T={...SAVED},dirty=false; // T = colours on screen (preview), SAVED = colours kept in the browser

/* ---------- color math ---------- */
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));
function parse(str){str=str.trim();let m;
 if(str[0]==="#"){let h=str.slice(1);if(h.length===3||h.length===4)h=h.split("").map(c=>c+c).join("");
  return{r:parseInt(h.slice(0,2),16),g:parseInt(h.slice(2,4),16),b:parseInt(h.slice(4,6),16),a:h.length===8?parseInt(h.slice(6,8),16)/255:1}}
 if((m=str.match(/rgba?\(([^)]+)\)/i))){const p=m[1].split(/[\s,\/]+/).filter(Boolean).map(parseFloat);return{r:p[0],g:p[1],b:p[2],a:p.length>3?p[3]:1}}
 return null}
function toHsl({r,g,b}){r/=255;g/=255;b/=255;const mx=Math.max(r,g,b),mn=Math.min(r,g,b),l=(mx+mn)/2;let h=0,s=0;
 if(mx!==mn){const d=mx-mn;s=l>.5?d/(2-mx-mn):d/(mx+mn);h=mx===r?(g-b)/d+(g<b?6:0):mx===g?(b-r)/d+2:(r-g)/d+4;h*=60}
 return{h,s:s*100,l:l*100}}
function fromHsl(h,s,l){s/=100;l/=100;const k=n=>(n+h/30)%12,a=s*Math.min(l,1-l),f=n=>l-a*Math.max(-1,Math.min(k(n)-3,Math.min(9-k(n),1)));
 return{r:Math.round(f(0)*255),g:Math.round(f(8)*255),b:Math.round(f(4)*255)}}
const hex=c=>"#"+[c.r,c.g,c.b].map(v=>clamp(Math.round(v),0,255).toString(16).padStart(2,"0")).join("");
const out=(c,a)=>a<1?`rgba(${c.r},${c.g},${c.b},${+a.toFixed(3)})`:hex(c);
const mix=(a,b,k)=>({r:a.r+(b.r-a.r)*k,g:a.g+(b.g-a.g)*k,b:a.b+(b.b-a.b)*k});
const BG={r:3,g:10,b:28};
const SKY=toHsl(parse("#38bdf8")),PINK=toHsl(parse("#ff9ec7"));

/* shift a color from its family (base) onto the chosen target, keeping its relative shade */
function shift(o,base,target){const dl=clamp(target.l-base.l,-28,18);
 const nl=clamp(o.l+dl*(o.l/base.l),4,97),ns=target.s<4?0:clamp(target.s*(o.s/base.s),0,100);
 return fromHsl(target.h,ns,nl)}
const fam=o=>(o.s>=35&&o.h>=180&&o.h<=232&&o.l>=16)?"sky":(o.s>=35&&(o.h>=295||o.h<=10)&&o.l>=30)?"pink":null;

/* map one color. ctx: "auto" | "bf" | "text" (text = a text colour property) */
function mapColor(c,ctx){const o=toHsl(c),f=fam(o);
 if(ctx==="bf"){if(!T.bf||!f)return null;const t=toHsl(parse(T.bf));
  return f==="pink"?shift(o,PINK,t):shift(o,SKY,{h:t.h,s:t.s,l:clamp(t.l+12,0,92)})}
 if(f==="sky"&&T.ui)return shift(o,SKY,toHsl(parse(T.ui)));
 if(f==="pink"&&T.hl)return shift(o,PINK,toHsl(parse(T.hl)));
 if(ctx==="text"&&T.tx&&o.s<=50&&o.l>=60){const t=parse(T.tx);return o.l>=93?t:mix(t,BG,clamp((100-o.l)/100*1.25,0,.6))}
 return null}
const RX=/#[0-9a-f]{3,8}\b|rgba?\([^)]+\)/gi;
function mapValue(v,ctx){return v.replace(RX,s=>{const c=parse(s);if(!c||isNaN(c.r))return s;const m=mapColor(c,ctx);return m?out(m,c.a):s})}

/* ---------- apply to stylesheets ---------- */
const ORIG=new Map(); // CSSStyleDeclaration -> {prop: original}
const BF_SEL=/\.cb\b|#bfc|\.bf\b|\.perch/;
const TEXT_PROPS=/^(color|-webkit-text-fill-color|--mut|--tx|caret-color)$/;
function walk(rules,fn){for(const r of rules){if(r.style)fn(r);if(r.cssRules)walk(r.cssRules,fn)}}
function applyCSS(){for(const sh of document.styleSheets){let rules;
  if(sh.ownerNode&&sh.ownerNode.id==="theme-ui-css")continue;
  try{rules=sh.cssRules}catch(e){continue}
  walk(rules,r=>{const st=r.style;let o=ORIG.get(st);
   if(!o){o={};for(let i=0;i<st.length;i++){const p=st[i],v=st.getPropertyValue(p);if(RX.test(v))o[p]=v;RX.lastIndex=0}ORIG.set(st,o)}
   const sel=r.selectorText||"",bf=BF_SEL.test(sel),clip=/text/.test(st.getPropertyValue("-webkit-background-clip")+st.getPropertyValue("background-clip"));
   for(const p in o){const ctx=bf?"bf":(TEXT_PROPS.test(p)||(clip&&/^background/.test(p)))?"text":"auto";
    const nv=mapValue(o[p],ctx);if(nv!==st.getPropertyValue(p))st.setProperty(p,nv,st.getPropertyPriority(p))}})}}

/* ---------- inline SVG attributes and inline custom properties ---------- */
let ATTR=null;
function applyAttrs(){
 if(!ATTR){ATTR=[];
  document.querySelectorAll("stop[stop-color],[fill^='#'],[stroke^='#']").forEach(el=>{["stop-color","fill","stroke"].forEach(a=>{const v=el.getAttribute(a);if(v&&RX.test(v))ATTR.push({el,a,v,bf:!!el.closest("linearGradient[id^='cbg'],.cb,.bf,.perch")});RX.lastIndex=0})});
  document.querySelectorAll("[style*='--c']").forEach(el=>{["--c1","--c2"].forEach(p=>{const v=el.style.getPropertyValue(p);if(v)ATTR.push({el,p,v})})})}
 ATTR.forEach(x=>{if(x.a)x.el.setAttribute(x.a,mapValue(x.v,x.bf?"bf":"auto"));else x.el.style.setProperty(x.p,mapValue(x.v,"auto"))})}

function apply(){applyCSS();applyAttrs();paint();window.dispatchEvent(new CustomEvent("themechange"))}

/* ---------- public helpers for canvas / 3D code ---------- */
window.THEME={
 c(str,ctx){const c=parse(str);if(!c)return str;const m=mapColor(c,ctx||"auto");return m?out(m,c.a):str},
 hex(n,ctx){const s=typeof n==="number"?"#"+n.toString(16).padStart(6,"0"):n,c=parse(s),m=mapColor(c,ctx||"auto");return m?hex(m):hex(c)},
 get:()=>({...T}),saved:()=>({...SAVED})
};

/* ---------- panel ---------- */
const css=`
#thBtn{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(18px + env(safe-area-inset-bottom,0px));z-index:120;width:52px;height:52px;border-radius:50%;border:1px solid rgba(255,255,255,.25);background:conic-gradient(from 0deg,#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);box-shadow:0 8px 24px rgba(0,0,0,.45),inset 0 0 0 4px rgba(3,10,28,.55);cursor:pointer;display:grid;place-items:center;transition:transform .25s}
#thBtn:hover{transform:rotate(30deg) scale(1.06)}
#thBtn svg{width:24px;height:24px;filter:drop-shadow(0 1px 2px rgba(0,0,0,.6))}
#thPanel{position:fixed;left:calc(18px + env(safe-area-inset-left,0px));bottom:calc(82px + env(safe-area-inset-bottom,0px));z-index:120;width:min(356px,calc(100vw - 36px));max-height:calc(100dvh - 120px);overflow:auto;padding:18px 18px 14px;border-radius:22px;background:rgba(6,18,42,.92);border:1px solid rgba(255,255,255,.14);box-shadow:0 24px 60px rgba(0,0,0,.6);color:#eaf3ff;font:14px/1.4 "Segoe UI",Roboto,system-ui,sans-serif;transform-origin:left bottom;transition:transform .3s cubic-bezier(.2,.8,.2,1),opacity .25s}
#thPanel[hidden]{display:block;opacity:0;transform:scale(.85) translateY(10px);pointer-events:none;visibility:hidden}
#thPanel h4{margin:0 0 12px;font-size:15px;font-weight:700;letter-spacing:.02em}
.th-row{margin-bottom:14px}.th-row b{display:block;font-size:11px;letter-spacing:.16em;text-transform:uppercase;color:#9fb3d1;margin-bottom:7px;font-weight:600}
.th-sw{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.th-sw button,.th-sw label{width:30px;height:30px;border-radius:50%;border:2px solid rgba(255,255,255,.18);padding:0;cursor:pointer;position:relative;transition:transform .15s,border-color .15s;flex:none}
.th-sw button:hover,.th-sw label:hover{transform:scale(1.12)}
.th-sw .on{border-color:#fff;box-shadow:0 0 0 3px rgba(255,255,255,.25)}
.th-sw label{background:conic-gradient(#f87171,#facc15,#34d399,#38bdf8,#a78bfa,#f472b6,#f87171);overflow:hidden}
.th-sw label input{position:absolute;inset:0;opacity:0;width:100%;height:100%;cursor:pointer;border:0;padding:0}
.th-foot{display:flex;justify-content:space-between;align-items:center;gap:10px;padding-top:4px;border-top:1px solid rgba(255,255,255,.1);margin-top:4px}
.th-foot small{color:#8aa0c2;font-size:12px}
.th-foot small{flex:1}.th-foot small.dirty{color:#fcd34d}.th-foot small.ok{color:#6ee7b7}
.th-foot button{border:1px solid rgba(255,255,255,.25);background:transparent;color:#eaf3ff;border-radius:50px;padding:7px 14px;cursor:pointer;font:inherit;font-size:13px;margin-top:10px}
.th-foot button:hover{background:rgba(255,255,255,.08)}
.th-foot #thSave{background:linear-gradient(135deg,#34d399,#38bdf8);color:#03122b;border:0;font-weight:700;padding:8px 18px;box-shadow:0 4px 0 #0e7490;transition:transform .1s,box-shadow .1s,opacity .2s}
.th-foot #thSave:active{transform:translateY(3px);box-shadow:0 1px 0 #0e7490}
.th-foot #thSave:disabled{opacity:.4;cursor:default;box-shadow:none}
`;
function build(){
 const s=document.createElement("style");s.id="theme-ui-css";s.textContent=css;document.head.appendChild(s);
 const b=document.createElement("button");b.id="thBtn";b.type="button";b.title="Customize colors";b.setAttribute("aria-label","Customize colors");b.setAttribute("aria-expanded","false");
 b.innerHTML='<svg viewBox="0 0 24 24" fill="#fff"><path d="M12 3a9 9 0 0 0 0 18c1.1 0 1.8-.8 1.8-1.7 0-.5-.2-.8-.5-1.2-.3-.3-.5-.7-.5-1.1 0-.9.8-1.7 1.7-1.7h2A4.5 4.5 0 0 0 21 10.8C21 6.5 17 3 12 3zM6.5 12a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3-4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm5 0a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3 4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3z"/></svg>';
 const p=document.createElement("div");p.id="thPanel";p.hidden=true;p.setAttribute("role","dialog");p.setAttribute("aria-label","Customize colors");
 p.innerHTML="<h4>Customize colors</h4>"+GROUPS.map(g=>`<div class="th-row" data-g="${g.id}"><b>${g.label}</b><div class="th-sw">${
   g.sw.map((c,i)=>`<button type="button" data-c="${i?c:""}" style="background:${c}" title="${i?c:"Default"}" aria-label="${g.label} ${i?c:"default"}"></button>`).join("")
  }<label title="Pick any color" aria-label="${g.label} custom color"><input type="color" value="${g.base}"></label></div></div>`).join("")+
  '<div class="th-foot"><small id="thMsg">Saved on this device</small><button type="button" id="thReset">Reset</button><button type="button" id="thSave" disabled>Save</button></div>';
 document.body.append(b,p);
 const close=()=>{p.hidden=true;b.setAttribute("aria-expanded","false");if(dirty){T={...SAVED};dirty=false;apply()}}; // closing without saving = undo the preview
 b.onclick=e=>{e.stopPropagation();if(p.hidden){p.hidden=false;b.setAttribute("aria-expanded","true")}else close()};
 document.addEventListener("pointerdown",e=>{if(!p.hidden&&!p.contains(e.target)&&e.target!==b&&!b.contains(e.target))close()});
 document.addEventListener("keydown",e=>{if(e.key==="Escape"&&!p.hidden){close();b.focus()}});
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g;
  row.querySelectorAll("button").forEach(btn=>btn.onclick=()=>set(g,btn.dataset.c||null));
  const inp=row.querySelector("input");inp.addEventListener("input",()=>set(g,inp.value))});
 p.querySelector("#thReset").onclick=()=>{T={};mark();paint();apply()};
 p.querySelector("#thSave").onclick=()=>{SAVED={...T};save();dirty=false;paint();const m=p.querySelector("#thMsg");m.textContent="Saved ✓";m.className="ok";setTimeout(()=>{if(!dirty){m.textContent="Saved on this device";m.className=""}},1600)};
}
function paint(){const p=document.getElementById("thPanel");if(!p)return;
 p.querySelectorAll(".th-row").forEach(row=>{const g=row.dataset.g,v=(T[g]||"").toLowerCase();let hit=false;
  row.querySelectorAll("button").forEach(btn=>{const on=(btn.dataset.c||"")===v;btn.classList.toggle("on",on);hit=hit||on});
  const lab=row.querySelector("label");lab.classList.toggle("on",!hit&&!!v);if(v){lab.querySelector("input").value=v;if(!hit)lab.style.background=v}else lab.style.background=""});
 const sv=p.querySelector("#thSave"),m=p.querySelector("#thMsg");sv.disabled=!dirty;if(dirty){m.textContent="Unsaved changes";m.className="dirty"}else if(m.className!=="ok"){m.textContent="Saved on this device";m.className=""}}
const same=(a,b)=>["ui","hl","bf","tx"].every(k=>(a[k]||"")===(b[k]||""));
function mark(){dirty=!same(T,SAVED)}
let raf=0;
function set(g,v){if(v)T[g]=v;else delete T[g];mark();paint();cancelAnimationFrame(raf);raf=requestAnimationFrame(apply)}
function save(){try{localStorage.setItem(KEY,JSON.stringify(T))}catch(e){}}
addEventListener("storage",e=>{if(e.key!==KEY)return;try{SAVED=JSON.parse(e.newValue)||{}}catch(_){SAVED={}}if(!dirty){T={...SAVED};apply()}});

function start(){build();apply()}
if(document.readyState==="loading")document.addEventListener("DOMContentLoaded",start);else start();
})();
END_OF_FILE

publish() {  # $1 = folder, $2 = repo name
  local dir="$W/$1" repo="$2" git_dir="$W/git-$2"
  echo "== $repo"
  grep -rlE '__USER__|__CV__' "$dir" | xargs sed -i "s#https://__USER__\.github\.io#https://$UL.github.io#g; s#__USER__#$U#g; s#__CV__#$CV#g"
  if gh repo view "$U/$repo" >/dev/null 2>&1; then
    echo "   repo already exists, updating it"
  else
    gh repo create "$U/$repo" --public >/dev/null
  fi
  git -c credential.helper= -c credential.helper='!gh auth git-credential' clone -q "https://github.com/$U/$repo.git" "$git_dir"
  cp -r "$dir/." "$git_dir/"
  touch "$git_dir/.nojekyll"
  cd "$git_dir"
  git config user.name "$U"
  git config user.email "$U@users.noreply.github.com"
  git symbolic-ref -q HEAD >/dev/null && [ -z "$(git ls-remote --heads origin 2>/dev/null)" ] && git checkout -q -B main
  git add -A
  git diff --cached --quiet || git commit -qm "Publish site"
  git -c credential.helper= -c credential.helper='!gh auth git-credential' push -q origin HEAD:main
  gh api -X POST "repos/$U/$repo/pages" -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1 \
    || gh api -X PUT "repos/$U/$repo/pages" -f 'source[branch]=main' -f 'source[path]=/' >/dev/null
  cd "$W"
}

publish portfolio "$CV"
publish calculator calculator
publish rock-paper-scissors rock-paper-scissors

echo
echo "Waiting for GitHub Pages (up to 5 minutes)..."
URLS=("https://$UL.github.io/$CV/" "https://$UL.github.io/calculator/" "https://$UL.github.io/rock-paper-scissors/")
for i in $(seq 1 30); do
  ok=0
  for u in "${URLS[@]}"; do [ "$(curl -s -o /dev/null -w '%{http_code}' "$u")" = 200 ] && ok=$((ok+1)); done
  [ "$ok" = 3 ] && break
  sleep 10
done
echo
echo "HTTP code for each live link (200 = working):"
for u in "${URLS[@]}"; do echo "$(curl -s -o /dev/null -w '%{http_code}' "$u")  $u"; done
