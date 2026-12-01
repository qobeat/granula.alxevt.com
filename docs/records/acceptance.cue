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
	"owner-ref": "GRN-REQ-02", "source-refs": ["GRN-REQ-02", "GRN-IN-19", "GRN-IN-64", "GRN-IN-65", "GRN-IN-71"]
	inputs: ["Presets > Empty field", "drop menu chip 64", "a click on the CELL 1 from the left edge at mid height", "the Rule, Presets, Material and drop menus and the game panel, each opened in turn"]
	action:            "Click the GRID centre once; read state() and gridSum(); settle; read gridSum() and the HUD GRAIN text. Click the edge CELL; settle; read gridSum() and state().totalGrains. With each menu or panel open, click the centre; read whether it is still open and gridSum()."
	"expected-result": "PASS when after the centre click gridSum is 64 and the HUD total is 64, after settling gridSum is still 64 and the HUD reads 64 grains; after the edge click settles gridSum is below 128 and totalGrains equals it; each click with a menu or panel open closes it and leaves gridSum unchanged. FAIL otherwise."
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
	action:            "Open the Rule menu; read the data-id order and the description of each item. Click each item in turn, opening the Rule menu before each click; read state().ruleId and the dock label."
	"expected-result": "PASS when the items are ids 2, 3, 0, 1 with descriptions starting Cell capacity: 1 grain, Cell capacity: 1 grain, Cell capacity: 3 grains, Cell capacity: 5 grains, each click sets ruleId to the item and the 4 labels differ. FAIL otherwise."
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
	"owner-ref": "GRN-REQ-15", "source-refs": ["GRN-REQ-15", "GRN-IN-50", "GRN-IN-77", "GRN-IN-84"]
	inputs: ["HUD reset button", "3 clicks on the GRID", "HUD counter", "drop button", "menu Reset"]
	action:            "Reset; click the GRID 3 times; read the HUD; reset from the HUD; click once; click the counter and read the menu state; click the drop button; click the menu Reset."
	"expected-result": "PASS when the HUD reads Drops: 3 with Tap 3, the HUD reset gives Drops: 0 with no menu open, the counter click opens no menu, the drop button opens the drop menu and the menu Reset gives tap 0. FAIL otherwise."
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
	"owner-ref": "GRN-REQ-19", "source-refs": ["GRN-REQ-19", "GRN-IN-50", "GRN-IN-77"]
	inputs: ["Material menu items 1, 2, 3, 4, 0", "palette button of the dock", "C key 5 times"]
	action:            "Choose each palette in the menu from the palette button, reading paletteId, the button label and the colours of the button swatches; press C; press C 4 more times."
	"expected-result": "PASS when each item sets paletteId with the button label equal to its name, the 5 names differ, the button swatches equal dots[1..3] of the palette, C gives 1 and 4 more C give 0. FAIL otherwise."
}
criteria: "GRN-AC-20": {
	"owner-ref": "GRN-REQ-20"
	"source-refs": ["GRN-REQ-20", "GRN-IN-98"]
	inputs: ["a fresh page load, read 1 s after the test hook appears", "Presets center65k, center262k, center1m, identity, random3, clear"]
	action:            "Load the page, read gridSum, unstable CELLS and state(); then apply each preset and read gridSum in the same task; read state()."
	"expected-result": "PASS when the fresh page has gridSum 0, totalGrains 0 and no unstable CELL, and for each preset totalGrains equals gridSum, and gridSum is 65536, 262144, 1048576, above 0 under BTW 4, between 524288 and 786432, and 0 respectively. FAIL otherwise."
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
	action:            "Click chip 64; start BLITZ and hold its timer 10 min away; read rule, zoom and label; click chip 16; click once reading totalGrains; click 12 more; end the timer; read game(), dropAmount and label; start again holding the timer, stop; read dropAmount."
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
	"owner-ref": "GRN-REQ-27", "source-refs": ["GRN-REQ-27", "GRN-IN-26", "GRN-IN-77"]
	inputs: ["the 15 controls: btn-rule, btn-material, btn-drop, btn-preset, zoom-in-btn, zoom-out-btn, mode-toggle-btn, recenter-btn, lang-toggle-btn, sound-toggle-btn, reset-view-btn, drops-hud-pill, reset-drops-btn, game-hud-pill, grain-count", "mouse hover on the drop button"]
	action:            "Read data-tip, data-tip-code and title of each control; hover the drop button and read #tip-balloon; move the mouse away."
	"expected-result": "PASS when each control has a hint of at least 15 characters, no native title, and a code list of GRN-AC-NN ids; the balloon shows and ends with Test: GRN-AC-11, and hides after the mouse leaves. FAIL otherwise."
}
criteria: "GRN-AC-28": {
	"owner-ref": "GRN-REQ-28", "source-refs": ["GRN-REQ-28", "GRN-IN-27", "GRN-IN-50", "GRN-IN-76", "GRN-IN-77", "GRN-IN-84"]
	inputs: ["viewports 640x480, 390x844 and 1280x800"]
	action:            "At each viewport read the children of .hud-top, the bounds of its bar, the dock buttons with their order and tops, and whether .quick-bar exists."
	"expected-result": "PASS when .hud-top has 1 child holding #grain-count, #zoom-readout, #cell-inspector, #drops-hud-pill and #game-hud-pill, centred within 2 px, inside the viewport and with no content wider than the bar; the dock holds #btn-rule, #btn-preset, #btn-drop and #btn-material in that order on one line; and no .quick-bar, .quick-chip or #btn-schema-toggle is on the page. FAIL otherwise."
}
criteria: "GRN-AC-31": {
	"owner-ref": "GRN-REQ-31", "source-refs": ["GRN-REQ-31", "GRN-IN-80", "GRN-IN-81", "GRN-IN-83", "GRN-IN-100"]
	inputs: ["?test&diag with nothing, ?gpufault=init0, init1, run0, run1 (the simulation's writes into texture 0 or 1 are lost from the start or after the self-test) and ?cpu", "Presets > Empty field", "drop menu chip 64", "a tap at the centre, then a tap 40 px right", "?test&diag with nothing under BTW 4 and Manna, and ?gpufault=state0, state1 (only the GRID writes into texture 0 or 1 are lost after the self-test, the odometer still counts)", "Presets > 262 144 GRAINS in the centre"]
	action:            "For each of the first queries: empty the field, set 64, tap the centre and let it settle; read gridSum; tap 40 px right; wait until no CELL is unstable and the total equals gridSum; read gridSum, the total and the ?diag panel. For each of the last queries: apply the 262 144 preset, wait 12 s, read the unstable CELLS, wait 4 s, read them again with gridSum, the total and the panel."
	"expected-result": "PASS when the second tap adds exactly 64 to gridSum and the total equals gridSum, the panel names the renderer and the self-test result, the engine is GPU without a query and CPU with each fault and with ?cpu; the 262 144 preset keeps gridSum and the total at 262 144 and its unstable count changes between the reads, on the GPU without a query and on the CPU with state0 and state1; and no page error occurs. FAIL otherwise."
}
criteria: "GRN-VAL-AC01": {
	"owner-ref": "GRN-NEED-01", "source-refs": ["GRN-NEED-01"], method: "DEMONSTRATION"
	condition:           "The OWNER on one phone and one desktop at https://HOSTNAME (project.cue configurationValues)."
	inputs: ["every control of GRN-REQ-02 and GRN-REQ-09 to GRN-REQ-26"]
	action:              "The OWNER drops GRAINS and uses every control."
	"expected-result":   "PASS when the OWNER reports PASS; FAIL with the failing step otherwise."
	"evidence-required": "The OWNER's report recorded as a #CHECK_RESULT in docs/records/validations.cue."
}

