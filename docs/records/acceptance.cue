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
	inputs: ["Presets > Empty field", "quick chip 64", "simulation paused with the Play button"]
	action:            "Pause; click the GRID centre once; read state() and gridSum(); settle; read gridSum() and the HUD GRAIN text."
	"expected-result": "PASS when after the click playing is true, gridSum is 64, HUD total is 64, after settling gridSum is still 64 and the HUD reads 64 grains. FAIL otherwise."
}
criteria: "GRN-AC-03": {
	"owner-ref": "GRN-REQ-03", "source-refs": ["GRN-REQ-03", "GRN-IN-08", "GRN-IN-09"], "statement-form": "SCALAR", method: "ANALYSIS"
	inputs: ["__granulaTest.palettes(): tier colours dots[0..3] and toppling colours hot[0..2] of the 5 PALETTES"]
	action:            "Compute the WCAG relative luminance of each tier, the sRGB Euclidean distance of each hot colour to each tier, and count tier-3 colours with a channel below 225."
	"expected-result": "PASS when each PALETTE rises strictly from tier 0 to 3, tier 0 is below 0.05, every distance is at least 60 and the count is at least 3. FAIL otherwise."
	scale:             "luminance 0..1; sRGB distance 0..441; count of PALETTES"
	meter:             "The computation of the action on palettes()."
	goal:              "5 of 5 PALETTES rising; minimum distance at least 60; at least 3 PALETTES with a non-white tier 3."
}
criteria: "GRN-AC-04": {
	"owner-ref": "GRN-REQ-04", "source-refs": ["GRN-REQ-04", "GRN-IN-10"]
	inputs: ["Presets > Empty field", "quick chip 128", "then quick chip 1 and 6 rapid clicks 4 px apart"]
	action:            "Click the centre with 128; wait for the .aval-pop element and an XP rise; read game(). Clear, choose 1, click 6 times as fast as possible and read XP before and after."
	"expected-result": "PASS when an AVALANCHE pop shows, bestAvalanche exceeds 32, XP rose by at least 2, and the 6 clicks gave at most ceil(seconds/0.7)+1 XP. FAIL otherwise."
}
criteria: "GRN-AC-05": {
	"owner-ref": "GRN-REQ-05", "source-refs": ["GRN-REQ-05"], "statement-form": "CONSTRAINT"
	condition: "Fresh contexts at viewports 1280x800 and 390x844 with ?test&lang=en; then contexts where getContext('webgl2') returns null with ?lang=en and ?lang=ru."
	inputs: ["viewports 1280x800 and 390x844", "init script making getContext('webgl2') return null"]
	action:            "Load each viewport; wait 1.5 s; read documentElement.scrollWidth, innerWidth, page errors and the rectangles of every visible .dock, .quick-bar and .rail button. Load each language without WebGL2 and read body text."
	"expected-result": "PASS when scrollWidth does not exceed innerWidth, no button lies outside the viewport, 0 page errors, and the no-WebGL2 notice shows in English and in Russian. FAIL otherwise."
}
criteria: "GRN-AC-06": {
	"owner-ref": "GRN-REQ-06", "source-refs": ["GRN-REQ-06", "GRN-IN-11"]
	inputs: ["?test&lang=en", "Rule, Material, Drop and Presets menus", "game panel tabs Missions, Blitz, Badges", "RU/EN button"]
	action:            "Read visible leaf texts, titles and aria-labels except the RU/EN control in the main view, each open menu and each game tab; click RU/EN and wait for the reload."
	"expected-result": "PASS when html lang is en, no Cyrillic word appears, and after the toggle the URL has lang=ru, html lang is ru and localStorage granula_lang is ru. FAIL otherwise."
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
	"owner-ref": "GRN-REQ-10", "source-refs": ["GRN-REQ-10", "GRN-IN-13"]
	inputs: ["Play button", "Space key", "paused badge"]
	action:            "Click Play; click Play; press Space; click the paused badge; click Play and press Space."
	"expected-result": "PASS when playing reads false (badge visible), true (badge hidden), false, true, and true after the last pair. FAIL otherwise."
}
criteria: "GRN-AC-11": {
	"owner-ref": "GRN-REQ-11"
	inputs: ["quick chips 1, 4, 16, 32, 64, 128", "Presets > Empty field before each chip", "G key pressed 6 times"]
	action:            "For each chip: clear, click it, read dropAmount, active chips and dock label, click the centre and read gridSum. Then press G 6 times reading dropAmount."
	"expected-result": "PASS when each chip gives dropAmount N, only that chip active, label +N and gridSum N, and G yields 1, 4, 16, 32, 64, 128. FAIL otherwise."
}
criteria: "GRN-AC-12": {
	"owner-ref": "GRN-REQ-12"
	inputs: ["menu chips 256, 1000, 10000, 65536", "exact input 777, 5000000, 0", "slider value 500", "Presets > Empty field"]
	action:            "Open the drop menu; click each chip; clear the field, type each input value and leave the field; set the slider; clear and click the centre."
	"expected-result": "PASS when dropAmount follows each chip, 777 shows +777, 5000000 clamps to 1000000, 0 clamps to 1, slider 500 gives 1000 and the tap adds 1000 GRAINS. FAIL otherwise."
}
criteria: "GRN-AC-13": {
	"owner-ref": "GRN-REQ-13"
	inputs: ["drag amount 16 then Off", "mouse drag of 60 px through the centre in 12 steps", "Space pressed during a drag"]
	action:            "Set drag 16; drag; read dropStats.drag. Set drag Off; drag again; read dropStats.drag. Set drag 16; press Space mid-drag; finish the drag; read playing."
	"expected-result": "PASS when the first drag adds at least 5 drag drops, the Off drag adds 0 and playing is false after the paused drag. FAIL otherwise."
}
criteria: "GRN-AC-14": {
	"owner-ref": "GRN-REQ-14"
	inputs: ["Presets > Empty field", "quick chip 1", "hold amount 32 then Off", "mouse held 4 s, then 3 s", "Space pressed 1 s into a 3 s hold"]
	action:            "Set hold 32; hold the centre 4 s; read dropStats.hold and gridSum. Set Off; hold 3 s; read dropStats.hold. Set hold 32; hold 3 s pressing Space after 1 s; read playing."
	"expected-result": "PASS when hold drops are at least 1, gridSum equals 1 + 32 x hold drops, Off adds none and playing is false after the paused hold. FAIL otherwise."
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
	inputs: ["Presets center65k, center262k, center1m, identity, random3, clear, each applied while paused"]
	action:            "Pause; apply the preset and read gridSum in the same task; read state()."
	"expected-result": "PASS when playing is true, totalGrains equals gridSum, and gridSum is 65536, 262144, 1048576, above 0 under BTW 4, between 524288 and 786432, and 0 respectively. FAIL otherwise."
}
criteria: "GRN-AC-21": {
	"owner-ref": "GRN-REQ-21"
	inputs: ["game HUD pill", "tabs blitz, badges, missions", "close button"]
	action:            "Click the pill; click each tab reading its active class and body text; click close; click the pill twice."
	"expected-result": "PASS when the panel opens (aria-hidden false), each tab is active with more than 20 characters of content, close and the second pill click close it. FAIL otherwise."
}
criteria: "GRN-AC-22": {
	"owner-ref": "GRN-REQ-22"
	inputs: ["quick chip 64", "Blitz tab Start", "quick chip 16 during BLITZ", "13 clicks near the centre", "__granulaTest.setBlitzEnd(0)", "Start and Stop"]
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
	inputs: ["Presets > Empty field", "quick chip 1", "zoom + 3 times", "3 clicks on the centre (each tap resumes the simulation, GRN-REQ-02)", "the Play button", "mouse hover on the centre"]
	action:            "Prepare the CELL with the 3 clicks, pause with the Play button, hover the CELL and read the inspector and __granulaTest.cell(256,256)."
	"expected-result": "PASS when the inspector is visible and its text starts with the CELL value followed by grain. FAIL otherwise."
}
criteria: "GRN-VAL-AC01": {
	"owner-ref": "GRN-NEED-01", "source-refs": ["GRN-NEED-01"], method: "DEMONSTRATION"
	condition:           "The OWNER on one phone and one desktop at https://HOSTNAME (project.cue configurationValues)."
	inputs: ["every control of GRN-REQ-02 and GRN-REQ-09 to GRN-REQ-26"]
	action:              "The OWNER drops GRAINS and uses every control."
	"expected-result":   "PASS when the OWNER reports PASS; FAIL with the failing step otherwise."
	"evidence-required": "The OWNER's report recorded as a #CHECK_RESULT in docs/records/validations.cue."
}

