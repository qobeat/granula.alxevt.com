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

let FIX = "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; an input chip N sets its amount to N, so it is clicked only when not yet selected (GRN-REQ-12)"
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
	inputs: ["TOPPLE RULES 0 to 3 with thresholds 4, 6, 2, 2", "Presets > Empty field", "Tap chip 1"]
	action:            "For each TOPPLE RULE: choose it in the Rule menu, apply Presets > Empty field, set Tap 1, click the GRID centre CELL (256,256) as many times as the threshold, then __granulaTest.settle(6000)."
	"expected-result": "PASS when for every TOPPLE RULE: gridSum equals the threshold, 0 unstable CELLS, centre CELL below threshold; BTW 4 leaves 1 GRAIN on each of the 4 neighbours. FAIL otherwise."
}
criteria: "GRN-AC-02": {
	"owner-ref": "GRN-REQ-02", "source-refs": ["GRN-REQ-02", "GRN-IN-19", "GRN-IN-64", "GRN-IN-65", "GRN-IN-71"]
	inputs: ["Presets > Empty field", "drop menu chip 64", "a click on the CELL 1 from the left edge at mid height", "the Rule, Presets, Palette and drop menus and the game panel, each opened in turn"]
	action:            "Click the GRID centre once; read state() and gridSum(); settle; read gridSum() and the HUD GRAIN text. Click the edge CELL; settle; read gridSum() and state().totalGrains. With each menu or panel open, click the centre; read whether it is still open and gridSum()."
	"expected-result": "PASS when after the centre click gridSum is 64 and the HUD total is 64, after settling gridSum is still 64 and the HUD reads 64 grains; after the edge click settles gridSum is below 128 and totalGrains equals it; each click with a menu or panel open closes it and leaves gridSum unchanged. FAIL otherwise."
}
criteria: "GRN-AC-03": {
	"owner-ref": "GRN-REQ-03", "source-refs": ["GRN-REQ-03", "GRN-IN-08", "GRN-IN-09", "GRN-IN-25", "GRN-IN-47"], "statement-form": "SCALAR", method: "ANALYSIS"
	inputs: ["__granulaTest.palettes(): tier colours dots[0..3] and toppling colours hot[0..2] of the 5 PALETTES"]
	action:            "Compute the WCAG relative luminance of each tier, the brightest channel and channel spread of tier 0, the sRGB Euclidean distance of each hot colour to each tier, and count tier-3 colours with a channel below 225."
	"expected-result": "PASS when each PALETTE rises strictly from tier 0 to 3, tier 0 is from 0.03 to 0.05 with brightest channel at least 40 and spread at least 8, tier 3 is at most 0.82, every distance is at least 60 and the count is at least 3. FAIL otherwise."
	scale:             "luminance 0..1; sRGB distance 0..441; count of PALETTES"
	meter:             "The computation of the action on palettes()."
	goal:              "5 of 5 PALETTES rising; 5 of 5 lifted, tinted tier 0; 5 of 5 tier 3 at most 0.82; minimum distance at least 60; at least 3 PALETTES with a non-white tier 3."
}
criteria: "GRN-AC-04": {
	"owner-ref": "GRN-REQ-04", "source-refs": ["GRN-REQ-04", "GRN-IN-10"]
	inputs: ["Presets > Empty field", "drop menu chip 128", "then drop menu chip 1, one click 60 px left of the centre, 2 clicks on other empty CELLS and 6 rapid clicks 4 px apart"]
	action:            "Click the centre with 128; wait for the .aval-pop element and an XP rise; read game(). Clear, choose 1, click once on an empty CELL and read the pop; click 2 other empty CELLS, so a First spark mission reward falls before the measure; click 6 times as fast as possible and read XP before and after."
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
	"owner-ref": "GRN-REQ-06", "source-refs": ["GRN-REQ-06", "GRN-IN-11", "GRN-IN-30", "GRN-IN-47"]
	inputs: ["?test&lang=en", "Rule, Material, Drop and Presets menus", "game panel tabs Missions, Blitz, Badges", "before the switch: rule BTW Hex, palette Neon, drop menu chip 128, zoom + once, one click on CELL (300,300), settle", "RU/EN button"]
	action:            "Read visible leaf texts, titles and aria-labels except the RU/EN control in the main view, each open menu and each game tab; set the inputs before the switch, set a window marker and read gridSum, CELL (256,256), ruleId, paletteId, dropAmount and zoom; click RU/EN and read them again."
	"expected-result": "PASS when html lang is en, no Cyrillic word appears, and after the toggle the window marker is still set (no reload), the URL has lang=ru, html lang is ru, localStorage granula_lang is ru, the game segment hint reads in Russian and the 6 values read before and after are equal. FAIL otherwise."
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
	"owner-ref": "GRN-REQ-09", "source-refs": ["GRN-REQ-09", "GRN-IN-72", "GRN-IN-73", "GRN-IN-79"]
	inputs: ["Rule menu items 1, 2, 3, 0", "language English"]
	action:            "Open the Rule menu; read the data-id order and the description of each item. Click each item in turn, first opening the Rule menu when it is closed (a rule with settings keeps it open); read state().ruleId and the dock label."
	"expected-result": "PASS when the items are ids 2, 3, 0, 1 with descriptions starting Cell capacity: 1 grain, Cell capacity: 1 grain, Cell capacity: 3 grains, Cell capacity: 5 grains, the menu is open before each item click, each click sets ruleId to the item and the 4 labels differ. FAIL otherwise."
}
criteria: "GRN-AC-10": {
	"owner-ref": "GRN-REQ-10", "source-refs": ["GRN-REQ-10", "GRN-IN-28", "GRN-IN-29"]
	inputs: ["Presets > Empty field", "drop menu chip 64", "Space key before and after the click, with no control focused"]
	action:            "Look for #btn-play and #paused-badge; read state(); blur the focused control; press Space, click the centre, read gridSum, press Space; wait until the centre CELL is below 4."
	"expected-result": "PASS when neither element exists, state() has no playing flag, the click adds 64 GRAINS, and the stack topples to below 4 with gridSum still 64. FAIL otherwise."
}
criteria: "GRN-AC-11": {
	"owner-ref": "GRN-REQ-11", "source-refs": ["GRN-REQ-11", "GRN-IN-43", "GRN-IN-45"]
	inputs: ["Tap row chips 1, 4, 16, 32, 64, 128", "Presets > Empty field before each chip", "G key pressed 6 times"]
	action:            "Count .quick-chip elements and the drop menu rows. For each chip: clear, open the drop menu, click it, read dropAmount, the selected Tap chips and the dock label, close the menu, click the centre and read gridSum. Then press G 6 times reading dropAmount."
	"expected-result": "PASS when no chip exists outside the menu, the menu has the rows #drop-row-tap, #drop-row-drag and #drop-row-hold, each chip gives dropAmount N with only itself selected, label N with no + and gridSum N, and G yields 1, 4, 16, 32, 64, 128. FAIL otherwise."
}
criteria: "GRN-AC-12": {
	"owner-ref": "GRN-REQ-12", "source-refs": ["GRN-REQ-11", "GRN-REQ-12", "GRN-IN-41", "GRN-IN-44", "GRN-IN-46"]
	inputs: ["Tap row chips 256, 512, 1K, 4K, 10K, 65K", "Tap chip 16 clicked twice", "Drag chip 4 and Hold chip 4, each clicked twice", "Presets > Empty field"]
	action:            "Open the drop menu; read the bounds of the 12 Tap chips; click each second-row chip reading dropAmount and the dock label; click Tap 16 twice, close the menu, clear, click the centre and read gridSum and the drop counts; click Drag 4 and Hold 4 twice each."
	"expected-result": "PASS when the 12 Tap chips have one size in 2 rows of 6 starting at one left edge; the chips give 256, 512, 1000, 4000, 10000, 65536 with labels 256, 512, 1K, 4K, 10K, 65K; the second Tap 16 click gives dropAmount 0, no Tap chip selected and label 0; that tap adds 0 GRAINS and 0 drops; the second Drag and Hold clicks give 0 with no chip selected; no Off chip, + sign, #seed-custom-input or slider exists. FAIL otherwise."
}
criteria: "GRN-AC-13": {
	"owner-ref": "GRN-REQ-13"
	inputs: ["Drag chip 16, then Drag chip 16 again (0)", "mouse drag of 60 px through the centre in 12 steps"]
	action:            "Set Drag 16; drag; read dropStats.drag. Click Drag 16 again; drag again; read dropStats.drag. Set Drag 16."
	"expected-result": "PASS when the first drag adds at least 5 drag drops and the drag at 0 adds 0. FAIL otherwise."
}
criteria: "GRN-AC-14": {
	"owner-ref": "GRN-REQ-14"
	inputs: ["Presets > Empty field", "Tap chip 1", "Hold chip 32, then Hold chip 32 again (0)", "mouse held 4 s, then 3 s"]
	action:            "Set Hold 32; hold the centre 4 s; read dropStats.hold and gridSum. Click Hold 32 again; hold 3 s; read dropStats.hold. Set Hold 32."
	"expected-result": "PASS when hold drops are at least 1, gridSum equals 1 + 32 x hold drops and the hold at 0 adds none. FAIL otherwise."
}
criteria: "GRN-AC-15": {
	"owner-ref": "GRN-REQ-15", "source-refs": ["GRN-REQ-15", "GRN-IN-41", "GRN-IN-50", "GRN-IN-77", "GRN-IN-84"]
	inputs: ["HUD reset button", "3 clicks on the GRID", "HUD counter", "drop button"]
	action:            "Reset; click the GRID 3 times; read the HUD; reset from the HUD; click once; click the counter and read the menu state; click the drop button; read the drop menu."
	"expected-result": "PASS when the HUD reads Drops: 3 with Tap 3, the HUD reset gives Drops: 0 with no menu open, the counter click opens no menu, the drop button opens the drop menu, and the menu holds no Reset button or drop counter. FAIL otherwise."
}
criteria: "GRN-AC-16": {
	"owner-ref": "GRN-REQ-16", "source-refs": ["GRN-REQ-16", "GRN-IN-12"]
	inputs: ["key 0", "+ and - buttons", "wheel deltaY -300 at the centre", "40 x + then 40 x -"]
	action:            "Press 0; click +, read zoom; click -; wheel; click + 40 times; read zoom and readout; click - 40 times; read zoom and camera."
	"expected-result": "PASS when + multiplies zoom by 1.65, - restores it, the wheel zooms in, the maximum is 58 with readout 58x, the minimum is 0.55 and the camera is (0.5, 0.5) there. FAIL otherwise."
}
criteria: "GRN-AC-17": {
	"owner-ref": "GRN-REQ-17"
	"source-refs": ["GRN-REQ-17", "GRN-IN-93"]
	inputs: ["zoom + 3 times", "Shift+wheel deltaY 200", "wheel deltaX -200", "pan mode drag of 80 px", "390x844 touch viewport: two-finger drags of 150 px down, 300 px up and 2000 px up at zoom 1.05", "key 0"]
	action:            "Zoom in; Shift+wheel; horizontal wheel; enable pan mode; drag; disable pan mode. On the phone viewport: two-finger drags; read camera, GRID edges, taps and gridSum; press 0."
	"expected-result": "PASS when each wheel changes camX, the pan drag lowers camX while tap drops and gridSum stay unchanged, and pan mode toggles on and off; on the phone the drag down raises camY, the drag up lowers it, zoom stays, no GRAIN is added, the GRID stays inside the viewport after the long drag, and 0 restores camera (0.5, 0.5) at zoom 1.05. FAIL otherwise."
}
criteria: "GRN-AC-18": {
	"owner-ref": "GRN-REQ-18", "source-refs": ["GRN-REQ-18", "GRN-IN-12"]
	inputs: ["zoom + 3 times and wheel deltaX 300 before each action", "recentre button", "Overview button", "keys 0 and Home"]
	action:            "Move the view, check the Overview button is visible, then apply each action after moving the view again."
	"expected-result": "PASS when every action leaves zoom 1.05 and camera (0.5, 0.5). FAIL otherwise."
}
criteria: "GRN-AC-19": {
	"owner-ref": "GRN-REQ-19", "source-refs": ["GRN-REQ-19", "GRN-IN-47", "GRN-IN-50", "GRN-IN-77"]
	inputs: ["Material menu items 1, 2, 3, 4, 0", "palette button of the dock", "C key 5 times"]
	action:            "Choose each palette in the menu from the palette button, reading paletteId, the button label and the colours of the button squares; press C; press C 4 more times."
	"expected-result": "PASS when each item sets paletteId with the button label equal to its name, the 5 names differ, the button shows 4 squares equal to dots[0..3] of the palette, C gives 1 and 4 more C give 0. FAIL otherwise."
}
criteria: "GRN-AC-20": {
	"owner-ref": "GRN-REQ-20", "source-refs": ["GRN-REQ-20", "GRN-IN-51", "GRN-IN-98"]
	inputs: ["a fresh page load, read 1 s after the test hook appears", "Presets center65k, center262k, center1m, twoPiles, identity, random3, maxStable, hex65k, mannaRice, directedSlope, clear"]
	action:            "Load the page, read gridSum, unstable CELLS and state(); then apply each preset from the Presets menu and read gridSum in the same task; read state() ruleId, mannaSpread and directedDir."
	"expected-result": "PASS when the fresh page has gridSum 0, totalGrains 0 and no unstable CELL; totalGrains equals gridSum after each preset; gridSum is 65536, 262144, 1048576, 65536, above 0, from 524288 to 786432, 786432, 65536, from 165000 to 181000, from 190000 to 203000 and 0; and ruleId is 0 for the first 7, 1 for hex65k, 2 with spread 2 for mannaRice, 3 with direction 0 for directedSlope and still 3 after clear. FAIL otherwise."
}
criteria: "GRN-AC-21": {
	"owner-ref": "GRN-REQ-21"
	inputs: ["game segment of the top bar", "tabs blitz, badges, missions", "close button"]
	action:            "Click the game segment; click each tab reading its active class and body text; read the Missions body; click close; click the segment twice."
	"expected-result": "PASS when the panel opens (aria-hidden false), each tab is active with more than 20 characters, the Missions body has the XP and combo explanation and 6 missions each with a description of at least 40 characters and a progress line, and close and the second click close it. FAIL otherwise."
}
criteria: "GRN-AC-22": {
	"owner-ref": "GRN-REQ-22"
	inputs: ["drop menu chip 64", "Blitz tab Start", "__granulaTest.setBlitzEnd(600000)", "drop menu chip 16 during BLITZ", "13 clicks near the centre", "__granulaTest.setBlitzEnd(0)", "Start and Stop"]
	action:            "Click chip 64; start BLITZ and hold its timer 10 min away; read rule, zoom and label; click chip 16; click once reading totalGrains; click 12 more; end the timer; read game(), dropAmount and label; start and stop again; read dropAmount."
	"expected-result": "PASS when BLITZ runs under BTW 4 at zoom 3.2 with label 1 that chip 16 does not change, one click adds 1 GRAIN, the end records bestBlitz at least the score and sets amount 16 (label 16), and Stop ends a running BLITZ with amount 16. FAIL otherwise."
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
	inputs: ["1 click on the GRID and palette 2 from the palette control of the dock", "page reload", "init script making Storage getItem and setItem throw"]
	action:            "Earn progress, read game(), reload, read game(). In a new context with throwing storage click the GRID and wait 1.5 s."
	"expected-result": "PASS when XP, totalDrops and visitedPalettes match after reload, and with throwing storage there are 0 page errors and totalGrains is 64 (one tap on the empty opening GRID, GRN-IN-98). FAIL otherwise."
}
criteria: "GRN-AC-26": {
	"owner-ref": "GRN-REQ-26"
	inputs: ["Presets > Empty field", "drop menu chip 1", "zoom + 3 times", "3 clicks on the centre", "mouse hover on the centre"]
	action:            "Prepare the CELL with the 3 clicks, settle, hover the CELL and read the inspector and __granulaTest.cell(256,256)."
	"expected-result": "PASS when the inspector has its visible class and its text starts with the CELL value followed by grain. FAIL otherwise."
}
criteria: "GRN-AC-27": {
	"owner-ref": "GRN-REQ-27", "source-refs": ["GRN-REQ-27", "GRN-IN-26", "GRN-IN-47", "GRN-IN-48", "GRN-IN-53", "GRN-IN-77"]
	inputs: ["the 17 controls: btn-rule, btn-material, btn-drop, btn-preset, zoom-in-btn, zoom-out-btn, mode-toggle-btn, recenter-btn, lang-toggle-btn, sound-toggle-btn, reset-view-btn, drops-hud-pill, reset-drops-btn, game-hud-pill, grain-count, zoom-readout, cell-inspector", "mouse hover on the drop button", "Rule, Presets, Material and drop menus, game panel"]
	action:            "Read data-tip, data-tip-code, data-tip-area and title of each control; hover the drop button and read #tip-balloon; move the mouse away; open each menu and the game panel and read the bold code of its first title."
	"expected-result": "PASS when each control has a hint of at least 15 characters, no native title, a code list of GRN-AC-NN ids and an area code among Game, Rule, Palette, Grains, Presets, View and Settings; the balloon starts with Grains in bold, ends with Test: GRN-AC-11 and hides after the mouse leaves; and the menu and panel titles start with Rule, Presets, Palette, Grains and Game in bold. FAIL otherwise."
}
criteria: "GRN-AC-28": {
	"owner-ref": "GRN-REQ-28", "source-refs": ["GRN-REQ-28", "GRN-IN-27", "GRN-IN-40", "GRN-IN-50", "GRN-IN-51", "GRN-IN-76", "GRN-IN-77", "GRN-IN-80", "GRN-IN-84"]
	inputs: ["viewports 640x480, 390x844 and 1280x800"]
	action:            "At each viewport read the children of .hud-top, the bounds of its bar, the dock buttons with their order and tops, and whether .quick-bar exists."
	"expected-result": "PASS when .hud-top has 1 child holding #grain-count, #zoom-readout, #cell-inspector, #drops-hud-pill and #game-hud-pill, centred within 2 px, inside the viewport and with no content wider than the bar; the dock holds #btn-rule, #btn-preset, #btn-drop, #btn-material, #btn-labs and #btn-clear in that order on one line (GRN-REQ-28 0.0.10); and no .quick-bar, .quick-chip or #btn-schema-toggle is on the page. FAIL otherwise."
}
criteria: "GRN-AC-29": {
	"owner-ref": "GRN-REQ-29", "source-refs": ["GRN-REQ-29", "GRN-IN-32"]
	inputs: ["Rule menu item 3 (Directed)", "chips #rule-dir-0 to #rule-dir-3", "Presets > Empty field and Tap chip 1 before each chip", "2 clicks on CELL (256,256)"]
	action:            "Choose Directed; count .rule-set-chip; for each chip: click it, clear, click the centre twice, settle 400 steps, read the CELLS (257,256), (255,256), (256,257), (256,255), gridSum and the dock label."
	"expected-result": "PASS when 4 chips show and the centre is 0 with gridSum 2, the GRAINS lying on (257,256) and (256,255) for ↘, (255,256) and (256,255) for ↙, (255,256) and (256,257) for ↖, (257,256) and (256,257) for ↗, and the label ends with that arrow. FAIL otherwise."
}
criteria: "GRN-AC-30": {
	"owner-ref": "GRN-REQ-30", "source-refs": ["GRN-REQ-30", "GRN-IN-32", "GRN-IN-125"]
	inputs: ["Rule menu item 2 (Manna)", "chips #rule-spread-3 and #rule-spread-2", "Presets > Empty field", "Tap chip 1 with 3 clicks on CELL (256,256)", "Tap chip 256 with 1 click"]
	action:            "Choose Manna; for spread 3 then 2: click the chip; clear; click the centre 3 times; settle 400 steps; read the centre, its 4 neighbours, gridSum and the label; clear; tap 256 GRAINS; settle 3000 steps; read gridSum and the unstable count."
	"expected-result": "PASS when spread 3 leaves the centre 0 and exactly 3 neighbours at 1 with label Manna 2, spread 2 leaves gridSum 3 with label Manna, and each 256-GRAIN pile settles with gridSum 256 and 0 unstable CELLS. FAIL otherwise."
}
criteria: "GRN-AC-40": {
	"owner-ref": "GRN-REQ-40", "source-refs": ["GRN-REQ-40", "GRN-IN-40", "GRN-REQ-58"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["Labs control #btn-labs", "Presets > Empty field, one click with 64 at the GRID centre, settled"]
	action:            "Read gridSum and state(); click #btn-labs; read the menu; click Outbreak 3. Too few doses; read .hud-top, .quick-bar, the SANDBOX .dock and #lab-dock visibility and lab(); click Blackout 1 in the Labs menu of #lab-menu and read lab(); click Exit (#lab-exit); read gridSum, state() and visibility again."
	"expected-result": "PASS when the menu lists Outbreak with 4 SCENARIOS and a Sandbox item, Blackout, Swarm and Wildfire with the items bo1, bo2, bo-sandbox, sw1, sw2, sw-sandbox, wf1, wf2, wf-sandbox and no item as coming; in the LAB .hud-top, .quick-bar and the SANDBOX dock are hidden, #lab-top and #lab-dock are shown and lab() has open true and scenarioId ob3; Blackout 1 gives labId blackout and scenarioId bo1; after Exit lab().open is false, the SANDBOX controls are shown and gridSum, camX, camY and zoom equal the values before. FAIL otherwise."
}
criteria: "GRN-AC-41": {
	"owner-ref": "GRN-REQ-41", "source-refs": ["GRN-REQ-41", "GRN-IN-40", "GRN-REQ-59", "GRN-IN-116"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO One spark", "the 8-day plan of GRN-AC-44"]
	action:            "Open One spark; read #lab-card; click Rules (#lab-rules-open), read the card, click Got it; click Start; read lab() and look for a bet option; play the plan; read the card; click Debrief; read the card and the a.lab-source href; click Next."
	"expected-result": "PASS when the brief has Start, Goal. 2 doses a day against one spark. and Rules, and its Rules have What it is., The model., What to do., Stars. and Colours. and no The bet.; after Start lab().phase is play and no bet option exists; the result shows 3 stars, Excellent: 3 stars, a meter with 2 ticks and no bet; the debrief has You did it, Why., In real life. with a link to arxiv.org/abs/1005.1694, no How to do better. and no bet; Next opens Threshold at its brief. FAIL otherwise."
}
criteria: "GRN-AC-42": {
	"owner-ref": "GRN-REQ-42", "source-refs": ["GRN-REQ-42", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO Threshold at 0 %", "SCENARIO One spark with no DOSES"]
	action:            "Open Threshold, bet, keep 0 %; in one page evaluation click #lab-run, then 6 times read labCell(44, 50), labCell(45, 50) and call labRun(1). Open One spark, bet, click Skip day 3 times and read lab().counts."
	"expected-result": "PASS when at day 0 labCell(44, 50) is state 1 (infected) with age 0 and labCell(45, 50) state 0 (healthy); labCell(44, 50) stays state 1 for days 1 to 4 with age equal to the day and is state 2 (recovered) at day 5; One spark with no DOSES reads I 12, R 13 and S 2576 after 3 days. FAIL otherwise."
}
criteria: "GRN-AC-43": {
	"owner-ref": "GRN-REQ-43", "source-refs": ["GRN-REQ-43", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIOS One spark, Too few doses, Threshold, Act early"]
	action:            "One spark: read lab().front and clockStarted; tap HOUSEHOLD (24,25), read lab().dosesToday, tap (25,24), wait 400 ms, read lab().day and dosesToday; tap (25,25); tap (5,5), call labClock(true), read #lab-clock, wait until lab().day is 2 (at most 11 s), read dosesToday and dayClock, call labClock(false). Too few doses: tap 9 healthy HOUSEHOLDS, read dosesLeft and counts.V; click Scatter. Threshold: choose 50 %, read lab().beta and #lab-legend. Act early: click Distancing, read distOn and beta."
	"expected-result": "PASS when One spark reads front true and clockStarted false before the first DOSE, then dosesToday 1, then day 1 with dosesToday 2, and the tap on the recovered centre (25,25) changes no count, #lab-clock reads 8 and day 2 starts by itself with dosesToday 2 and dayClock below 1000; Too few doses reads dosesLeft 0 and V 8 after 9 taps and Scatter changes nothing; Threshold beta is 0.1 and #lab-legend starts with Distancing 50 %: an infected household infects a neighbour with a 10 % chance a day.; Act early reads distOn true and beta 0.02 within 1e-9. FAIL otherwise."
}
criteria: "GRN-AC-44": {
	"owner-ref": "GRN-REQ-44", "source-refs": ["GRN-REQ-44", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["One spark plan by day: (24,25) (25,24); (24,26) (25,27); (26,23) (27,24); (26,28) (28,24); (29,24) (30,25); (27,29) (28,28); (29,28) (31,26); (30,28) (31,27)", "Threshold level 50 %; Too few doses DOSES at (47,14), (47,15), (47,16), (47,46), (47,47), (47,48); Act early Distancing on before Run"]
	action:            "Play each SCENARIO with its input (bet the recorded answer); for continuous SCENARIOS click Run and call labRun(3000); read lab().result after each."
	"expected-result": "PASS when One spark gives lost 18, 8 days and 3 stars; Threshold saved 0.988 (plus or minus 0.001) in 79 days, score 79, 3 stars; Too few doses saved 0.509 (plus or minus 0.001) in 118 days, 3 stars; Act early saved 0.9996 in 5 days, 5 days used, score 97, 3 stars. FAIL otherwise."
}
criteria: "GRN-AC-45": {
	"owner-ref": "GRN-REQ-45", "source-refs": ["GRN-REQ-45", "GRN-IN-40", "GRN-REQ-59", "GRN-IN-119", "GRN-IN-120", "GRN-IN-121", "GRN-IN-122"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["LAB SANDBOX", "#lab-pause", "a mouse drag of 2 move events from (44,64) to (84,64) with Quarantine", "a Quarantine tap at (10,100)", "Settings sliders", "labRun(6) and labRun(3000)"]
	action:            "Open the Outbreak Sandbox; read lab(); wait 1.5 s and read lab(); click Pause, wait 0.8 s, read lab() and the button; read the states of row 64 from x 44 to 84, choose Quarantine, drag, read the row again; tap (10,100) and read it; click Resume, wait 0.7 s, read lab(); labRun(6) and read the first quarantined CELL; open Settings and set transmission to 40; read lab(); choose Infect, tap (120,120) and read it; in one page evaluation click #lab-reset and read lab(); labRun(3000); read lab(), #lab-stat, #lab-pause and the #lab-chart title."
	"expected-result": "PASS when the Sandbox starts running with tool spark, 1 infected HOUSEHOLD and day 0; after 1.5 s the day is 3 to 7; Pause stops the days and the button reads Resume; the drag turns every infected CELL of the row (at least 1) into state 4 and changes no other CELL, and the tap leaves the healthy (10,100) at state 0; after Resume the days grow; 6 days later the quarantined CELL is recovered (state 2); params.beta and beta read 0.4; labCell(120,120) is state 1; Reset reads day 0 with 1 infected and 0 quarantined; labRun(3000) stops before day 3 000 with running false, ended over or ninety, #lab-stat naming the end and the button reading Resume; the chart title explains the red and grey lines. FAIL otherwise."
}
criteria: "GRN-AC-46": {
	"owner-ref": "GRN-REQ-46", "source-refs": ["GRN-REQ-46", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO Act early with Distancing off", "viewport 640x480"]
	action:            "Open Act early, bet, click Run; wait 2 s; in one page evaluation read #lab-title, #lab-day, #lab-stat, #lab-legend, the #lab-chart pixels and lab()."
	"expected-result": "PASS when #lab-title reads Outbreak · Act early, #lab-day reads Day N with N from 3 to 8 equal to lab().day, #lab-stat names the infected count of lab().counts.I and the share never infected, #lab-legend is shown and starts with Distancing is off, 20 days left. Infected: N. with N equal to lab().counts.I, and #lab-chart has drawn pixels. FAIL otherwise."
}
criteria: "GRN-AC-47": {
	"owner-ref": "GRN-REQ-47", "source-refs": ["GRN-REQ-47", "GRN-IN-40"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.lab() and labCell(x, y) read the LAB with coordinates local to its region."
	inputs: ["SCENARIO One spark won with 3 stars (GRN-AC-44)", "a second page with localStorage.setItem throwing"]
	action:            "Win One spark; read labProgress() and localStorage granula_labs_v1; reload; open the Labs menu and read the stars of One spark. In a fresh context make localStorage.setItem throw, open and finish Threshold at 50 %, and collect page errors."
	"expected-result": "PASS when labProgress() and the stored JSON hold stars.ob1 3 and best.ob1 18, after reload the One spark item shows 3 filled stars, and the context with throwing storage shows a result with no page error. FAIL otherwise."
}
criteria: "GRN-AC-48": {
	"owner-ref": "GRN-REQ-48", "source-refs": ["GRN-REQ-48", "GRN-IN-63"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present."
	inputs: ["PRESET 65,536 in the centre at load", "GRID 512"]
	action:            "Run settle(20000); wait until state().occupied equals occupied(); in one page evaluation read occupied(), state() and the element after #grain-count."
	"expected-result": "PASS when #occupied-pct follows #grain-count in the top bar, state().occupied equals occupied() and is above 0, and the text reads state().occupied / 262144 in percent as GRN-REQ-48 states (<0.1 %, 1 decimal below 10 %, whole numbers from 10 %). FAIL otherwise."
}
criteria: "GRN-AC-49": {
	"owner-ref": "GRN-REQ-49", "source-refs": ["GRN-REQ-49", "GRN-IN-62", "GRN-IN-64"], condition: "Fresh context at 1280x800 with a fine pointer; page ?test&lang=en loaded; window.__granulaTest present."
	inputs: ["Presets menu", "#grid-size-1024, #grid-size-256, reload", "a second context at 390x844 with touch: #grid-size-512x1024"]
	action:            "Choose the PRESET center65k; open Presets and read the .grid-size-chip labels; click #grid-size-1024 and read gridSum() and the 5 by 5 CELLS around (512, 512); click #grid-size-256 and read gridSum(); click #grid-size-1024; reload, open Presets and read the selected chip and gridSum(). On the phone context choose center65k, open Presets, read the chips, tap #grid-size-512x1024 and read gridSum(), cell(100, 512) and state().zoom."
	"expected-result": "PASS when the chips read 256, 512, 1024, 2048, 512×1024 with 512 selected, gridSum() is 65536 after each size choice, the CELLS around (512, 512) hold GRAINS after the 1024 choice, and after reload 1024 is selected with the empty field of GRN-REQ-20 (gridSum() 0); on the phone the chips read 256, 512, 1024, 512×1024, and after 512×1024 gridSum() is 65536, cell(100, 512) is 0 and the zoom is above 1.5. FAIL otherwise."
}
criteria: "GRN-AC-50": {
	"owner-ref": "GRN-REQ-50", "source-refs": ["GRN-REQ-50", "GRN-IN-52", "GRN-IN-80"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.bio() reads the Colonies LAB and bioRun(n) advances it n steps without frames."
	inputs: ["Labs menu", "MODEL Eden colony"]
	action:            "Read gridSum(); open Labs and read the bio-model items; open Eden colony, click Rules (#lab-rules-open), read #lab-card, click Got it; click #bio-start, read bio() and the dock; click #bio-pause twice; click #lab-exit and read gridSum() and lab().open."
	"expected-result": "PASS when the items are rps-plate, rps-flask, eden, dla; the Rules hold a source link and the start card holds #bio-start; after Watch bio().phase is bio and the dock holds #bio-pause, #lab-speed, #bio-reset, #bio-clear, #lab-menu and #lab-exit; Stop sets paused and Resume clears it; Exit gives gridSum() equal to its value before the LAB opened and lab().open false. FAIL otherwise."
}
criteria: "GRN-AC-51": {
	"owner-ref": "GRN-REQ-51", "source-refs": ["GRN-REQ-51", "GRN-IN-52", "GRN-IN-80", "GRN-IN-85"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.bio() reads the Colonies LAB and bioRun(n) advances it n steps without frames."
	inputs: ["MODEL rock-paper-scissors: plate, 600 steps", "MODEL rock-paper-scissors: flask, 400 steps", "a tap with Blue chosen"]
	action:            "Open the plate, Watch, Stop; run bioRun(50) 12 times and read the shares of red, blue and yellow after each; read #lab-title, #lab-day, #lab-stat, #lab-legend and whether #lab-chart shows. Press Clear, choose Blue and tap the dish centre; read labCell there; run bioRun(30) and read bio().phase. Open the flask, Watch, Stop; run bioRun(400) and read the shares, bio().phase and #lab-card. Repeat with the page ?test&lang=en&cpu (CPU engine)."
	"expected-result": "PASS when on the plate every share stays at least 2 % from step 100 to 600, the top bar reads Colonies · Rock-paper-scissors: plate, Step N and 3 shares in % with an animal icon each, the legend reads Snake poisons Hare, Hare outbreeds Mongoose, Mongoose resists the venom and beats Snake and empty, and the chart shows, the tapped CELL is blue (state 2) and the cleared dish with 1 strain is not bio-done after 30 steps, and in the flask red and blue are 0, yellow is above 50 %, the phase is bio-done and the card reads One strain is left: yellow mongoose, on both paths. FAIL otherwise."
}
criteria: "GRN-AC-52": {
	"owner-ref": "GRN-REQ-52", "source-refs": ["GRN-REQ-52", "GRN-IN-52"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.bio() reads the Colonies LAB and bioRun(n) advances it n steps without frames."
	inputs: ["MODEL Eden colony, 150 steps"]
	action:            "Open Eden colony, Watch, Stop; run bioRun(150) and read bio().counts."
	"expected-result": "PASS when the colony holds at least 20000 cells, the rim (counts[1]) holds at least 1000 and less than a fifth of the inside (counts[2]), and empty spots remain. FAIL otherwise."
}
criteria: "GRN-AC-53": {
	"owner-ref": "GRN-REQ-53", "source-refs": ["GRN-REQ-53", "GRN-IN-52"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present; __granulaTest.bio() reads the Colonies LAB and bioRun(n) advances it n steps without frames."
	inputs: ["MODEL branching colony (DLA), 150 runs of 60,000 walker steps"]
	action:            "Open the branching colony, Watch, Stop; run bioRun(150) and read bio().dla."
	"expected-result": "PASS when dla.n is at least 1000, dla.rMax at least 60 and dla.n below 0.2 times pi rMax squared, so the colony is sparse and branched. FAIL otherwise."
}
criteria: "GRN-AC-54": {
	"owner-ref": "GRN-REQ-54", "source-refs": ["GRN-REQ-54", "GRN-IN-80"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present."
	inputs: ["PRESET center65k", "rule chosen before Clear", "Colonies MODEL Eden colony after 40 steps"]
	action:            "Lay center65k; read the rule; click #btn-clear; read gridSum(), the rule and the dock order. Open Eden colony, Watch, run bioRun(40), click #bio-clear and read bio().counts; exit and lay center65k again."
	"expected-result": "PASS when after Clear gridSum() is 0, the rule is unchanged and #btn-clear is the last dock button, and after #bio-clear the dish holds 0 colony cells. FAIL otherwise."
}
criteria: "GRN-AC-55": {
	"owner-ref": "GRN-REQ-55", "source-refs": ["GRN-REQ-55", "GRN-IN-91"], condition: "Fresh context per query; page ?test&diag&lang=en loaded; window.__granulaTest present."
	inputs: ["queries: none, labgpu, labgpu&gpufault=lab0, labgpu&gpufault=lab1", "MODEL rock-paper-scissors: plate", "Outbreak LAB sandbox, 30 days"]
	action:            "Per query on 1 page: open the plate, Watch, Stop; run bioRun(12); read the 64 by 64 CELLS from 96,96 with labCells in one read-back and keep every second (32 by 32), 4 times with bioRun(1) between and read state().engine and bio().gpu; exit; open the Outbreak LAB sandbox, tap 4 sparks at 40,40, 80,40, 40,80 and 80,80 of the region, run labRun(30) and read lab(), lab().labCpu and state().engine; exit; read #diag-panel. With gpufault=lab1 Outbreak runs first, so each LAB's guard meets a fault."
	"expected-result": "PASS when the engine is GPU without a fault and CPU with each fault on both LABS, the LABS step on the CPU (bio().gpu false, labCpu true) except with labgpu alone, no 2 readings 2 steps apart are 90 % or more equal, #diag-panel names a GPU texture that stayed stale with a fault, Outbreak advanced 30 days with I plus R above 5, and no page error occurs. FAIL otherwise."
}
criteria: "GRN-AC-56": {
	"owner-ref": "GRN-REQ-57", "source-refs": ["GRN-REQ-57", "GRN-IN-106"], condition: "Fresh context; page ?test&lang=en loaded; window.__granulaTest present."
	inputs: ["SCENARIO Threshold", "MODEL rock-paper-scissors: plate", "SCENARIO One spark"]
	action:            "Open Threshold with bet 1; read #lab-speed and click it, 5 times; open the plate, Watch; count the steps in 3 s; click Speed twice (x4) and count the steps in 3 s; click Speed 3 times; read #lab-speed; open One spark with bet 0 and look for #lab-speed."
	"expected-result": "PASS when the 5 readings are Speed ×1, ×2, ×4, ×¼, ×½, the plate makes 3 to 9 steps in 3 s at x1 and at least 3 times as many at x4, Speed reads ×1 again, and One spark has no #lab-speed. FAIL otherwise."
}
criteria: "GRN-AC-57": {
	"owner-ref": "GRN-REQ-56", "source-refs": ["GRN-REQ-56", "GRN-REQ-51", "GRN-REQ-52", "GRN-REQ-53", "GRN-IN-103", "GRN-IN-104", "GRN-IN-105", "GRN-IN-107", "GRN-IN-108"], condition: "Fresh context; page ?test&lang=en loaded at 640 by 480; window.__granulaTest present."
	inputs: ["the 4 Colonies MODELS", "Eden and DLA run to their end with bioRun", "the plate run 300 steps", "Act early run without distancing", "Threshold at the fitted zoom"]
	action:            "Open each Colonies MODEL, open its Rules and read #lab-card; run Eden with bioRun(20) until bio-done and read bio() and the card; run DLA with bioRun(1) until bio-done and read the card; run the plate with bioRun(300) and read the card; Again, Stop, count drawn pixels of #bio-icons, zoom in 14 wheel steps at the centre and count again, count the icons in #lab-stat; play Act early with Run and labRun(3000) and read the card; open Threshold and read the luminance range of a 24 px screenshot around HOUSEHOLD (30,30)."
	"expected-result": "PASS when the Rules of each MODEL have What it is., What to do., Colours., What you will see. and Where it is real.; Eden ends with 90 to 97 % of the dish and the card reads The colony covers N %; DLA ends and its card reads reached the edge of the dish; the plate ends at step 300 and names red snake, blue hare and yellow mongoose alive; #bio-icons has 0 drawn pixels at the fit and more than 500 zoomed, with 3 icons in the top bar; the Act early card reads Distancing was never used, its meter ticks read 96, 90 and 50 and it reads What to do next. Press Replay and switch Distancing on on the first day.; and the Threshold crop spans more than 40 levels of luminance (grid lines). FAIL otherwise."
}
criteria: "GRN-AC-58": {
	"owner-ref": "GRN-REQ-58", "source-refs": ["GRN-REQ-58", "GRN-IN-40", "GRN-IN-109", "GRN-IN-123", "GRN-IN-124", "GRN-IN-126"], condition: "Fresh context; page ?test&lang=en loaded at 640 by 480; window.__granulaTest present; gm() reads the game LAB and gmCellToClient(x, y) maps a MODEL CELL (row 0 on top) to the page."
	inputs: ["Labs menu items wf1, wf2 and wf-sandbox", "mouse drags over MODEL CELLS (79,64), (64,64), (64,79) and (79,63), (63,63), (63,79)", "Hold the river burn taps at (b(y) - 8, y) for y = 5, 16, 27, 38, 49, 60, 71, 82, where b(y) = 52 + round(3 sin(y / 9)) is the first CELL east of the river", "Air drop taps at (b(91) - 3, 91) and (30,30)", "gmRun to step 15, gmRun(25) four times and gmRun(5000)"]
	action:            "Open Firebreaks from the Labs menu, read the card and its Rules, Start; drag both paths; read gm(), #lab-dock and #lab-legend; Run, wait 1.2 s, read gm() and the dock; gmRun(5000); read gm() and the card; Debrief and read it; Replay, Run, gmRun(5000) and read gm(). Open Hold the river, read the card and its Rules, Start, read gm(); tap the 8 burns, read gm() and the dock; choose Air drop, tap the gap, read gm() and the dock, tap (30,30), read gm(), read the drawn pixels of #bio-icons and #lab-legend; Run, wait 1 s, read gm() and the dock tools; gmRun to step 15, read gm() and #lab-stat; gmRun(5000), read gm() and the card; Debrief and read it; Replay, Run, gmRun(5000), read gm(). Open the Wildfire Sandbox, read the dock tools, gmRun(3000), read gm(); gmRun(25) four times reading gm().season and snow."
	"expected-result": "PASS when each start card has Goal. and Rules, and the Rules have What it is., The model., What to do., The end., Stars., Tools. and Colours.; before Run the region is 80 CELLS wide and not running; the drags use 64 breaks and the dock reads Firebreak · 6; the legend has green forest, dry forest, firebreak and town and no river; after Run the step grows and no Firebreak tool is offered; the season ends with 100 % of the town, 3 stars and a card that reads 100 % of the town survived and Excellent: 3 stars; the debrief has Why., In real life. with a source link and You did it or How to do better.; the replay with no break keeps less than 100 % of the town; Hold the river waits at step 0 for Run, the 8 taps use 8 burns and the dock reads Controlled burn · 0; the Air drop call queues 1 drop, sets planeReady to 60, the dock reads Air drop · in 60, a second call is refused and a dashed square is drawn; the legend has river and no firebreak; after Run the step grows and Controlled burn and Air drop are still offered; at step 15 no drop is queued, at least 81 CELLS are wet and #lab-stat starts with Summer, dry, wind → 3 or 4 and shows the share burned beyond the river; the run ends at step 120 with at most 1 % burned beyond the river, 3 stars and a card that reads of the forest beyond the river burned and Burns used: 8 of 8; the replay with no action burns at least 40 % with 0 stars; the Sandbox offers ignite, break, burn, suppress and plane, shows no card, still plays after 3 000 steps, and 4 runs of 25 steps pass 4 seasons with snow in winter only. FAIL otherwise."
}
criteria: "GRN-AC-59": {
	"owner-ref": "GRN-REQ-58", "source-refs": ["GRN-REQ-58", "GRN-IN-40", "GRN-IN-109"], condition: "Fresh context; page ?test&lang=en loaded at 640 by 480; window.__granulaTest present."
	inputs: ["Labs menu items bo1, bo2 and bo-sandbox", "taps at MODEL CELLS (24,24), (10,10)", "taps at the 9 CELLS (12|24|36, 12|24|36)", "gmRun(5000)"]
	action:            "Open Shed load, read the card and its Rules, Start, bet, Stop, tap 2 CELLS, read gm() and the dock, Resume, gmRun(5000), read gm(), Debrief and read it. Open Spare capacity, Start, bet, tap the 9 CELLS, read gm(), the dock and the drawn pixels of #bio-icons; Run, gmRun(5000), read gm(); Replay, Run, gmRun(5000), read gm(). Open the Blackout Sandbox and read the dock tools."
	"expected-result": "PASS when the start card has Goal. and Rules, and the Rules have What it is., The model., What to do., The end., Stars., Tools. and Colours.; Shed load runs at once on a 48-node-wide region, 2 taps use 2 sheds, shed load above 0 and the dock reads Shed load · 18; it ends after 1 500 units of load; the debrief has Why., In real life. with a source link and You did it or How to do better.; Spare capacity takes 9 relief nodes before Run, the dock reads Relief · 0 and the relief rings draw more than 100 pixels; with the 3 by 3 grid the largest cascade is 1 500 or less with 3 stars; the replay with no relief node has a largest cascade of 3 800 or more and 0 stars; the Sandbox offers drop, shed and relief. FAIL otherwise."
}
criteria: "GRN-AC-60": {
	"owner-ref": "GRN-REQ-58", "source-refs": ["GRN-REQ-58", "GRN-IN-40", "GRN-IN-109", "GRN-IN-116", "GRN-IN-117", "GRN-IN-118"], condition: "Fresh context; page ?test&lang=en loaded at 640 by 480; window.__granulaTest present."
	inputs: ["Labs menu items sw1, sw2 and sw-sandbox", "taps placing 13 beacons on MODEL CELLS (1,9) S, (1,14) S, (1,17) E, (6,17) E, (11,17) E, (16,17) E, (18,17) N, (18,16) E, (23,16) E, (28,16) E, (33,16) E, (34,16) N, (34,11) N (one tap east, each further tap turns it)", "taps placing (18,9) W and (13,9) S in Cover", "#gm-moves", "gmRun(5000)"]
	action:            "Open Deliver, read the card and its Rules, Start, Run, gmRun(5000), read gm(); Replay, tap the 13 beacons, read gm(), #lab-dock and the drawn pixels of #bio-icons; Run, gmRun(5000), read gm(); Debrief and read it. Open Cover, Start, Run, gmRun(5000), read gm(); Replay, tap the 2 beacons, Run, gmRun(5000), read gm(). Open the Swarm Sandbox, read the dock tools, gm() and #gm-moves; click #gm-moves, read them; click it 4 more times and read gm()."
	"expected-result": "PASS when the start card has Goal. and Rules, and the Rules have What it is., The model., What to do., The end., Stars., Tools. and Colours.; with no beacons at most 20 robots arrive and the result has 0 stars; the taps set 13 beacons, used 13 and the dock reads Beacons · 27, with arrows drawn; the chain delivers 300 robots, loses none, scores 13 and earns 3 stars; the debrief has Why., In real life. with a source link and You did it or How to do better.; Cover with no beacons misses 90 % within 180 steps with 0 stars, and the 2 beacons reach 90 % by step 180 scoring 2 with 3 stars; the Sandbox offers beacon, wall and hazard, starts at 5 moves and the button reads Beacon: 5 moves, one click gives 8 moves, and the cycle returns to 5. FAIL otherwise."
}
criteria: "GRN-AC-61": {
	"owner-ref": "GRN-REQ-59", "source-refs": ["GRN-REQ-59", "GRN-REQ-17", "GRN-IN-110", "GRN-IN-111", "GRN-IN-112", "GRN-IN-113", "GRN-IN-114", "GRN-IN-115", "GRN-IN-116", "GRN-IN-117"], condition: "Fresh context; page ?test&lang=en loaded at 640 by 480; window.__granulaTest present; gm() reads the game LAB with its ring CELL mark."
	inputs: ["the Labs menu", "Swarm Deliver", "a drag over MODEL CELLS (1,9), (1,17), (18,17), then a drag from (1,12) over (1,17) to (10,17)", "a drag over (5,17), (18,17), (18,16), (34,16), (34,9)", "Ctrl held during a mouse drag of 120 px on the SANDBOX field zoomed 4 wheel steps"]
	action:            "Open the Labs menu and read the item names and headers; open Swarm Deliver, Start, Run, wait 0.6 s; click #lab-rules, read gm() twice 1.2 s apart and the card; click #lab-rules, wait 1.2 s and read gm(); Reset, drag the first path and read gm(); drag from the beacon at (1,12) and read gm(). Open Swarm Deliver again, Start, read gm() and look for a bet option, drag the last path, Run, gmRun(5000), read gm() and the card; Debrief and read it. Exit; empty the field, zoom in, read state() and gridSum(), Ctrl-drag, read them again."
	"expected-result": "PASS when the menu has 18 items, each named Outbreak:, Colonies:, Blackout:, Swarm: or Wildfire: before the item, among them Swarm: Deliver and Outbreak: Sandbox, and no group header; the bar link reads Rules, the step does not move while the Rules are open, the card reads Swarm · Rules and Tools., and after closing the step grows and no card is open; the first drag sets 25 beacons and the erase drag leaves 10 and gives 15 back to the budget; Start goes straight to play with no bet option; the result is below 3 stars with a ring CELL, reads What to do next. The source has no beacon, has 3 meter ticks and no bet; the debrief reads How to do better. The source has no beacon and has no Your bet.; Ctrl-drag raises camX and leaves gridSum unchanged. FAIL otherwise."
}
criteria: "GRN-VAL-AC01": {
	"owner-ref": "GRN-NEED-01", "source-refs": ["GRN-NEED-01"], method: "DEMONSTRATION"
	condition:           "The OWNER on one phone and one desktop at https://HOSTNAME (project.cue configurationValues)."
	inputs: ["every control of GRN-REQ-02, GRN-REQ-09 to GRN-REQ-26, GRN-REQ-29, GRN-REQ-30, GRN-REQ-40 to GRN-REQ-47 and GRN-REQ-48 to GRN-REQ-53"]
	action:              "The OWNER drops GRAINS, uses every control, plays each SCENARIO of the Outbreak LAB and watches each MODEL of the Colonies LAB."
	"expected-result":   "PASS when the OWNER reports PASS; FAIL with the failing step otherwise."
	"evidence-required": "The OWNER's report recorded as a #CHECK_RESULT in docs/records/validations.cue."
}

let C = "docs/contracts/product-contract.txt 0.0.13"
let REQ_O1 = ["01", "02", "03", "05", "06", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "26", "27", "28", "29", "30", "31"]
let REQ_O2 = ["04", "21", "22", "23", "24", "25"]
let REQ_O4 = ["40", "41", "42", "43", "44", "45", "46", "47"]
// Release 1.5.0 criteria: field size and occupied share (simulation), Colonies LAB (labs); runs recorded in checks.cue
let REQ_15_O1 = ["48", "49", "54"]
let REQ_15_O4 = ["50", "51", "52", "53", "55", "56", "57", "58", "59", "60", "61"]
// Run-3: every driver criterion on candidate fd27678 (product revision 0.0.5). Run-5: the criteria of RUN5 on patch 1.3.1 candidate e7924a7
// (checks.cue run-5; run-4 on 5f3376b predates the WebKit fix); the other criteria keep their run-3 checks, since 1.3.1 changes none of the code they exercise.
let RUN5 = ["01", "02", "04", "05", "06", "09", "10", "11", "13", "14", "15", "18", "19", "21", "22", "26", "27", "28", "31"]
// Run-7: the release criteria on the merged candidate c9c8d93 (release 1.4.0+1.5.0 with patch 1.3.1, GPU and ?cpu; GRN-LR-25).
// Run-8: the release criteria on 01de3bb (release with main 692690c, the LAB guard and the final 1.3.1 top bar; GRN-LR-26, GRN-LR-27).
let RUN8 = ["28", "29", "30", "31", "48", "49", "54"]
// Run-9 (TH-2): the criteria of RUN9 on patch 1.3.2 code commit bb4fb00, merged into the release (checks.cue run-9).
let RUN9 = ["16", "17", "18", "26"]
// Run-11 (TH-2): the criteria of RUN11 on patch 1.3.3 code commit d509464, merged into the release (checks.cue run-11).
let RUN11 = ["02", "04", "10", "20", "22", "25", "31"]
// Run-12 (TH-1): every driver criterion on the merged release candidate 2df7011 (checks.cue run-12); AC-07 and AC-08 keep their deploy checks.
let RUN12 = [for n in list.Concat([REQ_O1, REQ_O2, REQ_15_O1]) if n != "07" && n != "08" {n}]
// Run-16 (TH-1): the LAB criteria (REQ_O4, REQ_15_O4) and GRN-AC-54 on the game LABS candidate f0be370 (checks.cue run-16, GRN-LR-33); GRN-ACC-04 reads run-16.
// Run-14 (TH-1): every driver criterion on the Labs clarity candidate 39ac041 (checks.cue run-14, GRN-LR-32); AC-07 and AC-08 keep their deploy checks.
let RUN14 = [for n in list.Concat([REQ_O1, REQ_O2, REQ_15_O1]) if n != "07" && n != "08" {n}]
// Run-18 (TH-1): the LAB criteria, GRN-AC-17 and GRN-AC-30 on the Labs feedback candidate 379af9b (checks.cue run-18, GRN-LR-34); GRN-ACC-04 reads run-18.
let RUN18 = ["17", "30"]
let RUN = {for n in list.Concat([REQ_O1, REQ_O2, REQ_15_O1]) {"\(n)": [if list.Contains(RUN18, n) {"run-18"}, if list.Contains(RUN14, n) {"run-14"}, if list.Contains(RUN12, n) {"run-12"}, if list.Contains(RUN11, n) {"run-11"}, if list.Contains(RUN9, n) {"run-9"}, if list.Contains(RUN8, n) {"run-8"}, if list.Contains(RUN5, n) {"run-5"}, "run-3"][0]}}

acceptanceIndex: [string]: #ACCEPTANCE_INDEX & {
	"contract-ref":  C
	"scope-ref":     "GRN-SCOPE-ACCEPTANCE"
	"acceptance-refs": []
	"activation-conditions": ["VALIDATION GRN-VAL-AC01 by the OWNER"]
	"candidate-ref":         *"qobeat/granula.alxevt.com@39ac0418fdfabc2a40d094ceba60b2673df28372" | string
}
acceptanceIndex: "GRN-ACC-01": {
	"capability-ref": "simulation"
	"check-refs": [for n in list.Concat([REQ_O1, REQ_15_O1]) {"GRN-AC-\(n)/\(RUN[n])"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue, run-14 on 39ac041 (Labs clarity on release 1.4.0+1.5.0); VALIDATION GRN-VAL-AC01/run-2 PASS on 1.3.1, not yet run on this release."
	"criteria-refs": list.Concat([[for n in list.Concat([REQ_O1, REQ_15_O1]) {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-02": {
	"capability-ref": "game-layer"
	"check-refs": [for n in REQ_O2 {"GRN-AC-\(n)/\(RUN[n])"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue, run-14 on 39ac041 (Labs clarity on release 1.4.0+1.5.0); VALIDATION GRN-VAL-AC01/run-2 PASS on 1.3.1, not yet run on this release."
	"criteria-refs": list.Concat([[for n in REQ_O2 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-03": {
	"capability-ref": "delivery"
	"check-refs": ["GRN-AC-07/run-1", "GRN-AC-08/run-12"]
	readiness:          "NOT-READY"
	"readiness-basis":  "GRN-AC-07 PASS on main 28a740f (run-1); GRN-AC-08 PASS on main e7416d1, release 1.4.0+1.5.0 (run-12); VALIDATION GRN-VAL-AC01 not run by the OWNER."
	"criteria-refs": [{"criterion-ref": "GRN-AC-07", "check-scope": "VERIFICATION"}, {"criterion-ref": "GRN-AC-08", "check-scope": "VERIFICATION"}]
}
acceptanceIndex: "GRN-ACC-04": {
	"capability-ref": "labs"
	"candidate-ref":  "qobeat/granula.alxevt.com@379af9bbc37577b279f9ad156902659d5e418865"
	"check-refs": [for n in list.Concat([REQ_O4, REQ_15_O4]) {"GRN-AC-\(n)/run-18"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue, run-18 on 379af9b (the OWNER feedback round on staging: Rules, results without a bet, Swarm beacon headings, Outbreak Sandbox pause and quarantine, Wildfire weather and air drops); staging build 28b9795 success; in production via PR #19, main 4e6b3cf, Workers Builds granula success 2026-12-02T11:47:09Z after the OWNER OK at 11:44:37Z; VALIDATION GRN-VAL-AC01 of the LABS not recorded."
	"criteria-refs": list.Concat([[for n in list.Concat([REQ_O4, REQ_15_O4]) {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}

criteria: "GRN-AC-31": {
	"owner-ref": "GRN-REQ-31", "source-refs": ["GRN-REQ-31", "GRN-IN-80", "GRN-IN-81", "GRN-IN-83", "GRN-IN-100"]
	inputs: ["?test&diag with nothing, ?gpufault=init0, init1, run0, run1 (the simulation's writes into texture 0 or 1 are lost from the start or after the self-test) and ?cpu", "Presets > Empty field", "drop menu chip 64", "a tap at the centre, then a tap 40 px right", "?test&diag with nothing under BTW 4 and Manna, and ?gpufault=state0, state1 (only the GRID writes into texture 0 or 1 are lost after the self-test, the odometer still counts)", "Presets > 262 144 GRAINS in the centre"]
	action:            "For each of the first queries: empty the field, set 64, tap the centre and let it settle; read gridSum; tap 40 px right; wait until no CELL is unstable and the total equals gridSum; read gridSum, the total and the ?diag panel. For each of the last queries: apply the 262 144 preset, wait 12 s, read the unstable CELLS, wait 4 s, read them again with gridSum, the total and the panel."
	"expected-result": "PASS when the second tap adds exactly 64 to gridSum and the total equals gridSum, the panel names the renderer and the self-test result, the engine is GPU without a query and CPU with each fault and with ?cpu; the 262 144 preset keeps gridSum and the total at 262 144 and its unstable count changes between the reads, on the GPU without a query and on the CPU with state0 and state1; and no page error occurs. FAIL otherwise."
}
