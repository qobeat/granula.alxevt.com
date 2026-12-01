package gmdefinitions

import "strings"

// GRN NEED, OBJECTIVES and REQUIREMENTS (gm #NEED, #OBJECTIVE, #REQUIREMENT), the requirement files bound by product-contract.txt SECTION 05.
// statement is PLANGUAGE: Type, Gist and Must for a function; Type, Gist, Scale, Meter, Goal and Fail for a quality.
// criticality is a value of the GRN-CRITICALITY ENUM_DEFINITION below, bound by project-contract.txt CRITICALITY_DOMAIN.

criticalityDomain: #ENUM_DEFINITION & {
	"enum-id": "GRN-CRITICALITY"
	purpose:   "Rank a GRN obligation by the visitor loop it breaks when unmet."
	values: ["HIGH", "MEDIUM", "LOW"]
	meanings: {
		HIGH:   "Unmet, a visitor cannot drop GRAINS, see the sandpile or reach the SITE."
		MEDIUM: "Unmet, one control or game feature misbehaves while the sandpile still works."
		LOW:    "Unmet, presentation or convenience degrades; every control still works."
	}
	"transition-rules": ["A REQUIREMENT revision may change its value; the PO approves the revision."]
	origin:           "COMPLETION"
	source:           "OWNER GRN-IN-19 (\"many controls behaviour broken\"); docs/contracts/project-contract.txt CRITICALITY_DOMAIN"
	"extension-rule": "Add a value only through a PROPOSED revision of this record approved by the PO."
}

need: "GRN-NEED-01": #NEED & {
	"need-id":               "GRN-NEED-01"
	revision:                "0.0.1"
	"project-id":            "GRN"
	"parent-id":             null
	"root-goal-id":          null
	"tier-level":            1
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       "APPROVED"
	criticality:             "HIGH"
	"root-type":             "NEED"
	"scope-type":            "CROSSCUTTING"
	statement:               "Description: The OWNER needs a public, zero-install web page at granula.alxevt.com where a visitor explores the Abelian sandpile: drops GRAINS, watches AVALANCHES, switches RULES, PALETTES and PRESETS, and plays the GAME LAYER on desktop and phone. The page must live in the repository of the same name and deploy from it without manual steps."
	"verification-directive": "Criteria GRN-AC-01 to GRN-AC-26 of docs/records/acceptance.cue."
	"validation-directive":   "Criterion GRN-VAL-AC01: the OWNER opens https://granula.alxevt.com on a phone and a desktop, drops GRAINS and switches every control."
	"root-goal-part":         null
	"goal-rationale":         "One static page keeps the product cheap to host and fast to load."
	"component-name":         "granula-site"
	"lifecycle-record-ref":   "docs/records/lifecycle.cue GRN-LR-02"
}

objectives: [ID=string]: #OBJECTIVE & {
	"objective-id":          ID
	"root-goal-id":          ID
	revision:                "0.0.1"
	"project-id":            "GRN"
	"parent-id":             null
	"tier-level":            1
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       "APPROVED"
	"root-type":             "OBJECTIVE"
	"scope-type":            "CROSSCUTTING"
	"root-goal-part":        null
	"validation-directive":  "Criterion GRN-VAL-AC01."
	"lifecycle-record-ref":  "docs/records/lifecycle.cue GRN-LR-02"
}
objectives: "GRN-O1": {
	criticality:              "HIGH"
	statement:                "Type: Function. Gist: interactive sandpile. Must: Simulate and render the sandpile with DROP, RULE, PALETTE and PRESET controls."
	"verification-directive": "Criteria of GRN-REQ-01 to GRN-REQ-03, GRN-REQ-05, GRN-REQ-06 and GRN-REQ-09 to GRN-REQ-20, GRN-REQ-26."
	"goal-rationale":         "The simulator is the PRODUCT (GRN-NEED-01)."
	"component-name":         "simulator-page"
}
objectives: "GRN-O2": {
	criticality:              "MEDIUM"
	statement:                "Type: Function. Gist: game layer. Must: Offer the GAME LAYER and keep GAME STATE across visits in the same browser."
	"verification-directive": "Criteria of GRN-REQ-04 and GRN-REQ-21 to GRN-REQ-25."
	"goal-rationale":         "Missions and badges invite exploration of every control (GRN-NEED-01)."
	"component-name":         "simulator-page"
}
objectives: "GRN-O3": {
	criticality:              "HIGH"
	statement:                "Type: Function. Gist: hosted from the repository. Must: Serve the SITE at the HOSTNAME and redeploy it on each push to main."
	"verification-directive": "Criteria GRN-AC-07 and GRN-AC-08."
	"goal-rationale":         "The OWNER changes the page only through the repository (GRN-NEED-01)."
	"component-name":         "worker-deployment"
}

