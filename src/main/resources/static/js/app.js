/* ============================================
   VIDHYA VAHAN - Single Page Application
   Lightweight SPA: Router + API + Views
   Zero dependencies, offline-first
   ============================================ */

(function () {
    'use strict';

    // ---- API LAYER (with retry + cache) ----

    const API_CACHE = {};
    const API_TIMEOUT = 5000;
    const MAX_RETRIES = 2;

    async function apiFetch(url, options = {}) {
        const cacheKey = options.method === 'GET' || !options.method ? url : null;

        for (let attempt = 0; attempt <= MAX_RETRIES; attempt++) {
            try {
                const controller = new AbortController();
                const timer = setTimeout(() => controller.abort(), API_TIMEOUT);
                const resp = await fetch(url, { ...options, signal: controller.signal });
                clearTimeout(timer);

                if (!resp.ok) {
                    const err = await resp.json().catch(() => ({ message: resp.statusText }));
                    throw new Error(err.message || `Error ${resp.status}`);
                }

                const data = resp.status === 204 ? null : await resp.json();
                if (cacheKey) API_CACHE[cacheKey] = data;
                return data;
            } catch (e) {
                if (attempt === MAX_RETRIES) {
                    if (cacheKey && API_CACHE[cacheKey]) return API_CACHE[cacheKey];
                    throw e;
                }
                await new Promise(r => setTimeout(r, 1000 * (attempt + 1)));
            }
        }
    }

    function apiGet(url) { return apiFetch(url); }
    function apiPost(url, body) {
        return apiFetch(url, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
    }
    function apiPut(url, body) {
        return apiFetch(url, { method: 'PUT', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
    }
    function apiDelete(url) { return apiFetch(url, { method: 'DELETE' }); }

    // ---- SESSION ----

    function getSession() {
        try { return JSON.parse(sessionStorage.getItem('vv_session')); } catch { return null; }
    }
    function setSession(data) { sessionStorage.setItem('vv_session', JSON.stringify(data)); }
    function clearSession() { sessionStorage.removeItem('vv_session'); }

    // ---- TOAST ----

    function showToast(msg, type = '') {
        let t = document.querySelector('.toast');
        if (!t) { t = document.createElement('div'); t.className = 'toast'; document.body.appendChild(t); }
        t.textContent = msg;
        t.className = 'toast' + (type ? ' toast--' + type : '');
        requestAnimationFrame(() => { t.classList.add('visible'); });
        setTimeout(() => t.classList.remove('visible'), 3000);
    }

    // ---- OFFLINE DETECTION ----

    function initOffline() {
        const banner = document.createElement('div');
        banner.className = 'offline-banner';
        banner.textContent = 'You are offline — showing cached data';
        document.body.prepend(banner);
        const update = () => banner.classList.toggle('visible', !navigator.onLine);
        window.addEventListener('online', update);
        window.addEventListener('offline', update);
        update();
    }

    // ---- ROUTER ----

    const routes = {};
    function route(path, handler) { routes[path] = handler; }

    function navigate(path) {
        window.location.hash = '#' + path;
    }

    function getRoute() {
        return window.location.hash.slice(1) || '/';
    }

    async function handleRoute() {
        const path = getRoute();
        const app = document.getElementById('app');
        const handler = routes[path];
        if (handler) {
            await handler(app);
        } else {
            navigate('/');
        }
        window.scrollTo(0, 0);
    }

    // ---- DROPDOWN COMPONENT ----

    function createDropdown(inputEl, items, onSelect) {
        const wrap = inputEl.parentElement;
        wrap.classList.add('dropdown-wrap');
        let list = wrap.querySelector('.dropdown-list');
        if (!list) {
            list = document.createElement('div');
            list.className = 'dropdown-list';
            wrap.appendChild(list);
        }

        let highlighted = -1;

        function render(filter) {
            const filtered = filter
                ? items.filter(i => i.toLowerCase().includes(filter.toLowerCase()))
                : items;
            highlighted = -1;
            if (filtered.length === 0) {
                list.innerHTML = '<div class="dropdown-empty">No stops found</div>';
            } else {
                list.innerHTML = filtered.map((item, i) =>
                    `<div class="dropdown-item" data-index="${i}" data-value="${esc(item)}">${esc(item)}</div>`
                ).join('');
            }
            list.classList.add('open');
        }

        inputEl.addEventListener('focus', () => render(inputEl.value));
        inputEl.addEventListener('input', () => render(inputEl.value));
        inputEl.addEventListener('keydown', (e) => {
            const items_el = list.querySelectorAll('.dropdown-item');
            if (e.key === 'ArrowDown') { e.preventDefault(); highlighted = Math.min(highlighted + 1, items_el.length - 1); }
            else if (e.key === 'ArrowUp') { e.preventDefault(); highlighted = Math.max(highlighted - 1, 0); }
            else if (e.key === 'Enter' && highlighted >= 0) { e.preventDefault(); items_el[highlighted]?.click(); }
            else if (e.key === 'Escape') { list.classList.remove('open'); }
            items_el.forEach((el, i) => el.classList.toggle('highlighted', i === highlighted));
        });

        list.addEventListener('click', (e) => {
            const item = e.target.closest('.dropdown-item');
            if (item) {
                inputEl.value = item.dataset.value;
                list.classList.remove('open');
                onSelect(item.dataset.value);
            }
        });

        document.addEventListener('click', (e) => {
            if (!wrap.contains(e.target)) list.classList.remove('open');
        });
    }

    // ---- HELPERS ----

    function esc(s) { const d = document.createElement('div'); d.textContent = s; return d.innerHTML; }
    function $(sel, ctx) { return (ctx || document).querySelector(sel); }
    function $$(sel, ctx) { return Array.from((ctx || document).querySelectorAll(sel)); }

    // ---- SVG ICONS (inline, no library) ----

    const ICONS = {
        search: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>',
        swap: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M7 16V4m0 0L3 8m4-4 4 4M17 8v12m0 0 4-4m-4 4-4-4"/></svg>',
        bus: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="3" y="3" width="18" height="14" rx="2"/><path d="M3 10h18M7 21v-2M17 21v-2M7 17h0M17 17h0"/></svg>',
        clock: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>',
        user: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>',
        edit: '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>',
        trash: '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M3 6h18M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>',
        plus: '<svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>',
        chevDown: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="m6 9 6 6 6-6"/></svg>',
        arrow: '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M5 12h14M12 5l7 7-7 7"/></svg>',
        logout: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4M16 17l5-5-5-5M21 12H9"/></svg>',
        shield: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>',
        zap: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10"/></svg>',
        mapPin: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>',
        back: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M19 12H5M12 19l-7-7 7-7"/></svg>',
    };

    // ===================================
    //  VIEW: LANDING PAGE (#/)
    // ===================================

    route('/', async (app) => {
        const session = getSession();
        if (session) {
            navigate(session.role === 'admin' ? '/admin' : '/student');
            return;
        }

        app.innerHTML = `
        <div class="hero">
            <img class="hero-logo" src="img/logo.jpg" alt="Vidhya Vahan" width="140" height="140" loading="lazy">
            <h1>Vidhya <span>Vahan</span></h1>
            <p>Find your campus bus in seconds. Built for LNCT students, by students.</p>
            <button class="hero-cta" onclick="location.hash='#/login'">${ICONS.search} Find My Bus</button>
        </div>

        <div class="features">
            <h2>Why Vidhya Vahan?</h2>
            <div class="feature-grid">
                <div class="feature-card">
                    <div class="feature-icon feature-icon--search">${ICONS.search}</div>
                    <h3>Quick Search</h3>
                    <p>Source to destination, instant results</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon feature-icon--track">${ICONS.mapPin}</div>
                    <h3>Live Tracking</h3>
                    <p>Coming soon! Real-time bus location</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon feature-icon--time">${ICONS.clock}</div>
                    <h3>Timetable</h3>
                    <p>All stops with arrival times</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon feature-icon--safe">${ICONS.shield}</div>
                    <h3>Safe Travel</h3>
                    <p>Know your driver & bus details</p>
                </div>
            </div>
        </div>

        <div class="section section--alt" id="about">
            <h2>About Vidhya Vahan</h2>
            <p class="subtitle">Campus transport, simplified</p>
            <p class="about-text">
                Vidhya Vahan is a revolutionary bus tracking system designed specifically for college students in Bhopal. Our mission is to make your daily commute to college stress-free and efficient.
            </p>
            <p class="about-text" style="margin-top:8px">
                Powered by Everion Technologies, we provide real-time bus tracking, accurate arrival predictions, and smart notifications to ensure you never miss your bus again.
            </p>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-num">50+</div>
                    <div class="stat-label">Buses Tracked</div>
                </div>
                <div class="stat-card">
                    <div class="stat-num">10K+</div>
                    <div class="stat-label">Students Served</div>
                </div>
                <div class="stat-card">
                    <div class="stat-num">25+</div>
                    <div class="stat-label">Routes Covered</div>
                </div>
            </div>
        </div>

        <div class="section section--navy" id="everion">
            <h2>About Everion</h2>
            <p class="subtitle">The team behind Vidhya Vahan</p>
            <div class="company-block">
                <p class="company-desc">
                    Everion is a dynamic technology startup founded by passionate students from LNCT College, Bhopal. Our journey began with a simple yet powerful vision: to solve real-world problems through innovative technology solutions.
                </p>
                <p class="company-desc" style="margin-top:12px">
                    As college students ourselves, we intimately understand the challenges faced by our peers. This insight drives us to create practical, user-friendly applications that make a tangible difference in people's daily lives.
                </p>
                <div class="company-mission">
                    <p>"To bridge the gap between technology and everyday challenges, creating solutions that are not just innovative but also accessible and impactful for our community."</p>
                </div>
                <p class="company-desc" style="margin-top:12px">
                    Vidhya Vahan is our flagship project, born from our own experiences with unreliable college transportation. We're committed to expanding our portfolio with more solutions that address real problems faced by students and the wider community.
                </p>
            </div>
        </div>

        <div class="section" id="team">
            <h2>Meet Our Team</h2>
            <p class="subtitle">Powered by EVER!ON</p>
            <div class="team-grid">
                <div class="team-card">
                    <img class="team-avatar" src="img/team/trishul.jpg" alt="Trishul Singh Sisodiya" loading="lazy" width="72" height="72">
                    <h4>Trishul Singh Sisodiya</h4>
                    <div class="team-role">Founder & CEO</div>
                    <div class="team-bio">Trishul is the visionary behind Everion and the driving force behind Vidhya Vahan. As a student in the Department of Electronics and Communication at LNCT College, Bhopal, he combines technical expertise with entrepreneurial spirit to create innovative solutions for real-world problems.</div>
                    <button class="bio-toggle" onclick="this.previousElementSibling.classList.toggle('expanded');this.textContent=this.previousElementSibling.classList.contains('expanded')?'Show less':'Read more'">Read more</button>
                </div>
                <div class="team-card">
                    <img class="team-avatar" src="img/team/mehul.jpg" alt="Mehul Sahu" loading="lazy" width="72" height="72">
                    <h4>Mehul Sahu</h4>
                    <div class="team-role">COO</div>
                    <div class="team-bio">Mehul serves as the Chief Operating Officer, bringing exceptional project management skills. As a student of Electronics and Communication at LNCT, he combines technical knowledge with strong management capabilities and financial literacy.</div>
                    <button class="bio-toggle" onclick="this.previousElementSibling.classList.toggle('expanded');this.textContent=this.previousElementSibling.classList.contains('expanded')?'Show less':'Read more'">Read more</button>
                </div>
                <div class="team-card">
                    <img class="team-avatar" src="img/team/shreya.jpg" alt="Shreya Jain" loading="lazy" width="72" height="72">
                    <h4>Shreya Jain</h4>
                    <div class="team-role">CMO</div>
                    <div class="team-bio">Shreya is the Chief Marketing Officer, with outstanding marketing skills. As a student of LNCT, she brings strategic thinking to position Vidhya Vahan as the leading college bus tracking solution in Bhopal.</div>
                    <button class="bio-toggle" onclick="this.previousElementSibling.classList.toggle('expanded');this.textContent=this.previousElementSibling.classList.contains('expanded')?'Show less':'Read more'">Read more</button>
                </div>
                <div class="team-card">
                    <img class="team-avatar" src="img/team/siddhanth.jpg" alt="Siddhanth Rathore" loading="lazy" width="72" height="72">
                    <h4>Siddhanth Rathore</h4>
                    <div class="team-role">CTO</div>
                    <div class="team-bio">Siddhanth Rathore is the Chief Technology Officer, with a strong technology background from the Technology. With excellent backend development skills, he architects and maintains the robust technical infrastructure that powers Vidhya Vahan.</div>
                    <button class="bio-toggle" onclick="this.previousElementSibling.classList.toggle('expanded');this.textContent=this.previousElementSibling.classList.contains('expanded')?'Show less':'Read more'">Read more</button>
                </div>
                <div class="team-card">
                    <img class="team-avatar" src="img/team/shivani.jpg" alt="Shivani Nayak" loading="lazy" width="72" height="72">
                    <h4>Shivani Nayak</h4>
                    <div class="team-role">Tech Lead & Testing</div>
                    <div class="team-bio">Shivani is a student of Electronics and Communication at LNCT who brings extensive technical specialty. She manages testing protocols and provides crucial support to the CTO, ensuring Vidhya Vahan's reliability through comprehensive quality assurance.</div>
                    <button class="bio-toggle" onclick="this.previousElementSibling.classList.toggle('expanded');this.textContent=this.previousElementSibling.classList.contains('expanded')?'Show less':'Read more'">Read more</button>
                </div>
            </div>
        </div>

        <div class="section section--alt" id="contact">
            <h2>Contact Us</h2>
            <p class="subtitle">Got feedback? We'd love to hear!</p>
            <div class="contact-form">
                <input type="text" placeholder="Your Name" aria-label="Name">
                <input type="email" placeholder="Email Address" aria-label="Email">
                <textarea placeholder="Your Message..." aria-label="Message"></textarea>
                <button class="contact-submit" onclick="showToast('Thanks! We\\'ll get back to you.','success')">Send Message</button>
            </div>
        </div>

        <footer class="footer">
            <div class="footer-logos">
                <img src="img/logo.jpg" alt="Vidhya Vahan" width="36" height="36">
                <img src="img/everion-logo.jpg" alt="Everion Technologies" width="36" height="36">
                <img src="img/lnct-logo.png" alt="LNCT Group of Colleges" width="36" height="36">
            </div>
            <p><strong>Vidhya Vahan</strong> &middot; Powered by <strong>EVER!ON</strong></p>
            <p class="footer-college">LNCT Group of Colleges, Bhopal</p>
            <p style="margin-top:8px;opacity:0.5;font-size:11px">&copy; 2026 Vidhya Vahan. All rights reserved.</p>
        </footer>
        `;
    });

    // ===================================
    //  VIEW: LOGIN (#/login)
    // ===================================

    route('/login', async (app) => {
        let activeTab = 'student';

        function render() {
            app.innerHTML = `
            <div class="login-page">
                <div class="login-card">
                    <img class="login-logo" src="img/logo.jpg" alt="Vidhya Vahan" width="100" height="100">
                    <h2 class="login-title">Welcome Back!</h2>
                    <p class="login-subtitle">${activeTab === 'admin' ? 'Login to manage bus routes &amp; student details' : 'Login to find your bus'}</p>
                    <div class="login-tabs">
                        <button class="login-tab ${activeTab === 'student' ? 'active' : ''}" data-tab="student">Student</button>
                        <button class="login-tab ${activeTab === 'admin' ? 'active' : ''}" data-tab="admin">Admin</button>
                    </div>
                    <div class="login-error" id="loginError"></div>
                    <form class="login-form" id="loginForm">
                        ${activeTab === 'student' ? `
                            <input class="login-input" type="text" name="studentId" placeholder="Scholar ID" required aria-label="Scholar ID" autocomplete="username">
                        ` : `
                            <input class="login-input" type="text" name="username" placeholder="Username" required aria-label="Username" autocomplete="username">
                        `}
                        <input class="login-input" type="password" name="password" placeholder="Password" required aria-label="Password" autocomplete="current-password">
                        <button type="submit" class="login-submit">Login</button>
                    </form>
                </div>
                <a href="#/" class="login-back">&larr; Back to Home</a>
            </div>`;

            $$('.login-tab', app).forEach(btn => {
                btn.addEventListener('click', () => { activeTab = btn.dataset.tab; render(); });
            });

            $('#loginForm', app).addEventListener('submit', handleLogin);
        }

        async function handleLogin(e) {
            e.preventDefault();
            const form = e.target;
            const errEl = $('#loginError', app);
            errEl.classList.remove('visible');

            const btn = form.querySelector('.login-submit');
            btn.textContent = 'Logging in...';
            btn.disabled = true;

            try {
                if (activeTab === 'student') {
                    const resp = await apiPost('/api/student/login', {
                        scholarId: form.studentId.value.trim(),
                        password: form.password.value
                    });
                    if (resp.success) {
                        setSession({ role: 'student', name: resp.studentName || 'Student', id: form.studentId.value.trim() });
                        navigate('/student');
                    } else {
                        throw new Error(resp.message || 'Invalid credentials');
                    }
                } else {
                    const resp = await apiPost('/api/admin/login', {
                        adminId: form.username.value.trim(),
                        password: form.password.value
                    });
                    if (resp.success) {
                        setSession({ role: 'admin', name: resp.adminName || 'Admin' });
                        navigate('/admin');
                    } else {
                        throw new Error(resp.message || 'Invalid credentials');
                    }
                }
            } catch (err) {
                errEl.textContent = err.message || 'Login failed. Please try again.';
                errEl.classList.add('visible');
                btn.textContent = 'Login';
                btn.disabled = false;
            }
        }

        render();
    });

    // ===================================
    //  VIEW: STUDENT DASHBOARD (#/student)
    // ===================================

    route('/student', async (app) => {
        const session = getSession();
        if (!session || session.role !== 'student') { navigate('/login'); return; }

        let stops = [];
        let searchResults = null;
        let selectedSource = '';
        let selectedDest = 'LNCT College';
        let expandedCard = null;

        app.innerHTML = `
        <header class="header">
            <div class="header-brand">
                <img src="img/logo.jpg" alt="" width="36" height="36">
                Vidhya <span>Vahan</span>
            </div>
            <div class="header-actions">
                <button class="header-btn" id="logoutBtn" aria-label="Logout">${ICONS.logout}</button>
            </div>
        </header>
        <div class="student-hero">
            <p class="student-greeting">Hey there,</p>
            <p class="student-greeting-name">${esc(session.name)} 👋</p>
        </div>
        <div class="search-box">
            <h2>${ICONS.search} Search Buses</h2>
            <div class="search-field">
                <label>From</label>
                <div class="dropdown-wrap">
                    <input type="text" id="srcInput" placeholder="Enter source stop" autocomplete="off" aria-label="Source stop">
                </div>
            </div>
            <div class="search-field" style="position:relative">
                <label>To</label>
                <div class="dropdown-wrap">
                    <input type="text" id="destInput" value="LNCT College" placeholder="Enter destination stop" autocomplete="off" aria-label="Destination stop">
                </div>
                <div class="search-swap" id="swapBtn" title="Swap">${ICONS.swap}</div>
            </div>
            <button class="search-btn" id="searchBtn">Search Buses</button>
        </div>
        <div id="resultsArea" class="results-section"></div>`;

        $('#logoutBtn', app).addEventListener('click', () => { clearSession(); navigate('/'); });

        try {
            stops = await apiGet('/api/stops') || [];
        } catch { stops = []; }

        const srcInput = $('#srcInput', app);
        const destInput = $('#destInput', app);

        createDropdown(srcInput, stops, (v) => { selectedSource = v; });
        createDropdown(destInput, stops, (v) => { selectedDest = v; });

        $('#swapBtn', app).addEventListener('click', () => {
            const tmp = srcInput.value;
            srcInput.value = destInput.value;
            destInput.value = tmp;
            const tmp2 = selectedSource;
            selectedSource = selectedDest;
            selectedDest = tmp2;
        });

        $('#searchBtn', app).addEventListener('click', doSearch);

        async function doSearch() {
            const src = srcInput.value.trim();
            const dest = destInput.value.trim();
            if (!src || !dest) { showToast('Please select both source and destination', 'error'); return; }
            if (src.toLowerCase() === dest.toLowerCase()) { showToast('Source and destination cannot be the same', 'error'); return; }

            const area = $('#resultsArea', app);
            area.innerHTML = '<div class="skeleton skeleton-card"></div><div class="skeleton skeleton-card"></div><div class="skeleton skeleton-card"></div>';

            try {
                searchResults = await apiGet(`/buses/search?source=${encodeURIComponent(src)}&destination=${encodeURIComponent(dest)}`);
                renderResults(area, searchResults, src, dest);
            } catch (err) {
                area.innerHTML = `<div class="empty-state"><div class="empty-state-icon">⚠️</div><h3>Something went wrong</h3><p>${esc(err.message)}</p></div>`;
            }
        }

        function renderResults(area, buses, src, dest) {
            if (!buses || buses.length === 0) {
                area.innerHTML = `<div class="empty-state"><div class="empty-state-icon">🚌</div><h3>No buses found</h3><p>No buses running from ${esc(src)} to ${esc(dest)}</p></div>`;
                return;
            }

            area.innerHTML = `
                <div class="results-header">
                    <h3>${esc(src)} → ${esc(dest)}</h3>
                    <span class="results-count">${buses.length} bus${buses.length > 1 ? 'es' : ''}</span>
                </div>
                ${buses.map((b, i) => renderBusCard(b, i)).join('')}
            `;

            $$('.bus-card', area).forEach((card, i) => {
                card.addEventListener('click', () => {
                    const stops_el = card.querySelector('.bus-stops');
                    const isOpen = stops_el.classList.contains('open');
                    $$('.bus-stops', area).forEach(s => s.classList.remove('open'));
                    if (!isOpen) stops_el.classList.add('open');
                });
            });
        }

        function renderBusCard(bus, index) {
            const isActive = bus.status && bus.status.toLowerCase() === 'active';
            const isEst = !!bus.reversed;
            const departLabel = 'EST. DEPART';
            const arriveLabel = 'EST. ARRIVAL';
            const timePrefix = isEst ? '~' : '';
            const stopsHtml = (bus.stops || []).map((s, i, arr) => `
                <div class="stop-item">
                    <div class="stop-timeline">
                        <div class="stop-dot ${i === 0 || i === arr.length - 1 ? 'stop-dot--active' : ''}"></div>
                        ${i < arr.length - 1 ? '<div class="stop-line"></div>' : ''}
                    </div>
                    <div class="stop-info">
                        <div class="stop-name">${esc(s.name)}</div>
                        <div class="stop-time-text">${isEst ? '~' : ''}${esc(s.time || '')}</div>
                    </div>
                </div>
            `).join('');

            return `
            <div class="bus-card">
                <div class="bus-card-top">
                    <div>
                        <div class="bus-name">${esc(bus.name)}</div>
                        <div class="bus-number">#${esc(bus.busNumber)} &middot; ${esc(bus.route || '')}</div>
                    </div>
                    <div class="bus-status bus-status--${isActive ? 'active' : 'inactive'}">
                        <span class="bus-status-dot"></span>
                        ${isActive ? 'Active' : 'Inactive'}
                    </div>
                </div>
                <div class="bus-card-middle">
                    <div class="bus-time">
                        <div class="bus-time-value">${timePrefix}${esc(bus.departureTime || '--')}</div>
                        <div class="bus-time-label">${departLabel}</div>
                    </div>
                    <div class="bus-route-line">
                        <div class="bus-route-arrow">${ICONS.arrow}</div>
                    </div>
                    <div class="bus-time">
                        <div class="bus-time-value">${timePrefix}${esc(bus.arrivalTime || '--')}</div>
                        <div class="bus-time-label">${arriveLabel}</div>
                    </div>
                </div>
                <div class="bus-card-bottom">
                    <div class="bus-driver">
                        <span class="bus-driver-icon">${ICONS.user}</span>
                        ${esc(bus.driverName || 'Driver N/A')}
                    </div>
                    <span class="expand-hint">Tap for stops ${ICONS.chevDown}</span>
                </div>
                <div class="bus-stops">
                    <div class="bus-stops-inner">${stopsHtml}</div>
                </div>
            </div>`;
        }
    });

    // ===================================
    //  VIEW: ADMIN DASHBOARD (#/admin)
    // ===================================

    route('/admin', async (app) => {
        const session = getSession();
        if (!session || session.role !== 'admin') { navigate('/login'); return; }

        let activeTab = 'buses';
        let buses = [];
        let students = [];

        async function loadData() {
            try { buses = await apiGet('/api/admin/buses') || []; } catch { buses = []; }
            try { students = await apiGet('/api/admin/students') || []; } catch { students = []; }
        }

        function render() {
            app.innerHTML = `
            <header class="header">
                <div class="header-brand">
                    <img src="img/logo.jpg" alt="" width="36" height="36">
                    Vidhya <span>Vahan</span>
                </div>
                <div class="header-actions">
                    <button class="header-btn" id="logoutBtn" aria-label="Logout">${ICONS.logout}</button>
                </div>
            </header>
            <div class="admin-tabs">
                <button class="admin-tab ${activeTab === 'buses' ? 'active' : ''}" data-tab="buses">Buses</button>
                <button class="admin-tab ${activeTab === 'students' ? 'active' : ''}" data-tab="students">Students</button>
            </div>
            <div class="admin-content" id="adminContent"></div>
            <button class="fab" id="fabBtn" aria-label="Add new">${ICONS.plus}</button>
            <div class="modal-overlay" id="modalOverlay">
                <div class="modal" id="modal"></div>
            </div>`;

            $$('.admin-tab', app).forEach(btn => {
                btn.addEventListener('click', () => { activeTab = btn.dataset.tab; renderContent(); bindTabs(); });
            });
            bindTabs();

            $('#logoutBtn', app).addEventListener('click', () => { clearSession(); navigate('/'); });
            $('#fabBtn', app).addEventListener('click', () => {
                activeTab === 'buses' ? openBusModal() : openStudentModal();
            });
            $('#modalOverlay', app).addEventListener('click', (e) => {
                if (e.target.id === 'modalOverlay') closeModal();
            });

            renderContent();
        }

        function bindTabs() {
            $$('.admin-tab', app).forEach(btn => {
                btn.addEventListener('click', () => { activeTab = btn.dataset.tab; renderContent(); });
            });
        }

        function renderContent() {
            $$('.admin-tab', app).forEach(t => t.classList.toggle('active', t.dataset.tab === activeTab));
            const content = $('#adminContent', app);
            if (activeTab === 'buses') renderBusList(content);
            else renderStudentList(content);
        }

        let busSearchQuery = '';
        let studentSearchQuery = '';

        function renderBusList(el) {
            if (buses.length === 0) {
                el.innerHTML = '<div class="empty-state"><div class="empty-state-icon">🚌</div><h3>No buses yet</h3><button class="add-new-btn" data-action="addBus">${ICONS.plus} Add New Bus</button></div>';
                el.querySelector('[data-action="addBus"]')?.addEventListener('click', () => openBusModal());
                return;
            }

            const q = busSearchQuery.toLowerCase();
            const filtered = q ? buses.filter(b =>
                (b.name || '').toLowerCase().includes(q) ||
                (b.busNumber || '').toLowerCase().includes(q) ||
                (b.route || '').toLowerCase().includes(q) ||
                (b.driverName || '').toLowerCase().includes(q)
            ) : buses;

            el.innerHTML = `
                <button class="add-new-btn" id="addBusBtn">${ICONS.plus} Add New Bus</button>
                <div class="admin-search">
                    ${ICONS.search}
                    <input type="text" id="busSearch" placeholder="Search by name, route, number, driver..." value="${esc(busSearchQuery)}">
                </div>
            ` + (filtered.length === 0 ? `
                <div class="admin-no-results"><strong>No buses found</strong>No results for "${esc(busSearchQuery)}"</div>
            ` : filtered.map(b => `
                <div class="admin-card" data-id="${b.id}">
                    <div class="admin-card-info">
                        <h4>${esc(b.name)} <span style="color:var(--gray-400);font-weight:400">#${esc(b.busNumber)}</span></h4>
                        <p>${esc(b.route || '')} &middot; ${esc(b.status)} &middot; ${(b.stops || []).length} stops</p>
                    </div>
                    <div class="admin-card-actions">
                        <button class="btn-icon btn-icon--edit" data-action="edit" data-id="${b.id}" aria-label="Edit">${ICONS.edit}</button>
                        <button class="btn-icon btn-icon--delete" data-action="delete" data-id="${b.id}" aria-label="Delete">${ICONS.trash}</button>
                    </div>
                </div>
            `).join(''));

            $('#addBusBtn', el).addEventListener('click', () => openBusModal());

            const searchInput = $('#busSearch', el);
            searchInput.addEventListener('input', (e) => {
                busSearchQuery = e.target.value;
                renderBusList(el);
            });
            searchInput.focus();
            searchInput.setSelectionRange(searchInput.value.length, searchInput.value.length);

            el.addEventListener('click', async (e) => {
                const btn = e.target.closest('[data-action]');
                if (!btn) return;
                const id = Number(btn.dataset.id);
                if (btn.dataset.action === 'edit') {
                    openBusModal(buses.find(b => b.id === id));
                } else if (btn.dataset.action === 'delete') {
                    if (confirm('Delete this bus?')) {
                        try { await apiDelete(`/api/admin/buses/${id}`); buses = buses.filter(b => b.id !== id); renderBusList(el); showToast('Bus deleted', 'success'); }
                        catch (err) { showToast(err.message, 'error'); }
                    }
                }
            });
        }

        function renderStudentList(el) {
            if (students.length === 0) {
                el.innerHTML = '<div class="empty-state"><div class="empty-state-icon">🎓</div><h3>No students yet</h3><button class="add-new-btn" data-action="addStudent">${ICONS.plus} Add New Student</button></div>';
                el.querySelector('[data-action="addStudent"]')?.addEventListener('click', () => openStudentModal());
                return;
            }

            const q = studentSearchQuery.toLowerCase();
            const filtered = q ? students.filter(s =>
                (s.studentName || '').toLowerCase().includes(q) ||
                (s.scholarId || '').toLowerCase().includes(q)
            ) : students;

            el.innerHTML = `
                <button class="add-new-btn" id="addStudentBtn">${ICONS.plus} Add New Student</button>
                <div class="admin-search">
                    ${ICONS.search}
                    <input type="text" id="studentSearch" placeholder="Search by name or Scholar ID..." value="${esc(studentSearchQuery)}">
                </div>
            ` + (filtered.length === 0 ? `
                <div class="admin-no-results"><strong>No students found</strong>No results for "${esc(studentSearchQuery)}"</div>
            ` : filtered.map(s => `
                <div class="admin-card" data-id="${s.id}">
                    <div class="admin-card-info" data-action="editStudent" data-id="${s.id}" style="cursor:pointer">
                        <h4>${esc(s.studentName || '')}</h4>
                        <p>Scholar ID: ${esc(s.scholarId || '')} &middot; ${s.active ? '✅ Active' : '❌ Inactive'}</p>
                    </div>
                    <div class="admin-card-actions">
                        <button class="btn-icon" data-action="editStudent" data-id="${s.id}" aria-label="Edit">${ICONS.edit || '✏️'}</button>
                        <button class="btn-icon btn-icon--delete" data-action="deleteStudent" data-id="${s.id}" aria-label="Delete">${ICONS.trash}</button>
                    </div>
                </div>
            `).join(''));

            $('#addStudentBtn', el).addEventListener('click', () => openStudentModal());

            const searchInput = $('#studentSearch', el);
            searchInput.addEventListener('input', (e) => {
                studentSearchQuery = e.target.value;
                renderStudentList(el);
            });
            searchInput.focus();
            searchInput.setSelectionRange(searchInput.value.length, searchInput.value.length);

            el.addEventListener('click', async (e) => {
                const editBtn = e.target.closest('[data-action="editStudent"]');
                if (editBtn) {
                    const id = Number(editBtn.dataset.id);
                    const student = students.find(s => s.id === id);
                    if (student) openStudentModal(student);
                    return;
                }
                const delBtn = e.target.closest('[data-action="deleteStudent"]');
                if (!delBtn) return;
                const id = Number(delBtn.dataset.id);
                if (confirm('Delete this student?')) {
                    try { await apiDelete(`/api/admin/students/${id}`); students = students.filter(s => s.id !== id); renderStudentList(el); showToast('Student deleted', 'success'); }
                    catch (err) { showToast(err.message, 'error'); }
                }
            });
        }

        // ---- BUS MODAL ----
        function openBusModal(bus) {
            const isEdit = !!bus;
            const modal = $('#modal', app);
            const stops = bus ? (bus.stops || []) : [{ name: '', time: '' }];

            modal.innerHTML = `
            <div class="modal-handle"></div>
            <h3>${isEdit ? 'Edit Bus' : 'Add New Bus'}</h3>
            <form class="modal-form" id="busForm">
                <label>Bus Number</label>
                <input name="busNumber" value="${esc(bus?.busNumber || '')}" placeholder="e.g. MP04-1234" required>
                <label>Bus Name</label>
                <input name="busName" value="${esc(bus?.name || '')}" placeholder="e.g. Kolar Express" required>
                <label>Route Name</label>
                <input name="routeName" value="${esc(bus?.route || '')}" placeholder="e.g. Kolar - LNCT" required>
                <label>Driver Name</label>
                <input name="driverName" value="${esc(bus?.driverName || '')}" placeholder="e.g. Ramesh Kumar">
                <label>Status</label>
                <select name="status">
                    <option value="Active" ${bus?.status === 'Active' ? 'selected' : ''}>Active</option>
                    <option value="Inactive" ${bus?.status === 'Inactive' ? 'selected' : ''}>Inactive</option>
                </select>
                <label>Capacity</label>
                <input name="capacity" type="number" value="${bus?.capacity || 40}" min="1" required>
                <label>Campus Location</label>
                <input name="campusLocation" value="${esc(bus?.campusLocation || 'LNCT Campus')}" placeholder="LNCT Campus" required>
                <label>Stops</label>
                <div class="stop-editor" id="stopEditor">
                    ${stops.map((s, i) => renderStopField(s, i)).join('')}
                </div>
                <button type="button" class="btn-add-stop" id="addStopBtn">+ Add Stop</button>
                <div class="modal-actions">
                    <button type="button" class="modal-btn-cancel" id="cancelBtn">Cancel</button>
                    <button type="submit" class="modal-btn-save">${isEdit ? 'Update' : 'Create'}</button>
                </div>
            </form>`;

            openModalOverlay();

            $('#cancelBtn', app).addEventListener('click', closeModal);
            $('#addStopBtn', app).addEventListener('click', () => {
                const ed = $('#stopEditor', app);
                const count = ed.children.length;
                ed.insertAdjacentHTML('beforeend', renderStopField({ name: '', time: '' }, count));
            });

            modal.addEventListener('click', (e) => {
                if (e.target.closest('.btn-remove')) {
                    const item = e.target.closest('.stop-editor-item');
                    if ($('#stopEditor', app).children.length > 1) item.remove();
                }
            });

            $('#busForm', app).addEventListener('submit', async (e) => {
                e.preventDefault();
                const fd = new FormData(e.target);
                const stopEls = $$('.stop-editor-item', app);
                const stopsData = stopEls.map(el => ({
                    stopName: el.querySelector('[name="stopName"]').value.trim(),
                    arrivalTime: el.querySelector('[name="arrivalTime"]').value.trim(),
                    latitude: 0, longitude: 0
                })).filter(s => s.stopName);

                if (stopsData.length === 0) { showToast('Add at least one stop', 'error'); return; }

                const payload = {
                    busNumber: fd.get('busNumber').trim(),
                    busName: fd.get('busName').trim(),
                    routeName: fd.get('routeName').trim(),
                    driverName: fd.get('driverName').trim(),
                    status: fd.get('status'),
                    capacity: Number(fd.get('capacity')),
                    campusLocation: fd.get('campusLocation').trim(),
                    stops: stopsData
                };

                try {
                    if (isEdit) {
                        const updated = await apiPut(`/api/admin/buses/${bus.id}`, payload);
                        buses = buses.map(b => b.id === bus.id ? updated : b);
                        showToast('Bus updated!', 'success');
                    } else {
                        const created = await apiPost('/api/admin/buses', payload);
                        buses.push(created);
                        showToast('Bus created!', 'success');
                    }
                    closeModal();
                    renderContent();
                } catch (err) { showToast(err.message, 'error'); }
            });
        }

        function renderStopField(stop, index) {
            return `
            <div class="stop-editor-item">
                <input name="stopName" value="${esc(stop.name || '')}" placeholder="Stop name" style="flex:2">
                <input name="arrivalTime" value="${esc(stop.time || '')}" placeholder="Time (e.g. 8:30 AM)" style="flex:1">
                <button type="button" class="btn-remove" aria-label="Remove stop">&times;</button>
            </div>`;
        }

        // ---- STUDENT MODAL ----
        function openStudentModal(student) {
            const isEdit = !!student;
            const modal = $('#modal', app);
            modal.innerHTML = `
            <div class="modal-handle"></div>
            <h3>${isEdit ? 'Edit Student' : 'Add New Student'}</h3>
            <form class="modal-form" id="studentForm">
                <label>Student Name</label>
                <input name="studentName" value="${esc(student?.studentName || '')}" placeholder="Full Name" required>
                <label>Scholar ID</label>
                <input name="scholarId" value="${esc(student?.scholarId || '')}" placeholder="e.g. 2024BTCS001" required>
                <label>${isEdit ? 'New Password (leave blank to keep current)' : 'Password'}</label>
                <input name="password" type="password" placeholder="${isEdit ? 'Leave blank to keep unchanged' : 'Set password'}" ${isEdit ? '' : 'required'}>
                <div class="modal-actions">
                    <button type="button" class="modal-btn-cancel" id="cancelBtn">Cancel</button>
                    <button type="submit" class="modal-btn-save">${isEdit ? 'Update' : 'Create'}</button>
                </div>
            </form>`;

            openModalOverlay();
            $('#cancelBtn', app).addEventListener('click', closeModal);

            $('#studentForm', app).addEventListener('submit', async (e) => {
                e.preventDefault();
                const fd = new FormData(e.target);
                const payload = {
                    studentName: fd.get('studentName').trim(),
                    scholarId: fd.get('scholarId').trim(),
                    password: fd.get('password') || null
                };
                try {
                    if (isEdit) {
                        const updated = await apiPut(`/api/admin/students/${student.id}`, payload);
                        const idx = students.findIndex(s => s.id === student.id);
                        if (idx >= 0) students[idx] = updated;
                    } else {
                        if (!payload.password) { showToast('Password is required', 'error'); return; }
                        const created = await apiPost('/api/admin/students', payload);
                        students.push(created);
                    }
                    closeModal();
                    renderContent();
                    showToast(isEdit ? 'Student updated!' : 'Student added!', 'success');
                } catch (err) { showToast(err.message, 'error'); }
            });
        }

        function openModalOverlay() { $('#modalOverlay', app).classList.add('open'); }
        function closeModal() { $('#modalOverlay', app).classList.remove('open'); }

        await loadData();
        render();
    });

    // ---- BOOT ----

    function boot() {
        initOffline();
        window.addEventListener('hashchange', handleRoute);
        handleRoute();

        if ('serviceWorker' in navigator) {
            navigator.serviceWorker.register('sw.js').catch(() => {});
        }
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', boot);
    } else {
        boot();
    }

    window.showToast = showToast;
    window.navigate = navigate;
})();
