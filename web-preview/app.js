const STORAGE_KEY = 'listenly_web_v1';
let state = loadState();
let tab = 'home';
let filterLevel = 'all';
let searchQuery = '';
let activeItem = null; // { type: 'lesson'|'story'|'quiz', item }
let quizAnswers = {};
let showText = false;
let speechRate = 1.0;
let isSpeaking = false;

function defaultState() {
  return {
    lessonScores: {},
    storyScores: {},
    learnedWords: {},
    dailyChecklist: {},
    totalAnswered: 0,
    totalCorrect: 0,
    currentStreak: 0,
    bestStreak: 0,
    darkMode: false
  };
}

function loadState() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    return raw ? { ...defaultState(), ...JSON.parse(raw) } : defaultState();
  } catch {
    return defaultState();
  }
}

function saveState() {
  try { localStorage.setItem(STORAGE_KEY, JSON.stringify(state)); } catch {}
}

function applyTheme() {
  document.body.classList.toggle('dark', !!state.darkMode);
  const btn = document.getElementById('theme-btn');
  if (btn) btn.textContent = state.darkMode ? '☀️' : '🌙';
}

function toggleTheme() {
  state.darkMode = !state.darkMode;
  saveState();
  applyTheme();
}

function stopAudio() {
  if ('speechSynthesis' in window) window.speechSynthesis.cancel();
  isSpeaking = false;
  const playBtn = document.getElementById('play-btn');
  if (playBtn) playBtn.textContent = '▶ Play Audio';
}

function speakText(text) {
  if (!('speechSynthesis' in window)) {
    showText = true;
    render();
    return;
  }
  if (isSpeaking) {
    stopAudio();
    return;
  }
  window.speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(text);
  u.lang = 'en-US';
  u.rate = speechRate;
  u.onstart = () => {
    isSpeaking = true;
    const playBtn = document.getElementById('play-btn');
    if (playBtn) playBtn.textContent = '■ Stop Audio';
  };
  u.onend = () => stopAudio();
  u.onerror = () => stopAudio();
  window.speechSynthesis.speak(u);
}

function pronounceWord(word, key) {
  state.learnedWords[key] = true;
  saveState();
  if ('speechSynthesis' in window) {
    window.speechSynthesis.cancel();
    const u = new SpeechSynthesisUtterance(word);
    u.lang = 'en-US';
    u.rate = 0.85;
    window.speechSynthesis.speak(u);
  }
  render();
}

function setRate(r) {
  speechRate = r;
  stopAudio();
  render();
}

function setTab(next) {
  stopAudio();
  tab = next;
  activeItem = null;
  quizAnswers = {};
  showText = false;
  document.querySelectorAll('.nav-btn').forEach(b => b.classList.toggle('active', b.dataset.tab === tab));
  const titles = { home: 'Listenly', topics: 'Topics (24)', stories: 'Stories (5)', quiz: 'Smart Quiz', progress: 'Progress' };
  document.getElementById('page-title').textContent = titles[tab] || 'Listenly';
  render();
  window.scrollTo({ top: 0 });
}

function openItem(type, id) {
  stopAudio();
  const pool = type === 'story' ? LISTENLY_STORIES : LISTENLY_LESSONS;
  const found = pool.find(x => x.id === id);
  if (!found) return;
  activeItem = { type, item: found };
  quizAnswers = {};
  showText = false;
  render();
  window.scrollTo({ top: 0 });
}

function startRandomQuiz(level) {
  const pool = level === 'all' ? LISTENLY_LESSONS : LISTENLY_LESSONS.filter(l => l.level === level);
  const pick = pool[Math.floor(Math.random() * pool.length)];
  openItem('quiz', pick.id);
}