let O1 = "Simulate and render the sandpile with DROP, RULE, PALETTE and PRESET controls."
let O2 = "Offer the GAME LAYER and keep GAME STATE across visits in the same browser."
let O3 = "Serve the SITE at the HOSTNAME and redeploy it on each push to main."

requirements: [ID=string]: #REQUIREMENT & {
	"requirement-id":        ID
	criticality:             or(criticalityDomain.values)
	revision:                *"0.0.3" | string
	"project-id":            "GRN"
	"tier-level":            2
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       *"APPROVED" | "PROPOSED"
	"req-type":              *"COMPONENT" | "CROSSCUTTING"
	"root-type":             *"PRODUCT" | "SYSTEM"
	"component-name":        *"simulator-page" | string
	iso:                     *"STD-25010" | string
	"validation-directive":  *"Criterion GRN-VAL-AC01: the OWNER uses this control on a phone and a desktop and reports PASS or the failing step." | string
	"lifecycle-record-ref":  *"docs/records/lifecycle.cue GRN-LR-07" | string
	"verification-directive": *"Run criterion \(strings.Replace(ID, "REQ", "AC", 1)) of docs/records/acceptance.cue in headless Chromium with SwiftShader WebGL2 on public/index.html?test (the __granulaTest hook); record its #CHECK_RESULT with the candidate commit in docs/records/checks.cue." | string
}

