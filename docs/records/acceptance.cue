package gmdefinitions

import "list"

// GRN VERIFICATION and VALIDATION CRITERIA (gm #CRITERION), their SCOPE and the CAPABILITY ACCEPTANCE INDEX (gm #ACCEPTANCE_INDEX),
// bound by product-acceptance.txt. Each TEST criterion is a FIXTURE INSTRUCTION: inputs are the FIXTURE, action the steps,
// expected-result the pass predicate. A DEV-LEAD THREAD executes them in a browser and records one #CHECK_RESULT each in checks.cue.
// The REPOSITORY holds no automated TEST suite (@gm/references/invariants.txt NORMATIVE CONTENT).

scopes: "GRN-SCOPE-ACCEPTANCE": #SCOPE_DESCRIPTION & {
	"scope-id": "GRN-SCOPE-ACCEPTANCE"
	purpose:    "Decide, per capability and candidate commit, whether qualifying evidence exists."
	"in-scope": ["public/ SITE", "wrangler.toml", "the WORKERS, build triggers and custom domains of project-contract.txt DEPLOYMENT"]
	"out-of-scope": ["browser vendors' WebGL2 drivers", "visitors' devices"]
	actors: ["OWNER (VALIDATION)", "DEV-LEAD (VERIFICATION)", "REVIEWER"]
	environment:            "VERIFICATION: headless Chromium with SwiftShader WebGL2 (--use-angle=swiftshader), viewport 640x480 unless stated, page public/index.html?test&lang=en, fresh browser context; HOSTNAME criteria on the HOSTNAME. VALIDATION: the OWNER's phone and desktop."
	"activation-condition": "The CANDIDATE is the commit named in the #CHECK_RESULT target-revision."
}

let FIX = "Fresh context; page ?test&lang=en loaded; window.__granulaTest present"
let EV = "One #CHECK_RESULT in docs/records/checks.cue with candidate commit, observed values and PASS or FAIL."

criteria: [ID=string]: #CRITERION & {
	"criterion-id":      ID
	OWNER="owner-ref":   #Ref
	"statement-form":    *"DESCRIPTION" | "CONSTRAINT" | "SCALAR"
	method:              *"TEST" | "DEMONSTRATION" | "INSPECTION" | "ANALYSIS"
	condition:           *"\(FIX)." | string
	"evidence-required": *EV | string
	"source-refs":       *[OWNER] | [...string]
}