function answerQuestion(qIdx, oIdx) {
  if (!activeItem || quizAnswers[qIdx] !== undefined) return;
  const item = activeItem.item;
  const q = item.questions[qIdx];
  quizAnswers[qIdx] = oIdx;
  const isRight = oIdx === q.correctIndex;
  state.totalAnswered += 1;
  if (isRight) {
    state.totalCorrect += 1;
    state.currentStreak += 1;
    state.bestStreak = Math.max(state.bestStreak, state.currentStreak);
  } else {
    state.currentStreak = 0;
  }

  if (Object.keys(quizAnswers).length === item.questions.length) {
    const score = item.questions.reduce((s, qq, i) => s + (quizAnswers[i] === qq.correctIndex ? 1 : 0), 0);
    const bucket = activeItem.type === 'story' ? state.storyScores : state.lessonScores;
    const prev = bucket[item.id];
    bucket[item.id] = {
      best: prev ? Math.max(prev.best, score) : score,
      total: item.questions.length,
      attempts: (prev ? prev.attempts : 0) + 1
    };
  }
  saveState();
  render();
}

function badge(level) {
  const label = level.charAt(0).toUpperCase() + level.slice(1);
  return `<span class="badge b-${level}">${label}</span>`;
}

function accuracyPct() {
  return state.totalAnswered === 0 ? null : Math.round((state.totalCorrect / state.totalAnswered) * 100);
}

function getTips() {
  const tips = [];
  const doneCount = Object.keys(state.lessonScores).length + Object.keys(state.storyScores).length;
  const acc = accuracyPct();
  if (doneCount === 0) {
    tips.push('Start with a Beginner lesson at 1.0x speed with the transcript hidden.');
    tips.push('Listen once for the main idea, then replay to catch names, dates, and prices.');
  } else {
    const weak = LISTENLY_LESSONS.find(l => {
      const r = state.lessonScores[l.id];
      return r && r.best < l.questions.length;
    });
    if (weak) tips.push(`Revisit "${weak.title}" at 0.8x speed to catch the details you missed.`);
    if (acc !== null && acc >= 85) tips.push(`Great accuracy (${acc}%)! Try 1.2x speed on Advanced topics.`);
    if (state.bestStreak >= 5) tips.push(`Awesome streak: ${state.bestStreak} correct answers in a row!`);
  }
  tips.push('After every clip, summarize what you heard aloud in one simple sentence.');
  return tips;
}