// Simulation and drops (GRN-O1)
requirements: "GRN-REQ-01": {
	slug: "sandpile-simulation", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "HIGH"
	statement:                "Type: Function. Gist: simulate. Must: Run the sandpile on a GRID of 512 x 512 CELLS on the GPU with WebGL2 under 4 RULES: BTW 4 (threshold 4, 4 neighbours), hexagonal (threshold 6, 6 neighbours), stochastic Manna (threshold 2) and directed avalanche (threshold 2); a TOPPLE conserves GRAINS away from the GRID edge."
	"goal-rationale":         "The sandpile is the PRODUCT; conservation makes the fractal exact."
	"iso-rationale":          "ISO/IEC 25010 functional correctness of the simulation."
}
requirements: "GRN-REQ-02": {
	slug: "tap-drop", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "HIGH"
	statement:                "Type: Function. Gist: tap drops grains. Must: A tap or click on the GRID adds exactly the DROP AMOUNT to the tapped CELL, updates the HUD GRAIN total, and resumes a paused simulation (OWNER GRN-IN-19)."
	"goal-rationale":         "Dropping GRAINS is the core interaction; a paused tap that only piles GRAINS reads as a broken control."
	"iso-rationale":          "ISO/IEC 25010 functional correctness and operability of the main control."
}
requirements: "GRN-REQ-03": {
	slug: "palette-legibility", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Quality. Gist: legible palettes. Scale: per PALETTE, relative luminance order of tiers 0 to 3, sRGB distance of each toppling colour to each tier colour, count of PALETTES whose tier 3 has a channel below 225. Meter: GRN-AC-03. Goal: 5 PALETTES strictly rising, tier 0 luminance below 0.05, every distance at least 60, at least 3 non-white finals (OWNER GRN-IN-08, GRN-IN-09). Fail: any palette outside Goal."
	"goal-rationale":         "Monotonic lightness keeps the fractal legible; a distinct toppling colour shows where GRAINS are still moving."
	"iso-rationale":          "ISO/IEC 25010 user interface aesthetics and appropriateness recognizability."
}
requirements: "GRN-REQ-05": {
	slug: "device-support", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "HIGH", "req-type": "CROSSCUTTING"
	statement:                "Type: Quality. Gist: desktop and phone. Scale: horizontal page overflow, dock, quick-bar and rail buttons outside the viewport, and uncaught page errors at viewports 1280x800 and 390x844. Meter: GRN-AC-05. Goal: 0 of each; a browser without WebGL2 shows a notice in the UI language. Fail: any."
	"goal-rationale":         "Visitors arrive on phones and desktops."
	"iso-rationale":          "ISO/IEC 25010 compatibility and operability."
}
requirements: "GRN-REQ-06": {
	slug: "bilingual-ui", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM", "req-type": "CROSSCUTTING"
	statement:                "Type: Function. Gist: language. Must: Present every user interface text, title and aria-label in Russian or English, except that the language control names the other language in that language; default from the browser language, switch with the RU/EN control or ?lang=ru|en, remember the choice in localStorage and set html lang (OWNER GRN-IN-11)."
	"goal-rationale":         "The pack ships a Russian UI; the OWNER asked for an English interface."
	"iso-rationale":          "ISO/IEC 25010 learnability and inclusivity."
}
requirements: "GRN-REQ-09": {
	slug: "rule-menu", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: choose rule. Must: The Rule menu lists the 4 RULES; choosing one applies it to the next simulation step and shows its short name on the dock button."
	"goal-rationale":         "Comparing RULES is part of exploring the sandpile."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
}
requirements: "GRN-REQ-10": {
	slug: "play-pause", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "HIGH"
	statement:                "Type: Function. Gist: pause. Must: The Play button, the Space key and the paused badge each toggle the simulation exactly once per press; a paused simulation shows the paused badge (OWNER GRN-IN-13)."
	"goal-rationale":         "Pausing lets a visitor study one state."
	"iso-rationale":          "ISO/IEC 25010 operability and user error protection."
}
requirements: "GRN-REQ-11": {
	slug: "quick-amounts", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "HIGH"
	statement:                "Type: Function. Gist: quick amounts. Must: Each quick chip 1, 4, 16, 32, 64 and 128 sets the DROP AMOUNT, marks only itself active and shows +N on the drop button; the G key cycles the 6 amounts in order."
	"goal-rationale":         "The pack README names quick toggles of the 6 amounts."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-12": {
	slug: "drop-menu-amount", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: exact amount. Must: The drop menu sets the DROP AMOUNT by 10 chips (1 to 65536), an exact number input clamped to 1 to 1 000 000, and a logarithmic slider (position 500 of 1000 gives 1000)."
	"goal-rationale":         "Large single drops grow the classic fractal in one tap."
	"iso-rationale":          "ISO/IEC 25010 functional correctness and user error protection."
}
requirements: "GRN-REQ-13": {
	slug: "drag-pour", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: drag pours. Must: Dragging across the GRID adds the drag amount (Off, 1, 4, 16, 32, 64 or 128) once per newly entered CELL; Off adds nothing."
	"goal-rationale":         "Drawing lines of GRAINS shapes AVALANCHES."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-14": {
	slug: "hold-pour", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: hold pours. Must: Holding a touch longer than 240 ms adds the hold amount (Off, 1, 4, 16, 32, 64 or 128) repeatedly at the held CELL until release; Off adds nothing."
	"goal-rationale":         "A steady pour feeds a growing pile."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-15": {
	slug: "drop-counter", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "LOW"
	statement:                "Type: Function. Gist: drop counter. Must: The HUD counts tap, drag and hold drops; clicking it opens the drop menu; its reset button and the menu Reset zero the counts without opening a menu."
	"goal-rationale":         "The counter shows how the pile was built."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-16": {
	slug: "zoom-controls", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: zoom. Must: The + and - buttons zoom by a factor 1.65 at the view centre, a vertical wheel or pinch zooms at the pointer, zoom stays within 0.55 to 58 and the readout shows it; along an axis on which the GRID fits the viewport, the GRID stays centred (OWNER GRN-IN-12)."
	"goal-rationale":         "Zoom reveals single CELLS of the fractal."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-17": {
	slug: "pan-controls", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: pan. Must: Shift+wheel, a horizontal wheel, Shift-drag, two-finger drag and a drag in pan mode move the camera; in pan mode a tap or drag adds no GRAINS."
	"goal-rationale":         "A zoomed view must reach every part of the GRID."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-18": {
	slug: "recentre", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: recentre. Must: The recentre button, the Overview button (shown once the view moved) and the keys 0 and Home restore zoom 1.05 with the GRID centred (OWNER GRN-IN-12)."
	"goal-rationale":         "A visitor lost in a zoomed view gets back in one action."
	"iso-rationale":          "ISO/IEC 25010 user error protection."
}
requirements: "GRN-REQ-19": {
	slug: "palette-switch", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "LOW"
	statement:                "Type: Function. Gist: choose palette. Must: The Material menu, the schema switch button and the C key select each of the 5 PALETTES; the dock label, the switch name and its position pip follow the selection."
	"goal-rationale":         "The pack README names 5 colour schemas."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
}
requirements: "GRN-REQ-20": {
	slug: "presets", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: start states. Must: The Presets menu resets the GRID to each of 6 PRESETS (65 536, 262 144 or 1 048 576 GRAINS in the centre, the identity element under BTW 4, an empty GRID, a random field of 2 or 3 GRAINS per CELL), sets the HUD total to the GRID sum and resumes the simulation."
	"goal-rationale":         "PRESETS start the classic experiments in one action."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-26": {
	slug: "cell-inspector", "parent-id": "GRN-O1", "root-goal-id": "GRN-O1", "root-goal-part": O1, criticality: "LOW"
	statement:                "Type: Function. Gist: inspect a cell. Must: At zoom 2 or more, hovering a mouse over a CELL shows its GRAIN count and tier name."
	"goal-rationale":         "Reading single CELLS explains the colours."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability."
}