criteria: "GRN-AC-01": {
	"owner-ref": "GRN-REQ-01", "source-refs": ["GRN-REQ-01"]
	inputs: ["TOPPLE RULES 0 to 3 with thresholds 4, 6, 2, 2", "Presets > Empty field", "DROP AMOUNT equal to the threshold"]
	action:            "For each TOPPLE RULE: choose it in the Rule menu, apply Presets > Empty field, set the DROP AMOUNT to its threshold, click the GRID centre CELL (256,256), then __granulaTest.settle(6000)."
	"expected-result": "PASS when for every TOPPLE RULE: gridSum equals the threshold, 0 unstable CELLS, centre CELL below threshold; BTW 4 leaves 1 GRAIN on each of the 4 neighbours. FAIL otherwise."
}
criteria: "GRN-AC-02": {
	"owner-ref": "GRN-REQ-02", "source-refs": ["GRN-REQ-02", "GRN-IN-19"]
	inputs: ["Presets > Empty field", "drop menu chip 64"]
	action:            "Click the GRID centre once; read state() and gridSum(); settle; read gridSum() and the HUD GRAIN text."
	"expected-result": "PASS when after the click gridSum is 64 and the HUD total is 64, after settling gridSum is still 64 and the HUD reads 64 grains. FAIL otherwise."
}
criteria: "GRN-AC-03": {
	"owner-ref": "GRN-REQ-03", "source-refs": ["GRN-REQ-03", "GRN-IN-08", "GRN-IN-09", "GRN-IN-25"], "statement-form": "SCALAR", method: "ANALYSIS"
	inputs: ["__granulaTest.palettes(): tier colours dots[0..3] and toppling colours hot[0..2] of the 5 PALETTES"]
	action:            "Compute the WCAG relative luminance of each tier, the brightest channel and channel spread of tier 0, the sRGB Euclidean distance of each hot colour to each tier, and count tier-3 colours with a channel below 225."
	"expected-result": "PASS when each PALETTE rises strictly from tier 0 to 3, tier 0 is below 0.05 with brightest channel at least 40 and spread at least 8, every distance is at least 60 and the count is at least 3. FAIL otherwise."
	scale:             "luminance 0..1; sRGB distance 0..441; count of PALETTES"
	meter:             "The computation of the action on palettes()."
	goal:              "5 of 5 PALETTES rising; 5 of 5 tinted tier 0; minimum distance at least 60; at least 3 PALETTES with a non-white tier 3."
}
criteria: "GRN-AC-04": {
	"owner-ref": "GRN-REQ-04", "source-refs": ["GRN-REQ-04", "GRN-IN-10"]
	inputs: ["Presets > Empty field", "drop menu chip 128", "then drop menu chip 1, one click 60 px left of the centre and 6 rapid clicks 4 px apart"]
	action:            "Click the centre with 128; wait for the .aval-pop element and an XP rise; read game(). Clear, choose 1, click once on an empty CELL and read the pop; click 6 times as fast as possible and read XP before and after."
	"expected-result": "PASS when the AVALANCHE pop reads Avalanche: N topplings with a second line +X XP, bestAvalanche exceeds 32, XP rose by at least 2, the empty-CELL tap pops +1 grain · no avalanche, and the 6 clicks gave at most ceil(seconds/0.7)+1 XP. FAIL otherwise."
}
criteria: "GRN-AC-05": {
	"owner-ref": "GRN-REQ-05", "source-refs": ["GRN-REQ-05"], "statement-form": "CONSTRAINT"
	condition: "Fresh contexts at viewports 1280x800 and 390x844 with ?test&lang=en; then contexts where getContext('webgl2') returns null with ?lang=en and ?lang=ru."
	inputs: ["viewports 1280x800 and 390x844", "init script making getContext('webgl2') return null"]
	action:            "Load each viewport; wait 1.5 s; read documentElement.scrollWidth, innerWidth, page errors and the rectangles of every visible .dock, .quick-bar and .rail button. Load each language without WebGL2 and read body text."
	"expected-result": "PASS when scrollWidth does not exceed innerWidth, no button lies outside the viewport, 0 page errors, and the no-WebGL2 notice shows in English and in Russian. FAIL otherwise."
}
criteria: "GRN-AC-06": {
	"owner-ref": "GRN-REQ-06", "source-refs": ["GRN-REQ-06", "GRN-IN-11", "GRN-IN-30"]
	inputs: ["?test&lang=en", "Rule, Material, Drop and Presets menus", "game panel tabs Missions, Blitz, Badges", "before the switch: rule BTW Hex, palette Neon, drop menu chip 128, zoom + once, one click on CELL (300,300), settle", "RU/EN button"]
	action:            "Read visible leaf texts, titles and aria-labels except the RU/EN control in the main view, each open menu and each game tab; set the inputs before the switch and read gridSum, CELL (256,256), ruleId, paletteId, dropAmount and zoom; click RU/EN, wait for the reload and read them again."
	"expected-result": "PASS when html lang is en, no Cyrillic word appears, and after the toggle the URL has lang=ru, html lang is ru, localStorage granula_lang is ru and the 6 values read before and after are equal. FAIL otherwise."
}
criteria: "GRN-AC-07": {
	"owner-ref": "GRN-REQ-07", "source-refs": ["GRN-REQ-07"]
	condition: "The CANDIDATE is deployed; the HOSTNAME resolves."
	inputs: ["https://HOSTNAME/", "https://HOSTNAME/missing", "HOSTNAME from project.cue configurationValues"]
	action:            "GET / and /missing with headers; load / in a browser and list requested hosts."
	"expected-result": "PASS when / returns 200 text/html with the Content-Security-Policy and X-Content-Type-Options of public/_headers, only the HOSTNAME is requested, and /missing returns 404 with public/404.html. FAIL otherwise."
}
criteria: "GRN-AC-08": {
	"owner-ref": "GRN-REQ-08", "source-refs": ["GRN-REQ-08"]
	condition: "A push to main happened."
	inputs: ["GitHub check runs of main HEAD", "the CLOUDFLARE WORKER name of project-contract.txt DEPLOYMENT"]
	action:            "Read the check runs of main HEAD and select the one named Workers Builds: followed by the CLOUDFLARE WORKER name."
	"expected-result": "PASS when that check run concluded success. FAIL otherwise."
}
criteria: "GRN-AC-09": {
	"owner-ref": "GRN-REQ-09"
	inputs: ["Rule menu items 1, 2, 3, 0"]
	action:            "Open the Rule menu and click each item in turn; read state().ruleId and the dock label."
	"expected-result": "PASS when each click opens the menu, sets ruleId to the item and the 4 labels differ. FAIL otherwise."
}
criteria: "GRN-AC-10": {
	"owner-ref": "GRN-REQ-10", "source-refs": ["GRN-REQ-10", "GRN-IN-28", "GRN-IN-29"]
	inputs: ["Presets > Empty field", "drop menu chip 64", "Space key before and after the click, with no control focused"]
	action:            "Look for #btn-play and #paused-badge; read state(); blur the focused control; press Space, click the centre, read gridSum, press Space; wait until the centre CELL is below 4."
	"expected-result": "PASS when neither element exists, state() has no playing flag, the click adds 64 GRAINS, and the stack topples to below 4 with gridSum still 64. FAIL otherwise."
}
criteria: "GRN-AC-11": {
	"owner-ref": "GRN-REQ-11"
	inputs: ["drop menu chips 1, 4, 16, 32, 64, 128", "Presets > Empty field before each chip", "G key pressed 6 times"]
	action:            "Count .quick-chip elements. For each chip: clear, open the drop menu, click it, read dropAmount, selected chips and dock label, close the menu, click the centre and read gridSum. Then press G 6 times reading dropAmount."
	"expected-result": "PASS when no chip exists outside the menu, each chip gives dropAmount N, only that chip selected, label +N and gridSum N, and G yields 1, 4, 16, 32, 64, 128. FAIL otherwise."
}
criteria: "GRN-AC-12": {
	"owner-ref": "GRN-REQ-12"
	inputs: ["menu chips 256, 1000, 10000, 65536", "exact input 777, 5000000, 0", "slider value 500", "Presets > Empty field"]
	action:            "Open the drop menu; click each chip; clear the field, type each input value and leave the field; set the slider; clear and click the centre."
	"expected-result": "PASS when dropAmount follows each chip, 777 shows +777, 5000000 clamps to 1000000, 0 clamps to 1, slider 500 gives 1000 and the tap adds 1000 GRAINS. FAIL otherwise."
}
criteria: "GRN-AC-13": {
	"owner-ref": "GRN-REQ-13"
	inputs: ["drag amount 16 then Off", "mouse drag of 60 px through the centre in 12 steps"]
	action:            "Set drag 16; drag; read dropStats.drag. Set drag Off; drag again; read dropStats.drag. Set drag 16."
	"expected-result": "PASS when the first drag adds at least 5 drag drops and the Off drag adds 0. FAIL otherwise."
}
criteria: "GRN-AC-14": {
	"owner-ref": "GRN-REQ-14"
	inputs: ["Presets > Empty field", "drop menu chip 1", "hold amount 32 then Off", "mouse held 4 s, then 3 s"]
	action:            "Set hold 32; hold the centre 4 s; read dropStats.hold and gridSum. Set Off; hold 3 s; read dropStats.hold. Set hold 32."
	"expected-result": "PASS when hold drops are at least 1, gridSum equals 1 + 32 x hold drops and Off adds none. FAIL otherwise."
}
criteria: "GRN-AC-15": {
	"owner-ref": "GRN-REQ-15"
	inputs: ["HUD reset button", "3 clicks on the GRID", "HUD counter", "menu Reset"]
	action:            "Reset; click the GRID 3 times; read the HUD; reset from the HUD; click once; click the counter; click the menu Reset."
	"expected-result": "PASS when the HUD reads Drops: 3 with Tap 3, the HUD reset gives Drops: 0 with no menu open, the counter opens the drop menu and the menu Reset gives tap 0. FAIL otherwise."
}
criteria: "GRN-AC-16": {
	"owner-ref": "GRN-REQ-16", "source-refs": ["GRN-REQ-16", "GRN-IN-12"]
	inputs: ["key 0", "+ and - buttons", "wheel deltaY -300 at the centre", "40 x + then 40 x -"]
	action:            "Press 0; click +, read zoom; click -; wheel; click + 40 times; read zoom and readout; click - 40 times; read zoom and camera."
	"expected-result": "PASS when + multiplies zoom by 1.65, - restores it, the wheel zooms in, the maximum is 58 with readout 58x, the minimum is 0.55 and the camera is (0.5, 0.5) there. FAIL otherwise."
}
criteria: "GRN-AC-17": {
	"owner-ref": "GRN-REQ-17"
	inputs: ["zoom + 3 times", "Shift+wheel deltaY 200", "wheel deltaX -200", "pan mode drag of 80 px"]
	action:            "Zoom in; Shift+wheel; horizontal wheel; enable pan mode; drag; disable pan mode."
	"expected-result": "PASS when each wheel changes camX, the pan drag lowers camX while tap drops and gridSum stay unchanged, and pan mode toggles on and off. FAIL otherwise."
}
criteria: "GRN-AC-18": {
	"owner-ref": "GRN-REQ-18", "source-refs": ["GRN-REQ-18", "GRN-IN-12"]
	inputs: ["zoom + 3 times and wheel deltaX 300 before each action", "recentre button", "Overview button", "keys 0 and Home"]
	action:            "Move the view, check the Overview button is visible, then apply each action after moving the view again."
	"expected-result": "PASS when every action leaves zoom 1.05 and camera (0.5, 0.5). FAIL otherwise."
}
criteria: "GRN-AC-19": {
	"owner-ref": "GRN-REQ-19"
	inputs: ["Material menu items 1, 2, 3, 4, 0", "schema switch button", "C key 4 times"]
	action:            "Choose each palette in the menu reading paletteId and both labels; click the switch; press C; read the pip; press C 3 times."
	"expected-result": "PASS when each item sets paletteId with equal labels and 5 distinct names, the switch gives 1, C gives 2 with pip 2, and 3 more C give 0. FAIL otherwise."
}
criteria: "GRN-AC-20": {
	"owner-ref": "GRN-REQ-20"
	inputs: ["Presets center65k, center262k, center1m, identity, random3, clear"]
	action:            "Apply the preset and read gridSum in the same task; read state()."
	"expected-result": "PASS when totalGrains equals gridSum, and gridSum is 65536, 262144, 1048576, above 0 under BTW 4, between 524288 and 786432, and 0 respectively. FAIL otherwise."
}
criteria: "GRN-AC-21": {
	"owner-ref": "GRN-REQ-21"
	inputs: ["game segment of the top bar", "tabs blitz, badges, missions", "close button"]
	action:            "Click the game segment; click each tab reading its active class and body text; read the Missions body; click close; click the segment twice."
	"expected-result": "PASS when the panel opens (aria-hidden false), each tab is active with more than 20 characters, the Missions body has the XP and combo explanation and 6 missions each with a description of at least 40 characters and a progress line, and close and the second click close it. FAIL otherwise."
}
criteria: "GRN-AC-22": {
	"owner-ref": "GRN-REQ-22"
	inputs: ["drop menu chip 64", "Blitz tab Start", "drop menu chip 16 during BLITZ", "13 clicks near the centre", "__granulaTest.setBlitzEnd(0)", "Start and Stop"]
	action:            "Click chip 64; start BLITZ; read rule, zoom and label; click chip 16; click once reading totalGrains; click 12 more; end the timer; read game(), dropAmount and label; start and stop again; read dropAmount."
	"expected-result": "PASS when BLITZ runs under BTW 4 at zoom 3.2 with label +1 that chip 16 does not change, one click adds 1 GRAIN, the end records bestBlitz at least the score and sets amount 16 (label +16), and Stop ends a running BLITZ with amount 16. FAIL otherwise."
}
criteria: "GRN-AC-23": {
	"owner-ref": "GRN-REQ-23"
	inputs: ["1 click on the GRID", "Badges tab reset button clicked twice"]
	action:            "Earn XP; click reset once and read XP; click again and read XP and totalDrops."
	"expected-result": "PASS when XP is unchanged after the first click and XP and totalDrops are 0 after the second. FAIL otherwise."
}
criteria: "GRN-AC-24": {
	"owner-ref": "GRN-REQ-24"
	inputs: ["sound button clicked twice"]
	action:            "Click the sound button and read soundEnabled and usedSound; click again."
	"expected-result": "PASS when sound starts off, turns on with usedSound true, then off. FAIL otherwise."
}
criteria: "GRN-AC-25": {
	"owner-ref": "GRN-REQ-25"
	inputs: ["1 click on the GRID and the schema switch", "page reload", "init script making Storage getItem and setItem throw"]
	action:            "Earn progress, read game(), reload, read game(). In a new context with throwing storage click the GRID and wait 1.5 s."
	"expected-result": "PASS when XP, totalDrops and visitedPalettes match after reload, and with throwing storage there are 0 page errors and totalGrains is 65600. FAIL otherwise."
}
criteria: "GRN-AC-26": {
	"owner-ref": "GRN-REQ-26"
	inputs: ["Presets > Empty field", "drop menu chip 1", "zoom + 3 times", "3 clicks on the centre", "mouse hover on the centre"]
	action:            "Prepare the CELL with the 3 clicks, settle, hover the CELL and read the inspector and __granulaTest.cell(256,256)."
	"expected-result": "PASS when the inspector has its visible class and its text starts with the CELL value followed by grain. FAIL otherwise."
}
criteria: "GRN-AC-27": {
	"owner-ref": "GRN-REQ-27", "source-refs": ["GRN-REQ-27", "GRN-IN-26"]
	inputs: ["the 16 controls: btn-rule, btn-material, btn-drop, btn-preset, btn-schema-toggle, zoom-in-btn, zoom-out-btn, mode-toggle-btn, recenter-btn, lang-toggle-btn, sound-toggle-btn, reset-view-btn, drops-hud-pill, reset-drops-btn, game-hud-pill, grain-count", "mouse hover on the drop button"]
	action:            "Read data-tip, data-tip-code and title of each control; hover the drop button and read #tip-balloon; move the mouse away."
	"expected-result": "PASS when each control has a hint of at least 15 characters, no native title, and a code list of GRN-AC-NN ids; the balloon shows and ends with Test: GRN-AC-11, and hides after the mouse leaves. FAIL otherwise."
}
criteria: "GRN-AC-28": {
	"owner-ref": "GRN-REQ-28", "source-refs": ["GRN-REQ-28", "GRN-IN-27"]
	inputs: ["viewports 640x480, 390x844 and 1280x800"]
	action:            "At each viewport read the children of .hud-top, the bounds of its bar and the content of .quick-bar."
	"expected-result": "PASS when .hud-top has 1 child holding #grain-count, #cell-inspector and #game-hud-pill, centred within 2 px and inside the viewport, and .quick-bar holds #drops-hud-pill with no .quick-chip on the page. FAIL otherwise."
}
criteria: "GRN-AC-40": {
	"owner-ref": "GRN-REQ-40", "source-refs": ["GRN-REQ-40", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["Labs control #btn-labs", "Presets > Empty field, one click with 64 at the GRID centre, settled"]
	action:            "Read gridSum and state(); click #btn-labs; read the menu; click Outbreak 3. Too few doses; read .hud-top, .quick-bar, the SANDBOX .dock and #lab-dock visibility and lab(); click Blackout in the Labs menu of #lab-menu; click Exit (#lab-exit); read gridSum, state() and visibility again."
	"expected-result": "PASS when the menu lists Outbreak with 4 SCENARIOS and a Sandbox item and Blackout, Swarm and Wildfire as coming; in the LAB .hud-top, .quick-bar and the SANDBOX dock are hidden, #lab-top and #lab-dock are shown and lab() has open true and scenarioId ob3; Blackout leaves scenarioId ob3; after Exit lab().open is false, the SANDBOX controls are shown and gridSum, camX, camY and zoom equal the values before. FAIL otherwise."
}
criteria: "GRN-AC-41": {
	"owner-ref": "GRN-REQ-41", "source-refs": ["GRN-REQ-41", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO One spark", "the 8-day plan of GRN-AC-44"]
	action:            "Open One spark; read #lab-card; click Start; read the card; click the bet Yes; read lab(); play the plan; read the card; click Debrief; read the card and the a.lab-source href; click Next."
	"expected-result": "PASS when the brief has Start, the bet shows 2 answers, lab().phase is play with bet 0 after the choice, the result shows 3 stars and Your bet: Yes, right, the debrief has the 4 parts What happened, Why, Where it is real with a link to arxiv.org/abs/1005.1694 and What the model leaves out, and Next opens Threshold at its brief. FAIL otherwise."
}
criteria: "GRN-AC-42": {
	"owner-ref": "GRN-REQ-42", "source-refs": ["GRN-REQ-42", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO Threshold at 0 %", "SCENARIO One spark with no DOSES"]
	action:            "Open Threshold, bet, keep 0 %; in one page evaluation click #lab-run, then 6 times read labCell(44, 50), labCell(45, 50) and call labRun(1). Open One spark, bet, click Skip day 3 times and read lab().counts."
	"expected-result": "PASS when at day 0 labCell(44, 50) is state 1 (infected) with age 0 and labCell(45, 50) state 0 (healthy); labCell(44, 50) stays state 1 for days 1 to 4 with age equal to the day and is state 2 (recovered) at day 5; One spark with no DOSES reads I 12, R 13 and S 1656 after 3 days. FAIL otherwise."
}
criteria: "GRN-AC-43": {
	"owner-ref": "GRN-REQ-43", "source-refs": ["GRN-REQ-43", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIOS One spark, Too few doses, Threshold, Act early"]
	action:            "One spark: tap HOUSEHOLD (19,20), read lab().dosesToday, tap (20,19), wait 400 ms, read lab().day and dosesToday; tap (20,20). Too few doses: tap 9 healthy HOUSEHOLDS, read dosesLeft and counts.V; click Scatter. Threshold: choose 50 %, read lab().beta. Act early: click Distancing, read distOn and beta."
	"expected-result": "PASS when One spark reads dosesToday 1, then day 1 with dosesToday 2, and the tap on the recovered centre (20,20) changes no count; Too few doses reads dosesLeft 0 and V 8 after 9 taps and Scatter changes nothing; Threshold beta is 0.1; Act early reads distOn true and beta 0.02 within 1e-9. FAIL otherwise."
}
criteria: "GRN-AC-44": {
	"owner-ref": "GRN-REQ-44", "source-refs": ["GRN-REQ-44", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["One spark plan by day: (19,20) (20,19); (19,21) (20,22); (21,18) (22,19); (21,23) (23,19); (24,19) (25,20); (22,24) (23,23); (24,23) (26,21); (25,23) (26,22)", "Threshold level 50 %; Too few doses DOSES at (47,14), (47,15), (47,16), (47,46), (47,47), (47,48); Act early Distancing on before Run"]
	action:            "Play each SCENARIO with its input (bet the recorded answer); for continuous SCENARIOS click Run and call labRun(3000); read lab().result after each."
	"expected-result": "PASS when One spark gives lost 18, 8 days and 3 stars; Threshold saved 0.988 (plus or minus 0.001) in 79 days, score 79, 3 stars; Too few doses saved 0.509 (plus or minus 0.001) in 118 days, 3 stars; Act early saved 0.9996 in 5 days, 5 days used, score 97, 3 stars. FAIL otherwise."
}
criteria: "GRN-AC-45": {
	"owner-ref": "GRN-REQ-45", "source-refs": ["GRN-REQ-45", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["LAB SANDBOX", "drag from (10,100) to (30,100) with Quarantine", "Settings sliders"]
	action:            "Open the Outbreak Sandbox; read lab(); wait 1.5 s and read lab(); choose Quarantine and drag; read labCell(20,100) and counts.Q; open Settings and set transmission to 40; read lab(); choose Infect, tap (120,120) and read labCell(120,120) at once; in one page evaluation click #lab-reset and read lab()."
	"expected-result": "PASS when the Sandbox starts running with tool spark, 1 infected HOUSEHOLD and day 0; after 1.5 s the day is at least 5; the drag quarantines at least 15 HOUSEHOLDS with labCell(20,100) state 4; params.beta and beta read 0.4; labCell(120,120) is state 1; Reset reads day 0 with 1 infected and 0 quarantined. FAIL otherwise."
}
criteria: "GRN-AC-46": {
	"owner-ref": "GRN-REQ-46", "source-refs": ["GRN-REQ-46", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO Act early with Distancing off", "viewport 640x480"]
	action:            "Open Act early, bet, click Run; wait 2 s; in one page evaluation read #lab-title, #lab-day, #lab-stat, the #lab-chart pixels and lab()."
	"expected-result": "PASS when #lab-title reads Outbreak · Act early, #lab-day reads Day N with N from 3 to 8 equal to lab().day, #lab-stat names the infected count of lab().counts.I and the share never infected, and #lab-chart has drawn pixels. FAIL otherwise."
}
criteria: "GRN-AC-47": {
	"owner-ref": "GRN-REQ-47", "source-refs": ["GRN-REQ-47", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO One spark won with 3 stars (GRN-AC-44)", "a second page with localStorage.setItem throwing"]
	action:            "Win One spark; read labProgress() and localStorage granula_labs_v1; reload; open the Labs menu and read the stars of One spark. In a fresh context make localStorage.setItem throw, open and finish Threshold at 50 %, and collect page errors."
	"expected-result": "PASS when labProgress() and the stored JSON hold stars.ob1 3 and best.ob1 18, after reload the One spark item shows 3 filled stars, and the context with throwing storage shows a result with no page error. FAIL otherwise."
}
criteria: "GRN-VAL-AC01": {
	"owner-ref": "GRN-NEED-01", "source-refs": ["GRN-NEED-01"], method: "DEMONSTRATION"
	condition:           "The OWNER on one phone and one desktop at https://HOSTNAME (project.cue configurationValues)."
	inputs: ["every control of GRN-REQ-02, GRN-REQ-09 to GRN-REQ-26 and GRN-REQ-40 to GRN-REQ-47"]
	action:              "The OWNER drops GRAINS, uses every control and plays each SCENARIO of the Outbreak LAB."
	"expected-result":   "PASS when the OWNER reports PASS; FAIL with the failing step otherwise."
	"evidence-required": "The OWNER's report recorded as a #CHECK_RESULT in docs/records/validations.cue."
}

let C = "docs/contracts/product-contract.txt 0.0.5"
let REQ_O1 = ["01", "02", "03", "05", "06", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "26", "27", "28"]
let REQ_O2 = ["04", "21", "22", "23", "24", "25"]
let REQ_O4 = ["40", "41", "42", "43", "44", "45", "46", "47"]
// Run-3: every driver criterion on candidate fd27678 (product revision 0.0.5).

acceptanceIndex: [string]: #ACCEPTANCE_INDEX & {
	"contract-ref":  C
	"scope-ref":     "GRN-SCOPE-ACCEPTANCE"
	"acceptance-refs": []
	"activation-conditions": ["VALIDATION GRN-VAL-AC01 by the OWNER"]
	"candidate-ref":         *"qobeat/granula.alxevt.com@fd27678a4819dffbc797590fc634db9ee6f57d3b" | string
}
acceptanceIndex: "GRN-ACC-01": {
	"capability-ref": "simulation"
	"check-refs": [for n in REQ_O1 {"GRN-AC-\(n)/run-3"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue on fd27678; VALIDATION GRN-VAL-AC01 of this revision not recorded."
	"criteria-refs": list.Concat([[for n in REQ_O1 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-02": {
	"capability-ref": "game-layer"
	"check-refs": [for n in REQ_O2 {"GRN-AC-\(n)/run-3"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue on fd27678; VALIDATION GRN-VAL-AC01 of this revision not recorded."
	"criteria-refs": list.Concat([[for n in REQ_O2 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-03": {
	"capability-ref": "delivery"
	"check-refs": ["GRN-AC-07/run-1", "GRN-AC-08/run-1"]
	readiness:          "NOT-READY"
	"readiness-basis":  "GRN-AC-07 and GRN-AC-08 PASS on main 28a740f; VALIDATION GRN-VAL-AC01 not run by the OWNER."
	"criteria-refs": [{"criterion-ref": "GRN-AC-07", "check-scope": "VERIFICATION"}, {"criterion-ref": "GRN-AC-08", "check-scope": "VERIFICATION"}]
}
acceptanceIndex: "GRN-ACC-04": {
	"capability-ref": "labs"
	"candidate-ref":  "qobeat/granula.alxevt.com@3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5"
	"check-refs": [for n in REQ_O4 {"GRN-AC-\(n)/run-1"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue on 3ba52de; VALIDATION GRN-VAL-AC01 of the LABS by the OWNER on the STAGING HOSTNAME not recorded."
	"criteria-refs": list.Concat([[for n in REQ_O4 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
