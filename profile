<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="theme-color" content="#123c32"><meta name="description" content="Independent community rewards platform concept."><title>TripAdvisor Rewards — Community Rewards</title>
<style>
:root{--green:#123c32;--green2:#1d5b49;--lime:#c9ef76;--paper:#f5f7f2;--ink:#17251f;--muted:#718078;--line:#e2e9e1;--white:#fff}*{box-sizing:border-box}body{margin:0;background:var(--paper);color:var(--ink);font:15px/1.55 Inter,system-ui,Arial,sans-serif}button,input{font:inherit}button,a{cursor:pointer}a{color:inherit;text-decoration:none}.wrap{width:min(1120px,calc(100% - 36px));margin:auto}header{background:#fff;border-bottom:1px solid var(--line);position:sticky;top:0;z-index:5}.nav{height:72px;display:flex;align-items:center;justify-content:space-between;gap:20px}.menuToggle{border:0;background:transparent;color:var(--green);font-size:27px;line-height:1;padding:8px 12px;cursor:pointer;border-radius:10px}.menuToggle:hover{background:#edf3eb}.sideMenu{position:fixed;z-index:20;top:0;left:0;width:min(300px,82vw);height:100dvh;background:#fff;box-shadow:15px 0 45px #071e1930;transform:translateX(-110%);transition:transform .22s ease;padding:22px;display:flex;flex-direction:column;gap:8px}.sideMenu.open{transform:translateX(0)}.menuShade{position:fixed;inset:0;background:#071e1970;z-index:19;opacity:0;visibility:hidden;transition:opacity .2s}.menuShade.open{opacity:1;visibility:visible}.sideMenuHead{display:flex;align-items:center;justify-content:space-between;color:var(--green);font-size:20px;margin-bottom:18px}.menuClose{border:0;background:#edf3eb;border-radius:50%;width:36px;height:36px;font-size:24px;color:var(--green)}.sideMenu>a{padding:13px 12px;border-radius:10px;color:#42584c;font-weight:700}.sideMenu>a:hover{background:#edf3eb}.brand{font-size:19px;font-weight:850;color:var(--green);letter-spacing:-.6px}.brand i{display:inline-grid;place-items:center;background:var(--green);color:var(--lime);width:34px;height:34px;border-radius:11px;margin-right:8px;font-style:normal}.links{display:flex;gap:24px;color:#52635a;font-size:13px}.btn{border:0;border-radius:999px;background:var(--lime);color:var(--green);padding:12px 19px;font-weight:800}.btn.dark{background:var(--green);color:#fff}.btn.line{background:transparent;border:1px solid var(--line);color:var(--green)}.hero{background:var(--green);color:#fff;padding:74px 0 78px;overflow:hidden}.heroGrid{display:grid;grid-template-columns:1.1fr .9fr;gap:45px;align-items:center}.tag{font-size:11px;text-transform:uppercase;letter-spacing:2px;color:#c9e99c;font-weight:800}.hero h1{font-size:clamp(40px,6vw,68px);line-height:1.02;letter-spacing:-3px;margin:18px 0}.hero h1 em{color:var(--lime);font-style:normal}.hero p{color:#c7d8d0;max-width:550px;font-size:17px}.actions{display:flex;gap:12px;flex-wrap:wrap;margin-top:27px}.tile{background:#f7f8f1;color:var(--green);border-radius:24px;padding:30px;box-shadow:0 24px 70px #071e1980;transform:rotate(2deg)}.tile small{color:#6c7d72;font-weight:800;letter-spacing:1px}.tile h2{font-size:30px;line-height:1.1;letter-spacing:-1px}.points{background:#e9f1e7;border-radius:16px;padding:15px;display:flex;justify-content:space-between;align-items:center}.points strong{font-size:25px}.section{padding:70px 0}.section h2{font-size:clamp(29px,4vw,43px);letter-spacing:-1.8px;line-height:1.1;color:var(--green);margin:10px 0}.lead{color:var(--muted);max-width:680px}.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-top:30px}.card{background:#fff;border:1px solid var(--line);border-radius:19px;padding:24px}.card h3{color:var(--green);margin:10px 0}.card p{color:var(--muted);font-size:14px;margin:0}.icon{width:42px;height:42px;border-radius:13px;background:#e7f1e6;display:grid;place-items:center;font-size:20px}.app{background:#edf3eb}.panel{background:#fff;border:1px solid var(--line);border-radius:22px;padding:26px;margin-top:25px}.tabs{display:flex;gap:8px;flex-wrap:wrap;margin-bottom:20px}.tab{padding:10px 16px;border-radius:30px;border:1px solid var(--line);background:white;color:#53655b;font-weight:700}.tab.active{background:var(--green);color:white;border-color:var(--green)}.authgrid{display:grid;grid-template-columns:1fr 1fr;gap:30px}.field{display:block;margin:13px 0;color:#506057;font-size:13px;font-weight:700}.field input{display:block;width:100%;padding:13px;border:1px solid #dce5dc;border-radius:11px;margin-top:6px;background:#fbfcfa}.hidden{display:none!important}.status{padding:12px 14px;border-radius:12px;background:#f1f5ef;color:#526459;font-size:13px;margin:12px 0}.status.error{background:#fff0ed;color:#9b3c2b}.status.ok{background:#e9f5e8;color:#275c35}.dashTop{display:flex;justify-content:space-between;gap:15px;align-items:center;flex-wrap:wrap}.balance{background:var(--green);color:#fff;padding:24px;border-radius:18px;min-width:210px}.balance strong{display:block;font-size:36px;color:var(--lime)}table{width:100%;border-collapse:collapse;margin-top:14px}th,td{text-align:left;padding:12px;border-bottom:1px solid var(--line);font-size:13px}th{color:#718078}.adminbox{border:1px dashed #b8c8b8;padding:18px;border-radius:14px;margin-top:20px}.footer{background:#0c2922;color:#d9e5de;padding:35px 0;font-size:12px}.footer p{color:#a8bdb2;max-width:700px}.muted{color:var(--muted);font-size:13px}.tierGrid{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin-top:18px}.tierCard{background:#fff;border:1px solid var(--line);border-radius:17px;padding:17px}.tierCard.current{outline:2px solid var(--green);background:#f4faef}.tierName{font-weight:900;font-size:17px;color:var(--green)}.tierMin{font-size:12px;color:var(--muted);margin:5px 0 10px}.tierPerk{font-size:12px;color:#53645a;margin:6px 0}.progressTrack{height:10px;background:#e7ede5;border-radius:20px;overflow:hidden;margin:10px 0}.progressFill{height:100%;background:var(--lime);width:0%;border-radius:20px}.tierInfo{background:#f3f7ef;border-radius:14px;padding:16px;margin-top:14px;color:#456052;font-size:13px}@media(max-width:760px){.tierGrid{grid-template-columns:repeat(2,1fr)}}.pill{background:#e9f3e6;border-radius:20px;padding:5px 10px;color:#315c3f;font-size:11px;font-weight:800}
.placeTools{display:flex;gap:10px;flex-wrap:wrap;margin:22px 0}.placeTools input{flex:1;min-width:210px;padding:13px 15px;border:1px solid var(--line);border-radius:12px;background:#fff}
.placeGrid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px;margin-top:22px}.placeCard{background:#fff;border:1px solid var(--line);border-radius:18px;padding:20px;min-width:0}.placeCard h3{color:var(--green);margin:5px 0}.placeMeta{font-size:12px;color:var(--muted)}.placeActions{display:flex;gap:8px;flex-wrap:wrap;margin:14px 0}.placeReviews{border-top:1px solid var(--line);padding-top:12px;margin-top:12px}.reviewItem{padding:10px 0;border-bottom:1px solid var(--line)}.reviewStars{color:#b27b13;letter-spacing:2px}.reviewForm{background:#f5f8f2;border-radius:13px;padding:14px;margin-top:12px}.reviewForm input,.reviewForm select,.reviewForm textarea{width:100%;padding:11px;border:1px solid #dce5dc;border-radius:9px;background:#fff;margin:5px 0 10px;font:inherit}.reviewForm textarea{min-height:90px;resize:vertical}.placeAdminReview{border:1px solid var(--line);border-radius:12px;padding:12px;margin:10px 0;background:#fff}.placeRating{font-size:13px;color:#87601b;font-weight:800}
@media(max-width:760px){.placeGrid{grid-template-columns:1fr}}
@media(max-width:760px){.heroGrid,.authgrid{grid-template-columns:1fr}.grid{grid-template-columns:1fr}.links{display:none}.nav{gap:8px}.brand{font-size:16px}.menuToggle{padding:7px 9px}.hero{padding:55px 0}.tile{transform:none}.section{padding:52px 0}.nav{height:64px}}

/* Floating member help chatbot */
.help-launch{position:fixed;right:20px;bottom:20px;z-index:40;border:0;border-radius:999px;background:var(--green);color:#fff;padding:14px 19px;font-weight:850;box-shadow:0 8px 28px #071e1940;display:flex;align-items:center;gap:9px}.help-launch span{font-size:20px}.help-panel{position:fixed;right:20px;bottom:84px;z-index:41;width:min(370px,calc(100vw - 28px));height:min(530px,calc(100dvh - 115px));background:#fff;border:1px solid var(--line);border-radius:20px;box-shadow:0 18px 60px #071e1940;display:flex;flex-direction:column;overflow:hidden}.help-head{background:var(--green);color:#fff;padding:16px;display:flex;align-items:center;justify-content:space-between}.help-head small{display:block;color:#c9d8ce;font-size:12px}.help-close{border:0;background:#ffffff20;color:#fff;border-radius:50%;width:34px;height:34px;font-size:22px}.help-messages{padding:15px;overflow:auto;flex:1;background:#f7f9f5;display:flex;flex-direction:column;gap:10px}.help-msg{max-width:88%;padding:10px 12px;border-radius:13px;background:#fff;border:1px solid var(--line);font-size:13px;white-space:pre-wrap;overflow-wrap:anywhere}.help-msg.user{align-self:flex-end;background:#e8f2e5;border-color:#d6e7d3}.help-msg.admin{align-self:flex-start;background:#edf4ff;border-color:#d7e5fb}.help-quick{padding:9px 12px;display:flex;gap:7px;flex-wrap:wrap;border-top:1px solid var(--line)}.help-quick button{border:1px solid var(--line);background:#fff;color:var(--green);border-radius:20px;padding:6px 9px;font-size:11px;font-weight:750}.help-form{display:flex;gap:8px;padding:12px;border-top:1px solid var(--line)}.help-form input{min-width:0;flex:1;border:1px solid var(--line);border-radius:11px;padding:11px;font:inherit}.help-form button{border:0;border-radius:11px;background:var(--green);color:#fff;padding:0 15px;font-weight:800}@media(max-width:480px){.help-launch{right:14px;bottom:14px}.help-panel{right:10px;bottom:76px}}
</style>
<style>
body[data-page]:not([data-page="home"]) .hero,
body[data-page]:not([data-page="home"]) #how,
body[data-page]:not([data-page="home"]) footer{display:none!important}
body[data-page]:not([data-page="home"]) #account{display:block!important}
body[data-page]:not([data-page="home"]) #account>.wrap>.tag,
body[data-page]:not([data-page="home"]) #account>.wrap>h2,
body[data-page]:not([data-page="home"]) #account>.wrap>.lead{display:none!important}
body[data-page]:not([data-page="home"]) #account>.wrap>.panel{margin-top:0}
body[data-page]:not([data-page="home"]) #signedIn>.dashTop{display:none!important}
body[data-page="membership"] #membership{display:block!important}
body[data-page]:not([data-page="membership"]) #membership{display:none!important}
body[data-page="membership"] #memberPages{display:none!important}
body[data-page="start-optimization"] #write-reviews{display:block!important}
body[data-page]:not([data-page="start-optimization"]) #write-reviews{display:none!important}
body[data-page="start-optimization"] #account{display:none!important}
body[data-page="customer-service"] #account,
body[data-page="customer-service"] #write-reviews{display:none!important}
body[data-page="customer-service"] #helpPanel{display:flex!important}
body[data-page]:not([data-page="customer-service"]):not([data-page="home"]) #helpPanel{display:none!important}
body[data-page]:not([data-page="membership"]):not([data-page="start-optimization"]):not([data-page="customer-service"]) #memberPages{display:block!important}
body[data-page="profile"] #profile,
body[data-page="invitation-code"] #invitation,
body[data-page="record"] #record,
body[data-page="deposit"] #deposit,
body[data-page="deposit-history"] #deposit-history,
body[data-page="withdrawal"] #withdrawal,
body[data-page="withdrawal-history"] #withdrawal-history,
body[data-page="transaction-history"] #transaction-history{display:block!important}
body[data-page]:not([data-page="profile"]) #profile,
body[data-page]:not([data-page="invitation-code"]) #invitation,
body[data-page]:not([data-page="record"]) #record,
body[data-page]:not([data-page="deposit"]) #deposit,
body[data-page]:not([data-page="deposit-history"]) #deposit-history,
body[data-page]:not([data-page="withdrawal"]) #withdrawal,
body[data-page]:not([data-page="withdrawal-history"]) #withdrawal-history,
body[data-page]:not([data-page="transaction-history"]) #transaction-history{display:none!important}
body[data-page]:not([data-page="home"]) #account .memberPage{padding:8px 0}
</style></head>
<body id="home">
<header><div class="wrap nav"><button class="menuToggle hidden" id="menuToggle" aria-label="Open menu" aria-expanded="false" onclick="toggleMenu()">☰</button><a class="brand" href="#"><i>✦</i>TripAdvisor Rewards</a><nav class="links"><a href="#how">Website details</a><a href="#account" onclick="openMemberArea()">My account</a></nav><button class="btn" id="authCta" onclick="openMemberArea()">Sign in / Join</button></div></header>
<div class="menuShade hidden" id="menuShade" onclick="toggleMenu(false)"></div><aside class="sideMenu hidden" id="sideMenu" aria-hidden="true"><div class="sideMenuHead"><b>Menu</b><button class="menuClose" onclick="toggleMenu(false)" aria-label="Close menu">×</button></div><a href="index.html" onclick="toggleMenu(false)">Home</a><a href="start-optimization.html" onclick="toggleMenu(false)">Start Optimization</a><a href="membership.html" onclick="toggleMenu(false)">Membership</a><a href="invitation-code.html" onclick="toggleMenu(false)">Invitation Code</a><a href="profile.html" onclick="toggleMenu(false)">Profile</a><a href="record.html" onclick="toggleMenu(false)">Record</a><a href="deposit.html" onclick="toggleMenu(false)">Deposit</a><a href="deposit-history.html" onclick="toggleMenu(false)">Deposit History</a><a href="withdrawal.html" onclick="toggleMenu(false)">Withdrawal</a><a href="withdrawal-history.html" onclick="toggleMenu(false)">Withdrawal History</a><a href="transaction-history.html" onclick="toggleMenu(false)">Transaction History</a><a href="#helpLaunch" onclick="toggleMenu(false);helpOpen(true)">Customer Service</a><button class="btn line" type="button" onclick="toggleMenu(false);signOut()">Sign Out</button></aside>
<main><section class="hero"><div class="wrap heroGrid"><div><div class="tag">Community • Contributions • Rewards</div><h1>Your reviews.<br><em>Your points.</em></h1><p>A community rewards platform concept where members can share genuine experiences of places around the world and track points transparently.</p><div class="actions"><button class="btn" id="heroAuthCta" onclick="openMemberArea()">Create an account →</button><a class="btn line" href="#how" style="color:white;border-color:#ffffff55">How it works</a></div></div><div class="tile"><small>MEMBER POINTS OVERVIEW</small><h2>Good contributions<br>deserve recognition.</h2><p style="color:#6d7c72">Share genuine place reviews, build your membership level and follow your points history.</p><div class="points"><span><small>YOUR POINTS</small><strong id="heroPoints">—</strong></span><span style="font-size:30px">✧</span></div><p class="muted">Points are programme points, not money.</p></div></div></section>
<section class="section" id="how"><div class="wrap"><div class="tag" style="color:#60826a">Website details</div><h2>How TripAdvisor Rewards Works</h2><p class="lead">1. Create an account and sign in. 2. Submit genuine reviews only for places you have visited. 3. View your points and membership level after administrator approval.</p></div></section>

<section class="section app hidden" id="write-reviews"><div class="wrap"><div class="tag" style="color:#60826a">Member contribution</div><h2>Write reviews one by one</h2><p class="lead">Complete and submit one place review to unlock the next place. Every review is sent to an administrator for approval.</p><div id="reviewQueue" class="panel"><div class="status">Sign in to start your review queue.</div></div></div></section><section class="section app hidden" id="account"><div class="wrap"><div class="tag" style="color:#60826a">Member area</div><h2>Your rewards dashboard</h2><p class="lead">Sign up or sign in to access your private account. Sign in or create an account securely with the connected rewards database.</p><div class="panel"><div id="signedOut"><div class="tabs"><button class="tab active" id="loginTab" onclick="switchMode('login')">Sign in</button><button class="tab" id="signupTab" onclick="switchMode('signup')">Create account</button></div><div class="authgrid"><div><h3 id="formTitle">Welcome back</h3><form id="authForm"><label class="field">Email address<input id="email" type="email" required autocomplete="email" placeholder="you@example.com"></label><label class="field">Password<input id="password" type="password" required minlength="8" autocomplete="current-password" placeholder="At least 8 characters"></label><label class="field hidden" id="referralField">Referral code (optional)<input id="referralCode" type="text" maxlength="20" autocomplete="off" placeholder="Enter referral code"></label><button class="btn dark" id="authSubmit" type="submit">Sign in securely</button></form><div id="authStatus" class="status">Your account is private. Never share your password or verification link.</div></div><div><h3>Your account</h3><p class="muted">Sign in to access your personal dashboard, membership level, points history and review tasks. Never share your password or verification link.</p></div></div></div>
<div id="signedIn" class="hidden"><div class="dashTop"><div><span class="pill" id="rolePill">MEMBER</span><h3 id="welcome">Welcome</h3><p class="muted" id="userEmail"></p></div><button class="btn line" onclick="signOut()">Sign out</button></div><section class="section" id="membership"><div class="wrap"><div class="tag" style="color:#60826a">Four membership levels</div><h2>Higher level. Bigger rewards.</h2><p class="lead">Your membership level is based on the number of reviews approved by our administrators. Pending reviews do not count.</p><div class="tierGrid"><article class="tierCard"><div class="tierName">🥈 Silver</div><div class="tierMin">0–30 approved reviews</div><div class="tierPerk">• Standard points on approved contributions</div><div class="tierPerk">• Silver member profile badge</div></article><article class="tierCard"><div class="tierName">🥇 Gold</div><div class="tierMin">31–49 approved reviews</div><div class="tierPerk">• 1.10× points on eligible contributions</div><div class="tierPerk">• Gold profile badge</div><div class="tierPerk">• Early access to selected activities</div></article><article class="tierCard"><div class="tierName">💠 Platinum</div><div class="tierMin">50–79 approved reviews</div><div class="tierPerk">• 1.25× points on eligible contributions</div><div class="tierPerk">• Platinum profile badge</div><div class="tierPerk">• Priority review queue</div></article><article class="tierCard"><div class="tierName">💎 Diamond</div><div class="tierMin">80+ approved reviews</div><div class="tierPerk">• 1.50× points on eligible contributions</div><div class="tierPerk">• Diamond profile badge</div><div class="tierPerk">• Priority support and exclusive activities</div></article></div><div class="tierInfo">Fair-play rule: only genuine, eligible contributions approved under the published rules count towards level progress. Levels do not guarantee cash, gift cards or payouts.</div></div></section><div id="memberPages" class="panel hidden" style="margin:20px 0">
<section id="profile" class="memberPage hidden"><h3>My Profile</h3><p class="muted">Your registered account information.</p><div class="status">Email: <b id="profileEmail">—</b><br>Account name: <b id="profileName">—</b><br>Account type: <b id="profileRole">Member</b></div></section>
<section id="invitation" class="memberPage hidden"><h3>Invitation Code</h3><p class="muted">Share your invitation link with someone you know. Referrals are reviewed by an administrator before approval.</p><label class="field">Your referral code<input id="myReferralCode" readonly></label><label class="field">Your invitation link<input id="referralLink" readonly></label><button class="btn dark" type="button" onclick="copyReferralLink()">Copy invitation link</button><p class="muted" id="referralStatus"></p></section>
<section id="record" class="memberPage hidden"><h3>My Review Record</h3><p class="muted">Your submitted reviews and their approval status.</p><div id="myReviewRecord">Loading review record…</div></section>
<section id="deposit" class="memberPage hidden"><h3>Deposit Support</h3><div class="status">For deposit questions or assistance, contact administrator support through the chatbot. Real-money deposits and payment collection are not currently available. Never share bank details, card numbers, passwords, or one-time verification codes in chat.</div><button class="btn dark" type="button" onclick="openFinanceHelp('deposit')">Open Deposit Support Chat</button></section>
<section id="withdrawal" class="memberPage hidden"><h3>Withdrawal Support</h3><div class="status">For withdrawal questions or assistance, contact administrator support through the chatbot. Cash payouts and withdrawals are not currently available. Never share bank details, card numbers, passwords, or one-time verification codes in chat.</div><button class="btn dark" type="button" onclick="openFinanceHelp('withdrawal')">Open Withdrawal Support Chat</button></section>
<section id="deposit-history" class="memberPage hidden"><h3>Deposit Support</h3><div class="status">For deposit history or deposit questions, contact support through the chatbot. Real-money deposits are not currently available.</div><button class="btn dark" type="button" onclick="openFinanceHelp('deposit')">Open Chatbot for Deposit Support</button></section>
<section id="withdrawal-history" class="memberPage hidden"><h3>Withdrawal Support</h3><div class="status">For withdrawal history or payout questions, contact support through the chatbot. Cash withdrawals are not currently available.</div><button class="btn dark" type="button" onclick="openFinanceHelp('withdrawal')">Open Chatbot for Withdrawal Support</button></section>
<section id="transaction-history" class="memberPage hidden"><h3>Transaction History</h3><p class="muted">View all points activity below.</p><div id="allTransactionHistory">Your points history appears in the dashboard.</div></section>
</div><div class="balance">YOUR POINTS<strong id="balance">0</strong><span class="muted" style="color:#c5d6cd">Points earned from approved activity</span></div><div class="panel" style="margin-top:18px"><div class="dashTop"><div><span class="muted">YOUR MEMBERSHIP LEVEL</span><h3 id="memberTier">🥈 Silver</h3></div><span class="pill" id="lifetimePoints">0 lifetime points</span></div><div class="progressTrack"><div class="progressFill" id="tierProgress"></div></div><p class="muted" id="tierNext">Earn points from eligible approved contributions to reach Gold.</p><p class="muted" id="tierBenefit">Silver: standard points and member badge.</p></div><h3>Points history</h3><div id="history" class="muted">Loading your transactions…</div><div id="adminArea" class="adminbox hidden"><h3>Administrator controls</h3><p class="muted">Manage member records and points. Every points change is recorded in the audit ledger.</p><div class="adminbox"><h3>Member accounts</h3><p class="muted">View every registered member, profile details, points history and submitted reviews.</p><div id="adminAccounts" class="muted">Loading member accounts…</div><div id="adminMemberDetails"></div></div><div class="adminbox" style="margin-top:18px"><h3>Chat Support Inbox</h3><p class="muted">Read member questions and reply directly. Members can see your replies in their chatbot.</p><div id="adminSupportStatus" class="status"></div><div id="adminSupportInbox" class="muted">Loading support messages…</div></div><form id="adminForm"><label class="field">Member account ID<select id="targetId" required><option value="">Select a member</option></select></label><label class="field">Points change (positive or negative)<input id="delta" type="number" required step="1" min="-100000" max="100000"></label><label class="field">Reason<input id="reason" required maxlength="240" placeholder="Reason for adjustment"></label><button class="btn dark" type="submit">Save points adjustment</button></form><div id="adminStatus" class="status"></div><div class="adminbox" style="margin-top:18px"><h3>Referral approvals</h3><p class="muted">Review each referral. Points are only awarded when you approve it and choose an amount.</p><div id="adminReferralList" class="muted">Loading referrals…</div><div class="adminbox"><h3>Place review moderation</h3><p class="muted">Approve genuine reviews and choose how many points to award. Approved reviews become visible to everyone.</p><div id="adminPlaceReviewList" class="muted">Loading place reviews…</div></div></div></div></div></div></div></section>
</main>
<footer class="footer"><div class="wrap"><b>TripAdvisor Rewards</b><p>Share genuine place reviews, earn programme points and progress through membership levels.</p><span>© 2026 TripAdvisor Rewards.</span></div></footer>

<button class="help-launch" id="helpLaunch" type="button" aria-label="Open help chatbot" aria-expanded="false"><span>✦</span> Help Chat</button>
<section class="help-panel hidden" id="helpPanel" aria-label="TripAdvisor Rewards help chatbot" aria-hidden="true"><div class="help-head"><div><b>TripRewards Help</b><small>Admin support · Messages are visible to our team</small></div><button class="help-close" id="helpClose" type="button" aria-label="Close chatbot">×</button></div><div class="help-messages" id="helpMessages" aria-live="polite"><div class="help-msg">Welcome! Ask your question here. Sign in to send messages to the support team and receive an admin reply. Never share your password or verification codes.</div></div><div class="help-quick"><button type="button" id="helpSignup" data-help-action="signup">Create account</button><button type="button" id="helpLogin" data-help-action="login">Login</button><button type="button" data-help="What are the membership levels?" id="helpLevels" class="hidden">Levels</button><button type="button" data-help="How do I submit a review?">Reviews</button><button type="button" data-help="How do I earn points?">Points</button><button type="button" data-help="I need admin support about a deposit. Please explain the current deposit status.">Deposit help</button><button type="button" data-help="I need admin support about a withdrawal. Please explain the current withdrawal status.">Withdrawal help</button></div><form class="help-form" id="helpForm"><input id="helpInput" maxlength="300" autocomplete="off" placeholder="Type your question…" aria-label="Type your question"><button type="submit">Send</button></form></section>
<script type="module">
import './supabase-config.js';
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
const config = window.TRIP_REWARDS_SUPABASE || {};
const configured = config.url && config.anonKey &&
  !config.url.includes('YOUR-PROJECT-REF') && !config.anonKey.includes('YOUR_SUPABASE');
const supabase = configured ? createClient(config.url, config.anonKey) : null;
let mode='login', currentUser=null;
window.goHome=()=>{document.getElementById('account')?.classList.add('hidden');document.getElementById('write-reviews')?.classList.add('hidden');document.getElementById('memberPages')?.classList.add('hidden');document.querySelectorAll('.memberPage').forEach(x=>x.classList.add('hidden'));window.scrollTo({top:0,behavior:'smooth'});};
window.openMemberArea=async(target)=>{
 const area=document.getElementById('account'),reviewSection=document.getElementById('write-reviews'),memberPages=document.getElementById('memberPages');
 if(!area)return;
 area.classList.remove('hidden');
 if(!currentUser&&(target==='write-reviews'||target==='membership')){
  reviewSection?.classList.add('hidden');
  memberPages?.classList.add('hidden');
  message('authStatus','Please sign in first. Then you can open '+(target==='write-reviews'?'Start Optimization':'Membership')+'.');
  requestAnimationFrame(()=>area.scrollIntoView({behavior:'smooth',block:'start'}));
  return;
 }
 reviewSection?.classList.toggle('hidden',target!=='write-reviews');
 if(target==='write-reviews'){
  memberPages?.classList.add('hidden');
  if(currentUser)await loadReviewQueue();
 }else if(target==='membership'||!target||target==='account'){
  memberPages?.classList.add('hidden');
 }else{
  memberPages?.classList.remove('hidden');
  document.querySelectorAll('.memberPage').forEach(x=>x.classList.add('hidden'));
  document.getElementById(target)?.classList.remove('hidden');
  if(target==='profile'&&currentUser){
   document.getElementById('profileEmail').textContent=currentUser.email||'—';
   const {data:p,error}=await supabase.from('profiles').select('full_name,role').eq('id',currentUser.id).single();
   document.getElementById('profileName').textContent=error?'Could not load':p?.full_name||'—';
   document.getElementById('profileRole').textContent=p?.role||'Member';
  }
  if(target==='invitation'&&currentUser){
   const {data:p,error}=await supabase.from('profiles').select('referral_code').eq('id',currentUser.id).single();
   const code=!error&&p?.referral_code?p.referral_code:'Not assigned';
   document.getElementById('myReferralCode').value=code;
   document.getElementById('referralLink').value=code==='Not assigned'?'':location.origin+location.pathname+'?ref='+encodeURIComponent(code);
  }
  if(target==='record'&&currentUser){
   const host=document.getElementById('myReviewRecord');
   host.textContent='Loading review record…';
   const {data,error}=await supabase.from('place_reviews').select('place_name,rating,title,review,status,created_at').eq('user_id',currentUser.id).order('created_at',{ascending:false}).limit(300);
   host.innerHTML=error?'<p class="status error">Could not load record: '+escapeHtml(error.message)+'</p>':data?.length?data.map(x=>'<article class="reviewItem"><b>'+escapeHtml(x.place_name)+' · '+Number(x.rating)+'/5</b><p><b>'+escapeHtml(x.title)+'</b></p><p>'+escapeHtml(x.review)+'</p><small class="muted">'+escapeHtml(x.status)+' · '+new Date(x.created_at).toLocaleString()+'</small></article>').join(''):'You have not submitted any reviews yet.';
  }
  if(target==='transaction-history')document.getElementById('allTransactionHistory').innerHTML=document.getElementById('history')?.innerHTML||'No points activity yet.';
 }
 requestAnimationFrame(()=>{const node=target==='write-reviews'?reviewSection:target?document.getElementById(target):area;node?.scrollIntoView({behavior:'smooth',block:'start'});});
};
window.toggleMenu=(force)=>{const menu=document.getElementById('sideMenu'),shade=document.getElementById('menuShade'),btn=document.getElementById('menuToggle');const open=typeof force==='boolean'?force:!menu.classList.contains('open');menu.classList.toggle('open',open);shade.classList.toggle('open',open);menu.setAttribute('aria-hidden',String(!open));btn.setAttribute('aria-expanded',String(open));};
window.copyReferralLink=async()=>{const el=$('referralLink');try{await navigator.clipboard.writeText(el.value);$('referralStatus').textContent='Referral link copied. Share it with someone you know.';}catch(e){el.select();document.execCommand('copy');$('referralStatus').textContent='Referral link copied.';}};
const $=id=>document.getElementById(id);

let places=[];
async function loadPlaces(){
 if(!supabase){const host=$('reviewQueue');if(host)host.innerHTML='<div class="status">Places database is not connected yet.</div>';return;}
 const {data,error}=await supabase.from('places').select('id,name,country,category,description,maps_url').order('name');
 if(error){const host=$('reviewQueue');if(host)host.innerHTML='<div class="status error">Places could not be loaded: '+escapeHtml(error.message)+'</div>';return;}
 places=data||[];
 if(currentUser)await loadReviewQueue();
}
async function loadReviewQueue(){
 const host=$('reviewQueue');if(!host)return;
 if(!currentUser){host.innerHTML='<div class="status">Please sign in to use Write Reviews.</div>';return;}
 if(!places.length){host.innerHTML='<div class="status">Loading places…</div>';return;}
 host.innerHTML='<div class="status">Checking your next review location…</div>';
 const {data,error}=await supabase.from('place_reviews').select('place_id,status').eq('user_id',currentUser.id);
 if(error){host.innerHTML='<div class="status error">Could not load the review queue: '+escapeHtml(error.message)+'</div>';return;}
 const done=new Set((data||[]).map(x=>x.place_id));
 const next=places.find(p=>!done.has(p.id));
 if(!next){host.innerHTML='<div class="status ok">Great work! You have submitted reviews for all available places.</div>';return;}
 host.innerHTML='<div class="dashTop"><span class="pill">Next review</span><span class="muted">'+(done.size+1)+' / '+places.length+'</span></div><article class="placeCard" style="margin-top:16px"><div class="placeMeta">'+escapeHtml(next.category)+' · '+escapeHtml(next.country)+'</div><h3>'+escapeHtml(next.name)+'</h3><p class="muted">'+escapeHtml(next.description)+'</p><p><a class="btn line" href="'+next.maps_url+'" target="_blank" rel="noopener noreferrer">Open place map ↗</a></p><form id="nextReviewForm" onsubmit="submitNextReview(event,\''+next.id+'\')"><label class="field">Your rating<select id="nextReviewStars" required><option value="">Choose stars</option><option value="5">★★★★★ — Excellent</option><option value="4">★★★★ — Very good</option><option value="3">★★★ — Good</option><option value="2">★★ — Could be better</option><option value="1">★ — Poor</option></select></label><label class="field">Review title<input id="nextReviewTitle" maxlength="100" minlength="3" required placeholder="Summarize your visit"></label><label class="field">Your review<textarea id="nextReviewText" minlength="20" maxlength="1200" required placeholder="Describe only your genuine visit experience (20–1200 characters)"></textarea></label><button class="btn dark" type="submit">Submit & show next place</button><p class="muted" id="nextReviewStatus">After submission, this review will be sent for administrator approval.</p></form></article>';
}
window.submitNextReview=async(event,id)=>{
 event.preventDefault();const status=$('nextReviewStatus');try{
 const {data:{user},error:userError}=await supabase.auth.getUser();if(userError)throw userError;if(!user)throw new Error('Please sign in first.');
 const p=places.find(x=>x.id===id);if(!p)throw new Error('Place not found.');
 const rating=Number($('nextReviewStars').value),title=$('nextReviewTitle').value.trim(),review=$('nextReviewText').value.trim();
 const {error}=await supabase.from('place_reviews').insert({place_id:id,place_name:p.name,user_id:user.id,rating,title,review,status:'pending'});
 if(error){if(error.code==='23505')throw new Error('You have already submitted a review for this place.');throw error;}
 await loadReviewQueue();
 }catch(e){if(status)status.textContent=e.message||'Review submit nahi ho saka.';}
};

window.openPlaceReview=async id=>{
 if(!supabase){document.querySelector('#account').scrollIntoView({behavior:'smooth'});return;}
 const {data:{user}}=await supabase.auth.getUser();
 if(!user){document.querySelector('#account').scrollIntoView({behavior:'smooth'});message('authStatus','Please sign in before submitting a place review.',true);return;}
 $('place-form-'+id)?.classList.toggle('hidden');
};
window.submitPlaceReview=async(event,id)=>{
 event.preventDefault();try{
 const {data:{user},error:userError}=await supabase.auth.getUser();if(userError)throw userError;if(!user)throw new Error('Please sign in first.');
 const p=places.find(x=>x.id===id),rating=Number($('place-stars-'+id).value),title=$('place-title-'+id).value.trim(),review=$('place-text-'+id).value.trim();
 if(!p)throw new Error('Place not found.');
 const {error}=await supabase.from('place_reviews').insert({place_id:id,place_name:p.name,user_id:user.id,rating,title,review,status:'pending'});
 if(error){if(error.code==='23505')throw new Error('You have already submitted a review for this place.');throw error;}
 $('place-status-'+id).textContent='Review submit ho gaya. Admin approval ke baad public ho jayega.';
 event.target.reset();$('place-form-'+id).classList.add('hidden');
 }catch(e){$('place-status-'+id).textContent=e.message||'Review submit nahi ho saka.';}
};
async function loadPlaceReviews(){
 if(!supabase)return;
 const {data,error}=await supabase.from('place_reviews').select('id,place_id,user_id,rating,title,review,status,created_at').order('created_at',{ascending:false}).limit(500);
 if(error)return;
 const rows=data||[];
 for(const p of places){
 const all=rows.filter(x=>x.place_id===p.id),approved=all.filter(x=>x.status==='approved'),avg=approved.length?approved.reduce((s,x)=>s+Number(x.rating),0)/approved.length:0;
 const ratingEl=$('place-rating-'+p.id),listEl=$('place-reviews-'+p.id);if(!ratingEl||!listEl)continue;
 ratingEl.textContent=approved.length?avg.toFixed(1)+' / 5 · '+approved.length+' approved review'+(approved.length===1?'':'s'):'No approved reviews yet';
 const mine=all.find(x=>currentUser&&x.user_id===currentUser.id&&x.status==='pending');
 listEl.innerHTML=(mine?'<div class="muted">Your review is awaiting admin approval.</div>':'')+(approved.length?approved.slice(0,3).map(x=>'<div class="reviewItem"><div class="reviewStars">'+('★'.repeat(Number(x.rating)))+('☆'.repeat(5-Number(x.rating)))+'</div><b>'+escapeHtml(x.title)+'</b><p class="muted">'+escapeHtml(x.review)+'</p><span class="muted">'+new Date(x.created_at).toLocaleDateString()+'</span></div>').join(''):'<span class="muted">Be the first to share an approved review.</span>');
 }
}
async function loadSupportConversation(){
 if(!currentUser||!supabase)return;
 const {data,error}=await supabase.from('support_messages').select('id,sender_role,message,created_at').eq('user_id',currentUser.id).order('created_at',{ascending:true}).limit(300);
 if(error){helpMessages.innerHTML='';helpSay('Support chat could not be loaded. Please try again later.');return;}
 helpMessages.innerHTML='';
 if(!data||!data.length){helpSay('Welcome! Ask your question here. Your messages are visible to our support team. Never share your password or verification codes.');return;}
 data.forEach(x=>helpSay(x.message,x.sender_role==='user'?'user':x.sender_role==='admin'?'admin':'bot'));
}
async function submitSupportQuestion(q){
 if(!currentUser){helpSay(helpAnswer(q));return;}
 const {error}=await supabase.from('support_messages').insert({user_id:currentUser.id,sender_id:currentUser.id,sender_role:'user',message:q});
 if(error){helpSay('Your message could not be sent. Please try again.');return;}
 helpSay(q,'user');
 const answer=helpAnswer(q);
 const saved=await supabase.from('support_messages').insert({user_id:currentUser.id,sender_id:currentUser.id,sender_role:'assistant',message:answer});
 if(saved.error)helpSay(answer);
 else helpSay(answer);
}
async function loadAdminSupport(){
 const host=$('adminSupportInbox');if(!host||!supabase||!currentUser)return;
 host.textContent='Loading support conversations…';
 const [mr,pr]=await Promise.all([
  supabase.from('support_messages').select('id,user_id,sender_role,message,created_at').order('created_at',{ascending:false}).limit(1500),
  supabase.from('profiles').select('id,email,full_name').limit(1500)
 ]);
 if(mr.error||pr.error){host.textContent='Could not load support inbox: '+(mr.error||pr.error).message;return;}
 const profiles=new Map((pr.data||[]).map(p=>[p.id,p]));
 const grouped=new Map();
 (mr.data||[]).forEach(m=>{if(!grouped.has(m.user_id))grouped.set(m.user_id,[]);grouped.get(m.user_id).push(m);});
 if(!grouped.size){host.textContent='No member support messages yet.';return;}
 host.innerHTML=[...grouped.entries()].map(([uid,msgs])=>{
  const p=profiles.get(uid)||{},sorted=[...msgs].reverse();
  const transcript=sorted.map(m=>'<div class="help-msg '+(m.sender_role==='user'?'user':m.sender_role==='admin'?'admin':'')+'" style="max-width:100%;margin:7px 0"><b>'+escapeHtml(m.sender_role==='user'?'Member':m.sender_role==='admin'?'Admin':'Automated help')+'</b><div>'+escapeHtml(m.message)+'</div><small class="muted">'+new Date(m.created_at).toLocaleString()+'</small></div>').join('');
  return '<article class="adminbox" style="margin:12px 0"><h4>'+escapeHtml(p.full_name||'Member')+' · '+escapeHtml(p.email||uid)+'</h4><div>'+transcript+'</div><form class="support-reply-form" data-support-user="'+escapeHtml(uid)+'"><label class="field">Reply to member<input name="reply" maxlength="3000" required placeholder="Write a helpful reply…"></label><button class="btn dark" type="submit">Send reply</button></form></article>';
 }).join('');
 host.querySelectorAll('.support-reply-form').forEach(form=>form.addEventListener('submit',async e=>{
  e.preventDefault();const uid=form.dataset.supportUser,input=form.elements.reply,reply=input.value.trim();if(!reply)return;
  const button=form.querySelector('button');button.disabled=true;
  const result=await supabase.from('support_messages').insert({user_id:uid,sender_id:currentUser.id,sender_role:'admin',message:reply});
  if(result.error){$('adminSupportStatus').textContent='Reply failed: '+result.error.message;button.disabled=false;return;}
  $('adminSupportStatus').textContent='Reply sent.';
  await loadAdminSupport();
 }));
}
async function loadAdminAccounts(){
 const host=$('adminAccounts');if(!host||!supabase)return;
 host.textContent='Loading member accounts…';
 const results=await Promise.all([
  supabase.from('profiles').select('id,email,full_name,role,referral_code,referred_by,created_at').order('created_at',{ascending:false}).limit(1000),
  supabase.from('points_ledger').select('user_id,delta,reason,created_at').order('created_at',{ascending:false}).limit(5000)
 ]);
 const members=results[0].data,ledger=results[1].data;
 if(results[0].error||results[1].error){host.textContent='Could not load member accounts: '+(results[0].error||results[1].error).message;return;}
 const rows=members||[],entries=ledger||[];
 host.innerHTML=rows.length?'<div style="overflow-x:auto"><table><thead><tr><th>Member</th><th>Email</th><th>Role</th><th>Points</th><th>Joined</th><th>Details</th></tr></thead><tbody>'+rows.map(m=>{
  const pts=entries.filter(x=>x.user_id===m.id).reduce((n,x)=>n+Number(x.delta),0);
  return '<tr><td>'+escapeHtml(m.full_name||'—')+'</td><td>'+escapeHtml(m.email)+'</td><td>'+escapeHtml(m.role)+'</td><td>'+Math.max(0,pts).toLocaleString()+'</td><td>'+new Date(m.created_at).toLocaleDateString()+'</td><td><button class="btn line admin-view-member" type="button" data-member-id="'+escapeHtml(m.id)+'" style="padding:7px 10px">View account</button></td></tr>';
 }).join('')+'</tbody></table></div>':'No member accounts found.';
 window.adminMemberCache={members:rows,ledger:entries};
 host.querySelectorAll('.admin-view-member').forEach(b=>b.addEventListener('click',()=>window.viewAdminMember(b.dataset.memberId)));
}
window.viewAdminMember=async id=>{
 const host=$('adminMemberDetails'),cache=window.adminMemberCache;if(!host||!cache)return;
 const m=cache.members.find(x=>x.id===id);if(!m)return;
 const entries=cache.ledger.filter(x=>x.user_id===id);
 const result=await supabase.from('place_reviews').select('place_name,rating,title,review,status,created_at').eq('user_id',id).order('created_at',{ascending:false}).limit(200);
 const reviews=result.data,balance=entries.reduce((n,x)=>n+Number(x.delta),0),lifetime=entries.reduce((n,x)=>n+Math.max(0,Number(x.delta)),0);
 host.innerHTML='<div class="adminbox"><h3>Member account details</h3><button type="button" class="btn line" id="closeAdminMember">Close</button><p><b>Name:</b> '+escapeHtml(m.full_name||'—')+'</p><p><b>Email:</b> '+escapeHtml(m.email)+'</p><p><b>Account ID:</b> '+escapeHtml(m.id)+'</p><p><b>Role:</b> '+escapeHtml(m.role)+'</p><p><b>Joined:</b> '+new Date(m.created_at).toLocaleString()+'</p><p><b>Referral code:</b> '+escapeHtml(m.referral_code||'None')+'</p><p><b>Referred by:</b> '+escapeHtml(m.referred_by||'None')+'</p><p><b>Current points:</b> '+Math.max(0,balance).toLocaleString()+'</p><p><b>Positive points earned:</b> '+lifetime.toLocaleString()+'</p><h4>Points history</h4>'+(entries.length?'<table><thead><tr><th>Date</th><th>Change</th><th>Reason</th></tr></thead><tbody>'+entries.map(x=>'<tr><td>'+new Date(x.created_at).toLocaleString()+'</td><td>'+(x.delta>0?'+':'')+Number(x.delta).toLocaleString()+'</td><td>'+escapeHtml(x.reason)+'</td></tr>').join('')+'</tbody></table>':'<p class="muted">No points activity.</p>')+'<h4>Submitted reviews</h4>'+(result.error?'<p class="muted">Could not load reviews: '+escapeHtml(result.error.message)+'</p>':reviews&&reviews.length?reviews.map(x=>'<div class="reviewItem"><b>'+escapeHtml(x.place_name)+' · '+Number(x.rating)+'/5</b><p><b>'+escapeHtml(x.title)+'</b></p><p>'+escapeHtml(x.review)+'</p><small class="muted">'+escapeHtml(x.status)+' · '+new Date(x.created_at).toLocaleString()+'</small></div>').join(''):'<p class="muted">No submitted reviews.</p>')+'</div>';
 $('closeAdminMember').addEventListener('click',()=>{host.innerHTML='';});
};
async function loadAdminPlaceReviews(){
 const host=$('adminPlaceReviewList');if(!host||!supabase)return;
 const {data,error}=await supabase.from('place_reviews').select('id,place_id,place_name,user_id,rating,title,review,created_at').eq('status','pending').order('created_at',{ascending:true}).limit(100);
 if(error){host.textContent='Could not load reviews: '+error.message;return;}
 host.innerHTML=data?.length?data.map(x=>'<div class="placeAdminReview"><b>'+escapeHtml(x.place_name)+' · '+('★'.repeat(Number(x.rating)))+'</b><p><strong>'+escapeHtml(x.title)+'</strong></p><p>'+escapeHtml(x.review)+'</p><small class="muted">Member: '+escapeHtml(x.user_id.slice(0,8))+' · '+new Date(x.created_at).toLocaleString()+'</small><div style="display:flex;gap:8px;flex-wrap:wrap;margin-top:10px"><input type="number" id="place-points-'+x.id+'" min="1" max="100000" step="1" value="10" style="width:100px;padding:9px;border:1px solid #dce5dc;border-radius:8px" aria-label="Points to award"><button class="btn dark" type="button" onclick="moderatePlaceReview(\''+x.id+'\',\'approved\')">Approve & award points</button><button class="btn line" type="button" onclick="moderatePlaceReview(\''+x.id+'\',\'rejected\')">Reject</button></div></div>').join(''):'No pending place reviews.';
}
window.moderatePlaceReview=async(id,decision)=>{
 try{const points=decision==='approved'?Number($('place-points-'+id)?.value):0;
 if(decision==='approved'&&(!Number.isInteger(points)||points<1||points>100000))throw new Error('Enter a points value between 1 and 100,000.');
 const {error}=await supabase.rpc('admin_review_place_review',{p_review_id:id,p_decision:decision,p_points:points});if(error)throw error;
 message('adminStatus',decision==='approved'?'Review approved; points have been added to the member ledger.':'Review rejected.');await refresh();
 }catch(e){message('adminStatus',e.message||'Review moderation failed.',true);}
};

window.toggleMenu=(force)=>{const menu=$('sideMenu'),shade=$('menuShade'),toggle=$('menuToggle');if(!menu||!shade||!toggle)return;const open=typeof force==='boolean'?force:!menu.classList.contains('open');menu.classList.toggle('open',open);shade.classList.toggle('open',open);toggle.setAttribute('aria-expanded',String(open));menu.setAttribute('aria-hidden',String(!open));};
function applyAuthChrome(user){const loggedIn=!!user;updateHelpMode(user);$('menuToggle')?.classList.toggle('hidden',!loggedIn);$('menuShade')?.classList.toggle('hidden',!loggedIn);$('sideMenu')?.classList.toggle('hidden',!loggedIn);$('authCta')?.classList.toggle('hidden',loggedIn);$('heroAuthCta')?.classList.toggle('hidden',loggedIn);if(!loggedIn)toggleMenu(false);}
function message(id,text,error=false){$(id).textContent=text;$(id).className='status'+(error?' error':' ok')}
function setupNotice(){
 if(!configured){message('authStatus','Backend setup pending: connect Supabase, run supabase/schema.sql, then add your Supabase Project URL and anon key in supabase-config.js.',true);$('authSubmit').disabled=true;}
}
window.switchMode=m=>{mode=m;$('loginTab').classList.toggle('active',m==='login');$('signupTab').classList.toggle('active',m==='signup');$('formTitle').textContent=m==='login'?'Welcome back':'Join the community';$('authSubmit').textContent=m==='login'?'Sign in securely':'Create account';$('password').autocomplete=m==='login'?'current-password':'new-password';$('referralField').classList.toggle('hidden',m!=='signup');if(m==='signup'&&!$('referralCode').value){$('referralCode').value=new URLSearchParams(location.search).get('ref')||'';}};

window.reviewReferral=async(id,decision)=>{
 try{
  let points=0;
  if(decision==='approve'){points=Number(document.getElementById('rp_'+id)?.value);if(!Number.isInteger(points)||points<1||points>100000)throw new Error('Enter between 1 and 100,000 points to approve.');}
  const {error}=await supabase.rpc('admin_review_referral',{p_referral_id:id,p_decision:decision,p_points:points,p_reason:decision==='approve'?'Approved referral reward':'Referral rejected'});
  if(error)throw error;
  message('adminStatus',decision==='approve'?'Referral approved and points have been added.':'Referral rejected.');
  await refresh();
 }catch(e){message('adminStatus',e.message||'Could not update the referral.',true);}
};
window.signOut=async()=>{if(!supabase)return;const {error}=await supabase.auth.signOut();if(error){message('authStatus',error.message,true);return;}location.reload();};
function renderTier(reviewCount){
 const tiers=[{name:'Silver',icon:'🥈',min:0,next:31,perk:'Standard points on approved contributions and a Silver badge.'},{name:'Gold',icon:'🥇',min:31,next:50,perk:'1.10× eligible contribution points, Gold badge and early activity access.'},{name:'Platinum',icon:'💠',min:50,next:80,perk:'1.25× eligible contribution points, Platinum badge and priority review.'},{name:'Diamond',icon:'💎',min:80,next:null,perk:'1.50× eligible contribution points, Diamond badge, priority support and exclusive activities.'}];
 const t=[...tiers].reverse().find(x=>reviewCount>=x.min)||tiers[0], n=tiers[tiers.indexOf(t)+1];
 $('memberTier').textContent=t.icon+' '+t.name;$('lifetimePoints').textContent=reviewCount.toLocaleString()+' approved reviews';$('tierBenefit').textContent=t.perk;
 $('tierProgress').style.width=(n?Math.max(0,Math.min(100,(reviewCount-t.min)/(n.min-t.min)*100)):100)+'%';
 $('tierNext').textContent=n?(n.min-reviewCount).toLocaleString()+' more approved reviews to reach '+n.name+'.':'Top level unlocked — Diamond status achieved!';
}
function escapeHtml(s){return String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
async function refresh(){
 if(!supabase){setupNotice();return;}
 try{
  const {data:{user},error:authError}=await supabase.auth.getUser();
  if(authError)throw authError;
  currentUser=user;applyAuthChrome(user);if(user)await loadReviewQueue();else if($('reviewQueue'))$('reviewQueue').innerHTML='<div class="status">Please sign in to use Write Reviews.</div>';
  if(!user){$('signedOut').classList.remove('hidden');$('signedIn').classList.add('hidden');return;}
  $('signedOut').classList.add('hidden');$('signedIn').classList.remove('hidden');
  $('userEmail').textContent=user.email||'';$('welcome').textContent='Welcome to your dashboard';
  const {data:profile,error:profileError}=await supabase.from('profiles').select('id,email,full_name,role,referral_code').eq('id',user.id).single();
  if(profileError)throw new Error('Account profile is not ready. Confirm your email and try signing in again.');
  const {data:rows,error:ledgerError}=await supabase.from('points_ledger').select('id,delta,reason,created_at').eq('user_id',user.id).order('created_at',{ascending:false}).limit(250);
  if(ledgerError)throw ledgerError;
  const entries=rows||[], balance=entries.reduce((n,x)=>n+Number(x.delta),0), lifetime=entries.reduce((n,x)=>n+Math.max(0,Number(x.delta)),0);
  const pointTotal=Math.max(0,Math.floor(balance)).toLocaleString();$('balance').textContent=pointTotal;$('heroPoints').textContent=pointTotal;
  const {count:approvedReviewCount,error:approvedReviewError}=await supabase.from('place_reviews').select('id',{count:'exact',head:true}).eq('user_id',user.id).eq('status','approved');
  if(approvedReviewError)throw approvedReviewError;
  renderTier(approvedReviewCount||0);
  if(profile.role==='admin'){
    $('rolePill').textContent='ADMIN';$('adminArea').classList.remove('hidden');
    const {data:members,error:membersError}=await supabase.from('profiles').select('id,email,full_name').order('created_at',{ascending:false}).limit(500);
    if(!membersError){$('targetId').innerHTML='<option value="">Select a member</option>'+(members||[]).map(m=>'<option value="'+escapeHtml(m.id)+'">'+escapeHtml(m.full_name||m.email)+' — '+escapeHtml(m.email)+'</option>').join('');}
    await loadAdminAccounts();
    const {data:reviewRows,error:reviewError}=await supabase.from('referral_reviews').select('id,status,created_at,referrer:profiles!referral_reviews_referrer_id_fkey(email),referred:profiles!referral_reviews_referred_user_id_fkey(email)').order('created_at',{ascending:false}).limit(200);
    if(reviewError){$('adminReferralList').textContent='Could not load referrals: '+reviewError.message;}
    else {$('adminReferralList').innerHTML=reviewRows.length?'<table><thead><tr><th>Referrer</th><th>New member</th><th>Status</th><th>Action</th></tr></thead><tbody>'+reviewRows.map(x=>'<tr><td>'+escapeHtml(x.referrer?.email||'Member')+'</td><td>'+escapeHtml(x.referred?.email||'Member')+'</td><td>'+escapeHtml(x.status)+'</td><td>'+(x.status==='pending'?'<input type="number" min="1" max="100000" step="1" placeholder="Points" id="rp_'+x.id+'" style="width:85px;padding:7px;border:1px solid #dce5dc;border-radius:8px"><button class="btn dark" type="button" style="padding:8px 12px;margin:3px" onclick="reviewReferral(\''+x.id+'\',\'approve\')">Approve</button><button class="btn line" type="button" style="padding:8px 12px;margin:3px" onclick="reviewReferral(\''+x.id+'\',\'reject\')">Reject</button>':'—')+'</td></tr>').join('')+'</tbody></table>':'No referrals submitted yet.';}

  } else {$('rolePill').textContent='MEMBER';$('adminArea').classList.add('hidden');}
  if(profile.role==='admin'){await loadAdminPlaceReviews();await loadAdminSupport();}else{await loadSupportConversation();}
  $('history').innerHTML=entries.length?'<table><thead><tr><th>Date</th><th>Activity</th><th>Points</th></tr></thead><tbody>'+entries.map(x=>'<tr><td>'+new Date(x.created_at).toLocaleDateString()+'</td><td>'+escapeHtml(x.reason)+'</td><td>'+(x.delta>0?'+':'')+Math.abs(Number(x.delta)).toLocaleString()+' points'+(Number(x.delta)<0?' (deducted)':'')+'</td></tr>').join('')+'</tbody></table>':'No points activity yet.';
 }catch(e){message('authStatus',e.message||'Could not load your account.',true);}
}
$('authForm').addEventListener('submit',async e=>{
 e.preventDefault();if(!supabase){setupNotice();return;}
 const email=$('email').value.trim(),password=$('password').value;
 try{
  $('authSubmit').disabled=true;
  if(mode==='signup'){
   const referralCode=$('referralCode').value.trim().toUpperCase()||new URLSearchParams(location.search).get('ref')||null;const {data,error}=await supabase.auth.signUp({email,password,options:{data:{full_name:email.split('@')[0],referral_code:referralCode},emailRedirectTo:location.origin+location.pathname}});
   if(error)throw error;
   if(data.session)await refresh();else message('authStatus','Account created. Check your email to confirm your address, then sign in.');
  }else{
   const {error}=await supabase.auth.signInWithPassword({email,password});if(error)throw error;await refresh();
  }
 }catch(e){message('authStatus',e.message||'Authentication failed.',true);}
 finally{$('authSubmit').disabled=false;}
});
$('adminForm').addEventListener('submit',async e=>{
 e.preventDefault();if(!supabase)return;
 try{
  const userId=$('targetId').value,delta=Number($('delta').value),reason=$('reason').value.trim();
  if(!userId)throw new Error('Please select a member account.');
  const {error}=await supabase.rpc('admin_adjust_points',{p_user_id:userId,p_delta:delta,p_reason:reason});
  if(error)throw error;
  message('adminStatus','Points updated and recorded in the audit ledger.');$('adminForm').reset();await refresh();
 }catch(e){message('adminStatus',e.message||'Could not update points.',true);}
});
if(supabase){supabase.auth.onAuthStateChange(()=>{refresh();});loadPlaces();refresh();}else{setupNotice();$('placeGrid').innerHTML='<div class="status">Places database is not connected yet.</div>';}

// Simple built-in FAQ chatbot. It does not access private account data.

function updateHelpMode(user){
 const loggedIn=!!user;
 ['helpSignup','helpLogin'].forEach(id=>document.getElementById(id)?.classList.toggle('hidden',loggedIn));
 ['helpLevels'].forEach(id=>document.getElementById(id)?.classList.toggle('hidden',!loggedIn));
 document.querySelectorAll('[data-help]:not(#helpLevels)').forEach(b=>b.classList.toggle('hidden',!loggedIn));
 const sub=document.querySelector('.help-head small');
 if(sub)sub.textContent=loggedIn?'Member help · Reviews, points & levels':'Guest help · Login or create an account first';
}
document.querySelectorAll('[data-help-action]').forEach(b=>b.addEventListener('click',()=>{
 const action=b.getAttribute('data-help-action');helpOpen(false);
 document.getElementById('account').scrollIntoView({behavior:'smooth'});
 if(action==='signup')switchMode('signup');else switchMode('login');
}));

const helpPanel=document.getElementById('helpPanel'),helpLaunch=document.getElementById('helpLaunch'),helpMessages=document.getElementById('helpMessages');
function helpSay(text,who='bot'){const el=document.createElement('div');el.className='help-msg'+(who==='user'?' user':who==='admin'?' admin':'');el.textContent=text;helpMessages.appendChild(el);helpMessages.scrollTop=helpMessages.scrollHeight;}
function helpAnswer(raw){const q=raw.toLowerCase();
 if(!currentUser)return 'You are currently browsing as a guest. Select “Create account” to register with your email and password, then confirm your email address. If you already have an account, select “Login”. After signing in, I can explain reviews, points, membership levels, referrals, and your dashboard. Never enter your password in the chat.';
 if(/hello|hi|salam|assalam|hey/.test(q))return 'Hello! How can I help? You can ask about points, membership levels, reviews, or referrals.';
 if(/level|silver|gold|platinum|diamond|tier/.test(q))return 'Membership levels are based on approved reviews: Silver 0–30, Gold 31–49, Platinum 50–79, and Diamond 80+. Pending reviews do not count. Benefits are listed in the Membership Levels section.';
 if(/review|reviews|rating|feedback|write/.test(q))return 'To submit a review, sign in, open the menu, and select “Write Reviews”. You can review one place at a time. The next place appears after submission. Reviews become public after administrator approval.';
 if(/deposit|top.?up|add funds|payment|withdraw|payout|cash.?out/.test(q))return 'Your question about deposits or withdrawals can be sent to the administrator support inbox. Real-money deposits and cash withdrawals are not active; programme points are not cash. Never share bank or card details, passwords, or one-time codes in chat. Admin aapko platform ki current policy samjha sakta hai.';
 if(/point|balance|reward|euro/.test(q))return 'Points may be awarded when eligible, genuine contributions are approved. You can view your balance and history in your dashboard. Programme points are not currently cash or withdrawable funds.';
 if(/refer|referral|invite|code/.test(q))return 'A referral code can optionally be entered when creating an account, alongside your email and password. A referral code is not required when logging in.';
 if(/sign.?up|register|account|login|sign.?in|password/.test(q))return 'To create an account, select “Create account” in the My Account section, enter your email and password, and complete email confirmation. Never share your password or verification link.';
 if(/admin|administrator|support|contact|help/.test(q))return 'Your message is saved in the support inbox. The admin team can review your issue and reply to you in this chat. Account changes and points adjustments still require an administrator.';
 if(/google|maps|place|location/.test(q))return 'Places are available as one review task at a time in Write Reviews after you sign in. This website does not copy Google Maps reviews.';
 return 'I do not have an answer for that question yet. Try asking about “points”, “membership levels”, “reviews”, “referrals”, or “accounts”. You can also describe your issue here so the admin team can review it and reply in this chat.';
}
function helpOpen(open){helpPanel.classList.toggle('hidden',!open);helpPanel.setAttribute('aria-hidden',String(!open));helpLaunch.setAttribute('aria-expanded',String(open));if(open)document.getElementById('helpInput').focus();}
window.openFinanceHelp=async(kind)=>{
 const isDeposit=kind==='deposit';
 await window.openMemberArea(isDeposit?'deposit':'withdrawal');
 const input=document.getElementById('helpInput');
 input.value=isDeposit?'I need help with the deposit policy and current status.':'I need help with the withdrawal policy and current status.';
 helpOpen(true);
 input.focus();
};
helpLaunch.addEventListener('click',()=>helpOpen(helpPanel.classList.contains('hidden')));document.getElementById('helpClose').addEventListener('click',()=>helpOpen(false));
document.getElementById('helpForm').addEventListener('submit',async e=>{e.preventDefault();const input=document.getElementById('helpInput'),q=input.value.trim();if(!q)return;input.value='';await submitSupportQuestion(q);});
document.querySelectorAll('[data-help]').forEach(b=>b.addEventListener('click',async()=>{const q=b.getAttribute('data-help');await submitSupportQuestion(q);}));
setInterval(()=>{if(currentUser&&!helpPanel.classList.contains('hidden'))loadSupportConversation();if(currentUser&&!$('adminArea').classList.contains('hidden'))loadAdminSupport();},15000);
</script><script>
document.body.dataset.page="profile";
(function(){
 const run=async()=>{ 
  if("profile"==="customer-service"){if(window.helpOpen)window.helpOpen(true);return;}
  if("profile"==="start-optimization"){if(window.openMemberArea)await window.openMemberArea("write-reviews");return;}
  if(window.openMemberArea)await window.openMemberArea("profile");
 };
 const original=window.refresh;
 if(typeof original==="function"){window.refresh=async function(){await original();await run();};}
 setTimeout(run,700);
})();
</script></body></html>