// Game layer (GRN-O2)
requirements: "GRN-REQ-04": {
	slug: "avalanche-xp", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: measured rewards. Must: Measure each AVALANCHE started by a drop as its exact TOPPLE count, show the count at the drop point, award XP of max(0, floor(log2(size+1)) - 3) for it, award at most 1 XP per 700 ms for taps, and award no XP for a drag or hold drop itself (OWNER GRN-IN-10)."
	"goal-rationale":         "Rewards follow AVALANCHES, the phenomenon the page teaches; pouring for a minute must not level a visitor up (OWNER GRN-IN-10)."
	"iso-rationale":          "ISO/IEC 25010 functional appropriateness."
}
requirements: "GRN-REQ-21": {
	slug: "game-panel", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "LOW"
	statement:                "Type: Function. Gist: game panel. Must: The game HUD pill opens and closes the game panel; its close button closes it; the Missions, Blitz and Badges tabs each show their content."
	"goal-rationale":         "The panel is the entry to missions, badges and Blitz."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-22": {
	slug: "avalanche-blitz", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: 30 s Blitz. Must: Start a 30 s Blitz on a near-critical field under BTW 4 at zoom 3.2; each tap adds exactly 1 GRAIN and the dock shows +1 while amount controls defer their choice to the end; score AVALANCHE size times combo; at 30 s or Stop end the Blitz, record the best score and restore the previous DROP AMOUNT."
	"goal-rationale":         "A timed challenge rewards aiming at critical CELLS."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-23": {
	slug: "reset-progress", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "LOW"
	statement:                "Type: Function. Gist: reset progress. Must: Reset progress needs 2 clicks; the second sets XP, drops, missions and badges to their initial values."
	"goal-rationale":         "A visitor may start over without clearing site data."
	"iso-rationale":          "ISO/IEC 25010 user error protection."
}
requirements: "GRN-REQ-24": {
	slug: "sound-toggle", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "LOW"
	statement:                "Type: Function. Gist: sound. Must: The sound button switches the Web Audio synth on and off; sound starts off."
	"goal-rationale":         "Sound is opt-in on a public page."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-25": {
	slug: "game-persistence", "parent-id": "GRN-O2", "root-goal-id": "GRN-O2", "root-goal-part": O2, criticality: "MEDIUM"
	statement:                "Type: Function. Gist: keep progress. Must: Keep GAME STATE in localStorage key granula_gamification_v2 and restore it on reload; when storage throws, the page runs with no page error."
	"goal-rationale":         "Progress across visits motivates return."
	"iso-rationale":          "ISO/IEC 25010 fault tolerance."
}