function renderActiveDetail() {
  const { type, item } = activeItem;
  const text = item.script || item.text;
  const backLabel = type === 'story' ? '← Stories' : type === 'quiz' ? '← Levels' : '← Topics';
  const allDone = Object.keys(quizAnswers).length === item.questions.length;
  const score = item.questions.reduce((s, q, i) => s + (quizAnswers[i] === q.correctIndex ? 1 : 0), 0);

  return `
    <button class="btn btn-outline" style="margin-bottom:12px" onclick="stopAudio(); activeItem=null; render();">${backLabel}</button>
    <div class="card">
      <div class="row">
        <div>
          <div style="margin-bottom:4px">${badge(item.level)} <span class="muted">${item.duration}</span></div>
          <h2 style="font-size:1.2rem">${item.icon || '📖'} ${item.title}</h2>
          <p class="muted">${item.category || ('Day ' + item.day + ' Story')}</p>
        </div>
      </div>
      <div style="display:flex;flex-wrap:wrap;gap:8px;margin-top:12px;align-items:center">
        <button id="play-btn" class="btn" onclick="speakText(activeItem.item.script || activeItem.item.text)">${isSpeaking ? '■ Stop Audio' : '▶ Play Audio'}</button>
        ${[0.8, 1.0, 1.2].map(r => `<button class="chip ${speechRate === r ? 'active' : ''}" onclick="setRate(${r})">${r}x</button>`).join('')}
        <button class="chip" style="margin-left:auto" onclick="showText=!showText;render()">${showText ? 'Hide Text' : 'Show Text'}</button>
      </div>
      ${showText ? `<div class="transcript">${text}</div>` : ''}
    </div>

    <div class="section-title">Key Vocabulary (tap to hear &amp; save)</div>
    ${item.vocab.map(v => {
      const key = `${item.id}:${v.word}`;
      const learned = !!state.learnedWords[key];
      const safeWord = v.word.replace(/'/g, "\\'");
      return `
        <button class="card card-click" onclick="pronounceWord('${safeWord}', '${key.replace(/'/g, "\\'")}')">
          <div class="row">
            <strong>${v.word}</strong>
            <span style="font-size:0.78rem;color:${learned ? 'var(--success)' : 'var(--primary)'};font-weight:700">${learned ? '✓ Learned' : '🔊 Hear'}</span>
          </div>
          <p class="muted" style="margin-top:3px">${v.meaning}</p>
          ${v.example ? `<p class="muted" style="font-style:italic;margin-top:3px">"${v.example}"</p>` : ''}
        </button>`;
    }).join('')}

    <div class="section-title">Comprehension Quiz</div>
    ${item.questions.map((q, qi) => {
      const picked = quizAnswers[qi];
      const done = picked !== undefined;
      return `
        <div class="card">
          <strong style="font-size:0.93rem">${qi + 1}. ${q.question}</strong>
          ${q.options.map((opt, oi) => {
            let cls = 'opt';
            let mark = '';
            if (done) {
              if (oi === q.correctIndex) { cls += ' correct'; mark = '✓'; }
              else if (oi === picked) { cls += ' wrong'; mark = '✗'; }
            }
            return `<button class="${cls}" ${done ? 'disabled' : ''} onclick="answerQuestion(${qi},${oi})"><span>${String.fromCharCode(65 + oi)}. ${opt}</span><span>${mark}</span></button>`;
          }).join('')}
          ${done ? `<div class="explain"><strong>${picked === q.correctIndex ? 'Correct!' : 'Good try.'}</strong> ${q.explanation}</div>` : ''}
        </div>`;
    }).join('')}

    ${allDone ? `
      <div class="card" style="border-color:var(--primary)">
        <h3>Score: ${score} / ${item.questions.length}</h3>
        <p class="muted" style="margin:4px 0 12px">${score === item.questions.length ? 'Perfect score! Try 1.2x speed for a challenge.' : 'Great effort! Replay at 0.8x speed to catch missed details.'}</p>
        <div style="display:flex;gap:8px;flex-wrap:wrap">
          <button class="btn btn-outline" onclick="quizAnswers={};render()">Retry Quiz</button>
          ${type === 'quiz' ? `<button class="btn" onclick="startRandomQuiz(filterLevel)">Next Random Clip →</button>` : ''}
        </div>
      </div>` : ''}
  `;
}

function renderHome() {
  const done = Object.keys(state.lessonScores).length + Object.keys(state.storyScores).length;
  const total = LISTENLY_LESSONS.length + LISTENLY_STORIES.length;
  const acc = accuracyPct();
  const next = LISTENLY_LESSONS.find(l => !state.lessonScores[l.id]) || LISTENLY_LESSONS[0];
  return `
    <div class="hero">
      <small>AI Listening Practice Assistant</small>
      <h1>Practice English with confidence every day</h1>
      <div class="pills">
        <span class="pill">${done}/${total} completed</span>
        <span class="pill">Accuracy: ${acc === null ? '—' : acc + '%'}</span>
        <span class="pill">Streak: ${state.currentStreak}</span>
      </div>
      <button class="hero-btn" onclick="openItem('lesson','${next.id}')">▶ Continue: ${next.category}</button>
    </div>
    <div class="card">
      <strong>✨ AI Coach Tip</strong>
      <p class="muted" style="margin-top:4px">${getTips()[0]}</p>
    </div>
    <div class="section-title">Quick Access</div>
    <div class="grid-2">
      <button class="card card-click" onclick="setTab('topics')"><strong>💬 24 Topics</strong><div class="muted">Real-life audio</div></button>
      <button class="card card-click" onclick="setTab('stories')"><strong>📖 5 Stories</strong><div class="muted">20 new words</div></button>
      <button class="card card-click" onclick="setTab('quiz')"><strong>🎯 Smart Quiz</strong><div class="muted">3 skill levels</div></button>
      <button class="card card-click" onclick="setTab('progress')"><strong>📊 Progress</strong><div class="muted">Scores &amp; tips</div></button>
    </div>
    <div class="section-title">Featured Lessons</div>
    ${LISTENLY_LESSONS.slice(0, 4).map(l => {
      const r = state.lessonScores[l.id];
      return `
        <button class="card card-click" onclick="openItem('lesson','${l.id}')">
          <div class="row">
            <div><strong>${l.icon} ${l.title}</strong><div class="muted">${l.category} • ${l.level}</div></div>
            <span style="font-size:0.82rem;font-weight:700;color:${r ? 'var(--success)' : 'var(--muted)'}">${r ? r.best + '/' + r.total : l.duration}</span>
          </div>
        </button>`;
    }).join('')}
  `;
}