let C = "docs/contracts/product-contract.txt 0.0.6"
let REQ_O1 = ["01", "02", "03", "05", "06", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "26", "27", "28", "31"]
let REQ_O2 = ["04", "21", "22", "23", "24", "25"]
// Run-3: every driver criterion on candidate fd27678 (product revision 0.0.5). Run-5: the criteria of RUN5 on patch 1.3.1 candidate e7924a7
// (checks.cue run-5; run-4 on 5f3376b predates the WebKit fix); the other criteria keep their run-3 checks, since 1.3.1 changes none of the code they exercise.
let RUN5 = ["01", "02", "04", "05", "06", "09", "10", "11", "13", "14", "15", "18", "19", "21", "22", "26", "27", "28", "31"]
// Run-9: the criteria of RUN9 on patch 1.3.2 (checks.cue run-9) replace their earlier checks.
let RUN9 = ["16", "17", "18", "26"]
// Run-11: the criteria of RUN11 on patch 1.3.3 (checks.cue run-11) replace their earlier checks.
let RUN11 = ["02", "04", "10", "20", "22", "25", "31"]
let RUN = {for n in list.Concat([REQ_O1, REQ_O2]) {"\(n)": [if list.Contains(RUN11, n) {"run-11"}, if list.Contains(RUN9, n) {"run-9"}, if list.Contains(RUN5, n) {"run-5"}, "run-3"][0]}}

acceptanceIndex: [string]: #ACCEPTANCE_INDEX & {
	"contract-ref":  C
	"scope-ref":     "GRN-SCOPE-ACCEPTANCE"
	"acceptance-refs": []
	"activation-conditions": ["VALIDATION GRN-VAL-AC01 by the OWNER"]
	"candidate-ref":         "qobeat/granula.alxevt.com@d5094647b8feb39ba83bcd3d7e1f0f13b5e21815"
}
acceptanceIndex: "GRN-ACC-01": {
	"capability-ref": "simulation"
	"check-refs": [for n in REQ_O1 {"GRN-AC-\(n)/\(RUN[n])"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue, run-11 on d509464 and 450dcdc, run-9 on bb4fb00, run-5 on e7924a7 and d0a3ee5, run-3 on fd27678; VALIDATION GRN-VAL-AC01/run-2 PASS on 1.3.1, not yet run on 1.3.3."
	"criteria-refs": list.Concat([[for n in REQ_O1 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-02": {
	"capability-ref": "game-layer"
	"check-refs": [for n in REQ_O2 {"GRN-AC-\(n)/\(RUN[n])"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs PASS in checks.cue, run-11 on d509464 and 450dcdc, run-9 on bb4fb00, run-5 on e7924a7 and d0a3ee5, run-3 on fd27678; VALIDATION GRN-VAL-AC01/run-2 PASS on 1.3.1, not yet run on 1.3.3."
	"criteria-refs": list.Concat([[for n in REQ_O2 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-03": {
	"capability-ref": "delivery"
	"check-refs": ["GRN-AC-07/run-1", "GRN-AC-08/run-5"]
	readiness:          "NOT-READY"
	"readiness-basis":  "GRN-AC-07 PASS on main 28a740f (run-1); GRN-AC-08 PASS on main 692690c, patch 1.3.1 (run-5); VALIDATION GRN-VAL-AC01 not run by the OWNER."
	"criteria-refs": [{"criterion-ref": "GRN-AC-07", "check-scope": "VERIFICATION"}, {"criterion-ref": "GRN-AC-08", "check-scope": "VERIFICATION"}]
}