// Delivery (GRN-O3)
requirements: "GRN-REQ-07": {
	slug: "static-worker-site", "parent-id": "GRN-O3", "root-goal-id": "GRN-O3", "root-goal-part": O3, criticality: "HIGH"
	revision: "0.0.1", "lifecycle-state": "APPROVED", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-02"
	"root-type": "SYSTEM", "component-name": "static-asset-set", iso: "STD-25010"
	statement:                    "Type: Function. Gist: hosting. Must: Serve public/ as static assets of the WORKER at https://HOSTNAME with HTTP 200 for / and the security headers of public/_headers; the page loads no third-party RESOURCE."
	"verification-directive":     "Run criterion GRN-AC-07 against the HOSTNAME; record a #CHECK_RESULT."
	"validation-directive":       "Criterion GRN-VAL-AC01."
	"goal-rationale":             "Static assets need no server code (system-contract.txt GRN-ADR-01)."
	"iso-rationale":              "ISO/IEC 25010 security: confidentiality and integrity through the headers."
	"design-pattern":             "AZ-DESPAT:static-content-hosting"
	"design-pattern-rationale":   "The edge serves files directly; trade-off: no server-side logic, which no REQUIREMENT needs; alternative: a Worker script (rejected in GRN-ADR-01)."
}
requirements: "GRN-REQ-08": {
	slug: "push-to-deploy", "parent-id": "GRN-O3", "root-goal-id": "GRN-O3", "root-goal-part": O3, criticality: "HIGH"
	revision: "0.0.1", "lifecycle-state": "APPROVED", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-02"
	"root-type": "SYSTEM", "component-name": "worker-deployment", iso: "STD-25010"
	statement:                    "Type: Function. Gist: continuous deployment. Must: Build and deploy the WORKER on each push to main through the Workers Builds trigger."
	"verification-directive":     "Run criterion GRN-AC-08 through the Cloudflare API; record a #CHECK_RESULT."
	"validation-directive":       "Criterion GRN-VAL-AC01 on the deployed HOSTNAME."
	"goal-rationale":             "The OWNER changes the page only through the repository (OWNER GRN-IN-02; GRN-ADR-02)."
	"iso-rationale":              "ISO/IEC 25010 maintainability: modifiability through the repository."
	"design-pattern":             "AZ-DESPAT:static-content-hosting"
	"design-pattern-rationale":   "Deployment uploads the static asset set the pattern serves; trade-off: every push to main is live; alternative: manual upload, rejected by GRN-ADR-02."
}

// PRODUCT-CAPABILITIES (product-contract.txt SECTION 06)
capabilities: [ID=string]: #PRODUCT_CAPABILITY & {"capability-id": ID & =~"^[a-z0-9]+(-[a-z0-9]+)*$", "project-id": "GRN"}
capabilities: "simulation": {
	"objective-id": "GRN-O1", "target-actors": ["visitor"], surface: "https://granula.alxevt.com"
	"intended-outcome": "A visitor drops GRAINS and explores RULES, PALETTES, PRESETS and the view."
	conditions:         "A browser with WebGL2."
	"requirement-refs": ["GRN-REQ-01", "GRN-REQ-02", "GRN-REQ-03", "GRN-REQ-05", "GRN-REQ-06", "GRN-REQ-09", "GRN-REQ-10", "GRN-REQ-11", "GRN-REQ-12", "GRN-REQ-13", "GRN-REQ-14", "GRN-REQ-15", "GRN-REQ-16", "GRN-REQ-17", "GRN-REQ-18", "GRN-REQ-19", "GRN-REQ-20", "GRN-REQ-26"]
	"realization-refs": ["GRN-COMP-01"]
}
capabilities: "game-layer": {
	"objective-id": "GRN-O2", "target-actors": ["visitor"], surface: "https://granula.alxevt.com"
	"intended-outcome": "A visitor earns XP from AVALANCHES, plays the Blitz and keeps progress."
	conditions:         "As simulation; storage optional."
	"requirement-refs": ["GRN-REQ-04", "GRN-REQ-21", "GRN-REQ-22", "GRN-REQ-23", "GRN-REQ-24", "GRN-REQ-25"]
	"realization-refs": ["GRN-COMP-01"]
}
capabilities: "delivery": {
	"objective-id": "GRN-O3", "target-actors": ["OWNER"], surface: "qobeat/granula.alxevt.com main"
	"intended-outcome": "A merge to main is live at the HOSTNAME."
	conditions:         "The Cloudflare RESOURCES of project-contract.txt DEPLOYMENT."
	"requirement-refs": ["GRN-REQ-07", "GRN-REQ-08"]
	"realization-refs": ["GRN-COMP-02", "GRN-COMP-03"]
}