function renderTopics() {
  const q = searchQuery.trim().toLowerCase();
  const list = LISTENLY_LESSONS.filter(l => {
    const okL = filterLevel === 'all' || l.level === filterLevel;
    const okQ = !q || l.title.toLowerCase().includes(q) || l.category.toLowerCase().includes(q);
    return okL && okQ;
  });
  return `
    <input class="search-input" type="search" placeholder="Search 24 listening topics..." value="${searchQuery.replace(/"/g, '&quot;')}" oninput="searchQuery=this.value;renderTopicsList()" />
    <div class="chip-row">
      ${['all', 'beginner', 'intermediate', 'advanced'].map(lv => `<button class="chip ${filterLevel === lv ? 'active' : ''}" onclick="filterLevel='${lv}';render()">${lv === 'all' ? 'All (24)' : lv.charAt(0).toUpperCase() + lv.slice(1)}</button>`).join('')}
    </div>
    <div id="topics-list">${topicsCardsHtml(list)}</div>
  `;
}

function topicsCardsHtml(list) {
  if (!list.length) return `<p class="muted" style="text-align:center;padding:20px">No matching topics.</p>`;
  return list.map(l => {
    const r = state.lessonScores[l.id];
    return `
      <button class="card card-click" onclick="openItem('lesson','${l.id}')">
        <div class="row">
          <div>
            <strong>${l.icon} ${l.title}</strong>
            <div style="margin:3px 0">${badge(l.level)} <span class="muted">${l.category}</span></div>
            <div class="muted">${l.summary}</div>
          </div>
          <span style="font-size:0.8rem;font-weight:700;color:${r ? 'var(--success)' : 'var(--muted)'};white-space:nowrap">${r ? r.best + '/' + r.total : l.duration}</span>
        </div>
      </button>`;
  }).join('');
}

function renderTopicsList() {
  const q = searchQuery.trim().toLowerCase();
  const list = LISTENLY_LESSONS.filter(l => {
    const okL = filterLevel === 'all' || l.level === filterLevel;
    const okQ = !q || l.title.toLowerCase().includes(q) || l.category.toLowerCase().includes(q);
    return okL && okQ;
  });
  const el = document.getElementById('topics-list');
  if (el) el.innerHTML = topicsCardsHtml(list);
}

function renderStories() {
  return `
    <p class="muted" style="margin-bottom:12px">5-day short English stories with audio, new vocabulary, and instant quizzes.</p>
    ${LISTENLY_STORIES.map(s => {
      const r = state.storyScores[s.id];
      const wCount = s.vocab.filter(v => state.learnedWords[`${s.id}:${v.word}`]).length;
      return `
        <button class="card card-click" onclick="openItem('story','${s.id}')">
          <div class="row" style="margin-bottom:6px">
            <span class="muted" style="font-weight:700">DAY ${s.day} • ${s.duration}</span>
            ${badge(s.level)}
          </div>
          <strong>${s.title}</strong>
          <p class="muted" style="margin:4px 0 8px">${s.summary}</p>
          <div class="row" style="font-size:0.8rem">
            <span>${wCount}/${s.vocab.length} words learned</span>
            <span style="font-weight:700;color:${r ? 'var(--success)' : 'var(--primary)'}">${r ? 'Best ' + r.best + '/3' : 'Start →'}</span>
          </div>
        </button>`;
    }).join('')}
  `;
}