let C = "docs/contracts/product-contract.txt 0.0.4"
let REQ_O1 = ["01", "02", "03", "05", "06", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "26"]
let REQ_O2 = ["04", "21", "22", "23", "24", "25"]
// Criteria re-run on candidate 76f470d (run-2) because its code or text changed; the others keep run-1 on fd26d7b.
let RUN2 = ["02", "03", "10", "11", "12", "13", "14", "22", "26"]

acceptanceIndex: [string]: #ACCEPTANCE_INDEX & {
	"contract-ref":  C
	"scope-ref":     "GRN-SCOPE-ACCEPTANCE"
	"acceptance-refs": []
	"activation-conditions": ["VALIDATION GRN-VAL-AC01 by the OWNER"]
	"candidate-ref":         "qobeat/granula.alxevt.com@76f470d5ec6224a508a863cf6ddffe4c2b50fb70"
}
acceptanceIndex: "GRN-ACC-01": {
	"capability-ref": "simulation"
	"check-refs": [for n in REQ_O1 for r in [if list.Contains(RUN2, n) {2}, if !list.Contains(RUN2, n) {1}] {"GRN-AC-\(n)/run-\(r)"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs in checks.cue; public/ of fd26d7b and 76f470d differs only in the run-2 paths; VALIDATION GRN-VAL-AC01 not recorded."
	"criteria-refs": list.Concat([[for n in REQ_O1 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-02": {
	"capability-ref": "game-layer"
	"check-refs": [for n in REQ_O2 for r in [if list.Contains(RUN2, n) {2}, if !list.Contains(RUN2, n) {1}] {"GRN-AC-\(n)/run-\(r)"}]
	readiness:          "NOT-READY"
	"readiness-basis":  "VERIFICATION: check-refs in checks.cue; public/ of fd26d7b and 76f470d differs only in the run-2 paths; VALIDATION GRN-VAL-AC01 not recorded."
	"criteria-refs": list.Concat([[for n in REQ_O2 {"criterion-ref": "GRN-AC-\(n)", "check-scope": "VERIFICATION"}], [{"criterion-ref": "GRN-VAL-AC01", "check-scope": "VERIFICATION-AND-VALIDATION"}]])
}
acceptanceIndex: "GRN-ACC-03": {
	"capability-ref": "delivery"
	"check-refs": ["GRN-AC-07/run-1", "GRN-AC-08/run-1"]
	readiness:          "NOT-READY"
	"readiness-basis":  "GRN-AC-07 and GRN-AC-08 PASS on main 28a740f; VALIDATION GRN-VAL-AC01 not run by the OWNER."
	"criteria-refs": [{"criterion-ref": "GRN-AC-07", "check-scope": "VERIFICATION"}, {"criterion-ref": "GRN-AC-08", "check-scope": "VERIFICATION"}]
}