function renderQuizHub() {
  return `
    <p class="muted" style="margin-bottom:12px">Pick a difficulty level to start a random audio-based quiz.</p>
    <button class="card card-click" onclick="filterLevel='beginner';startRandomQuiz('beginner')"><strong>😊 Beginner Challenge</strong><div class="muted">8 everyday listening topics</div></button>
    <button class="card card-click" onclick="filterLevel='intermediate';startRandomQuiz('intermediate')"><strong>📈 Intermediate Challenge</strong><div class="muted">8 real-world scenarios</div></button>
    <button class="card card-click" onclick="filterLevel='advanced';startRandomQuiz('advanced')"><strong>🏆 Advanced Challenge</strong><div class="muted">8 news, interviews &amp; speeches</div></button>
    <button class="card card-click" onclick="filterLevel='all';startRandomQuiz('all')"><strong>🔀 Mixed Surprise Clip</strong><div class="muted">Random pick from all 24 topics</div></button>
  `;
}

function renderProgress() {
  const done = Object.keys(state.lessonScores).length + Object.keys(state.storyScores).length;
  const total = LISTENLY_LESSONS.length + LISTENLY_STORIES.length;
  const acc = accuracyPct();
  const tasks = [
    { id: 'listen', label: 'Listen to 1 clip with transcript hidden' },
    { id: 'vocab', label: 'Tap & hear 3 new vocabulary words' },
    { id: 'quiz', label: 'Finish 1 listening quiz today' },
    { id: 'retell', label: 'Summarize what you heard aloud' }
  ];
  return `
    <div class="grid-3">
      <div class="card" style="text-align:center"><div class="stat-num">${done}/${total}</div><div class="muted">Done</div></div>
      <div class="card" style="text-align:center"><div class="stat-num">${acc === null ? '—' : acc + '%'}</div><div class="muted">Accuracy</div></div>
      <div class="card" style="text-align:center"><div class="stat-num">${Object.keys(state.learnedWords).length}</div><div class="muted">Words</div></div>
    </div>
    <div class="card">
      <strong>Progress by Level</strong>
      ${['beginner', 'intermediate', 'advanced'].map(lv => {
        const list = LISTENLY_LESSONS.filter(l => l.level === lv);
        const cnt = list.filter(l => state.lessonScores[l.id]).length;
        const color = lv === 'beginner' ? 'var(--success)' : lv === 'intermediate' ? 'var(--warning)' : 'var(--primary)';
        return `
          <div style="margin-top:10px">
            <div class="row" style="font-size:0.84rem"><span>${lv.charAt(0).toUpperCase() + lv.slice(1)}</span><span>${cnt}/${list.length}</span></div>
            <div class="bar-bg"><div class="bar-fill" style="width:${(cnt / list.length) * 100}%;background:${color}"></div></div>
          </div>`;
      }).join('')}
    </div>
    <div class="card">
      <strong>Daily Listening Checklist</strong>
      <div style="margin-top:6px">
        ${tasks.map(t => `
          <label class="check-row">
            <input type="checkbox" ${state.dailyChecklist[t.id] ? 'checked' : ''} onchange="state.dailyChecklist['${t.id}']=this.checked;saveState();render();" />
            <span style="font-size:0.88rem;${state.dailyChecklist[t.id] ? 'text-decoration:line-through;color:var(--muted)' : ''}">${t.label}</span>
          </label>`).join('')}
      </div>
    </div>
    <div class="card">
      <strong>✨ Personalized Suggestions</strong>
      ${getTips().map(t => `<p class="muted" style="margin-top:6px">→ ${t}</p>`).join('')}
    </div>
    <button class="btn btn-outline" style="width:100%;color:var(--error);border-color:var(--error)" onclick="if(confirm('Reset all saved scores?')){state={...defaultState(),darkMode:state.darkMode};saveState();render();}">Reset Progress</button>
  `;
}

function render() {
  const main = document.getElementById('app-main');
  if (activeItem) main.innerHTML = renderActiveDetail();
  else if (tab === 'home') main.innerHTML = renderHome();
  else if (tab === 'topics') main.innerHTML = renderTopics();
  else if (tab === 'stories') main.innerHTML = renderStories();
  else if (tab === 'quiz') main.innerHTML = renderQuizHub();
  else main.innerHTML = renderProgress();
}

if ('serviceWorker' in navigator) {
  navigator.serviceWorker.register('./sw.js').catch(() => {});
}

applyTheme();
render();
