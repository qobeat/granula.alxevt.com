package gmdefinitions

import "strings"

// GRN NEED, OBJECTIVES and REQUIREMENTS (gm #NEED, #OBJECTIVE, #REQUIREMENT), the requirement files bound by product-contract.txt SECTION 05.
// statement is PLANGUAGE: Type, Gist and Must for a function; Type, Gist, Scale, Meter, Goal and Fail for a quality; validation-directive is VAL below.
// criticality is a value of the GRN-CRITICALITY ENUM_DEFINITION below, bound by project-contract.txt CRITICALITY_DOMAIN.

// The one VALIDATION directive: GRN-VAL-AC01 (acceptance.cue) owns its condition and steps.
let VAL = "Type: Validation. Meter: criterion GRN-VAL-AC01 on one phone and one desktop. Goal: the OWNER reports PASS. Fail: any failing step."

criticalityDomain: #ENUM_DEFINITION & {
	"enum-id": "GRN-CRITICALITY"
	purpose:   "Rank a GRN obligation by the visitor loop it breaks when unmet."
	values: ["HIGH", "MEDIUM", "LOW"]
	meanings: {
		HIGH:   "Unmet, a visitor cannot drop GRAINS, see the sandpile or reach the SITE."
		MEDIUM: "Unmet, one control or game feature misbehaves while the sandpile still works."
		LOW:    "Unmet, presentation or convenience degrades; every control still works."
	}
	"transition-rules": ["A REQUIREMENT revision may change its value; the revision needs PO APPROVAL."]
	origin:           "COMPLETION"
	source:           "OWNER GRN-IN-19 (\"many controls behaviour broken\"); docs/contracts/project-contract.txt CRITICALITY_DOMAIN"
	"extension-rule": "Add a value only through a PROPOSED revision of this record with PO APPROVAL."
}

need: "GRN-NEED-01": #NEED & {
	"need-id":               "GRN-NEED-01"
	revision:                "0.0.2"
	"project-id":            "GRN"
	"parent-id":             null
	"root-goal-id":          null
	"tier-level":            1
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       "PROPOSED"
	criticality:             "HIGH"
	"root-type":             "NEED"
	"scope-type":            "CROSSCUTTING"
	statement:               "Description: The OWNER needs a public, zero-install web page at the HOSTNAME where a visitor explores the Abelian sandpile: drops GRAINS, watches AVALANCHES, switches TOPPLE RULES, PALETTES and PRESETS, and plays the GAME LAYER on desktop and phone. The page must live in the repository of the same name and deploy from it without manual steps."
	"verification-directive": "Criteria GRN-AC-01 to GRN-AC-28 of docs/records/acceptance.cue."
	"validation-directive":   VAL
	"root-goal-part":         null
	"goal-rationale":         "One static page keeps the product cheap to host and fast to load."
	"component-name":         "granula-site"
	"lifecycle-record-ref":   "docs/records/lifecycle.cue GRN-LR-08"
}

objectives: [ID=string]: #OBJECTIVE & {
	"objective-id":          ID
	"root-goal-id":          ID
	revision:                "0.0.2"
	"project-id":            "GRN"
	"parent-id":             null
	"tier-level":            1
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       "PROPOSED"
	"root-type":             "OBJECTIVE"
	"scope-type":            "CROSSCUTTING"
	"root-goal-part":        null
	"validation-directive":  VAL
	"lifecycle-record-ref":  "docs/records/lifecycle.cue GRN-LR-08"
}
objectives: "GRN-O1": {
	criticality:              "HIGH"
	statement:                "Type: Function. Gist: interactive sandpile. Must: Simulate and render the sandpile with DROP, TOPPLE RULE, PALETTE and PRESET controls."
	"verification-directive": "Criteria of GRN-REQ-01 to GRN-REQ-03, GRN-REQ-05, GRN-REQ-06, GRN-REQ-09 to GRN-REQ-20, GRN-REQ-26 to GRN-REQ-28 and GRN-REQ-31."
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

// root-goal-id is the parent OBJECTIVE and root-goal-part the Must clause of its statement, read from the objectives records (no second literal).
// Deviation from the stable slug of gm #REQUIREMENT: revision 0.0.5 (GRN-LR-10) renames GRN-REQ-10 play-pause to always-running and GRN-REQ-11
// quick-amounts to menu-amounts, because the OWNER removed the pause (GRN-IN-28, GRN-IN-29) and the chip row (GRN-IN-24); the ids keep their place.
// Deviation from the stable slug of gm #REQUIREMENT (F-34): revision 0.0.3 (lifecycle.cue GRN-LR-06, GRN-LR-07) re-scoped GRN-REQ-02 to GRN-REQ-04 from the 0.0.2 bundles drop-controls, palettes-and-presets and game-layer as a controlled revision of the same ids; their 0.0.2 EVIDENCE (GRN-C02 to GRN-C04) does not carry over.
requirements: [ID=string]: #REQUIREMENT & {
	"requirement-id":        ID
	P="parent-id":           #Ref
	"root-goal-id":          P
	"root-goal-part":        strings.SplitN(objectives[P].statement, "Must: ", 2)[1]
	criticality:             or(criticalityDomain.values)
	revision:                *"0.0.4" | string
	"project-id":            "GRN"
	"tier-level":            2
	"superseded-by":         null
	"verified-in-baseline":  null
	"validated-in-baseline": null
	"lifecycle-state":       *"PROPOSED" | "APPROVED"
	"req-type":              *"COMPONENT" | "CROSSCUTTING"
	"root-type":             *"PRODUCT" | "SYSTEM"
	"component-name":        *"simulator-page" | string
	iso:                     *"STD-25010" | string
	"validation-directive":  VAL
	"lifecycle-record-ref":  *"docs/records/lifecycle.cue GRN-LR-08" | string
	"verification-directive": *"Run criterion \(strings.Replace(ID, "REQ", "AC", 1)) of docs/records/acceptance.cue in the GRN-SCOPE-ACCEPTANCE environment; record its #CHECK_RESULT with the candidate commit in docs/records/checks.cue." | string
}

// Simulation and drops (GRN-O1)
requirements: "GRN-REQ-01": {
	slug: "sandpile-simulation", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: simulate. Must: Run the sandpile on a GRID of 512 x 512 CELLS on the GPU with WebGL2 under 4 TOPPLE RULES: BTW 4 (threshold 4, 4 neighbours), hexagonal (threshold 6, 6 neighbours), stochastic Manna (threshold 2) and directed avalanche (threshold 2); a TOPPLE conserves GRAINS away from the GRID edge."
	"goal-rationale":         "The sandpile is the PRODUCT; conservation keeps every GRAIN, so the fractal is the true one."
	"iso-rationale":          "ISO/IEC 25010 functional correctness of the simulation."
}
requirements: "GRN-REQ-02": {
	slug: "tap-drop", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: tap drops grains. Must: A tap or click on the GRID adds exactly the DROP AMOUNT to the tapped CELL and updates the HUD GRAIN total (OWNER GRN-IN-19); the HUD GRAIN total equals the GRID sum once an AVALANCHE ends, so GRAINS lost at the open edge leave it (OWNER GRN-IN-64, GRN-IN-65); a press on the GRID while a menu or panel is open only closes it and adds no GRAIN (OWNER GRN-IN-71)."
	"goal-rationale":         "Dropping GRAINS is the core interaction; a total above the CELL count of a field of 0 and 1 GRAINS misled the OWNER; a press meant to close a menu must not change the pile."
	"iso-rationale":          "ISO/IEC 25010 functional correctness and operability of the main control; user error protection."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-03": {
	slug: "palette-legibility", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Quality. Gist: legible palettes. Scale: per PALETTE, relative luminance order of tiers 0 to 3, brightest channel and channel spread of tier 0, sRGB distance of each toppling colour to each tier colour, count of PALETTES whose tier 3 has a channel below 225. Meter: GRN-AC-03. Goal: 5 PALETTES strictly rising, tier 0 luminance below 0.05 with brightest channel at least 40 and spread at least 8 (a tinted tone of the PALETTE, not black), every distance at least 60, at least 3 PALETTES with a non-white tier 3 (OWNER GRN-IN-08, GRN-IN-09, GRN-IN-25). Fail: any palette outside Goal."
	"goal-rationale":         "Monotonic lightness keeps the fractal legible; a distinct toppling colour shows where GRAINS are still moving."
	"iso-rationale":          "ISO/IEC 25010 user interface aesthetics and appropriateness recognizability."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-05": {
	slug: "device-support", "parent-id": "GRN-O1", criticality: "HIGH", "req-type": "CROSSCUTTING"
	statement:                "Type: Quality. Gist: desktop and phone. Scale: horizontal page overflow, dock, quick-bar and rail buttons outside the viewport, and uncaught page errors at viewports 1280x800 and 390x844. Meter: GRN-AC-05. Goal: 0 of each; a browser without WebGL2 shows a notice in the UI language. Fail: any."
	"goal-rationale":         "Visitors arrive on phones and desktops."
	"iso-rationale":          "ISO/IEC 25010 compatibility and operability."
}
requirements: "GRN-REQ-06": {
	slug: "bilingual-ui", "parent-id": "GRN-O1", criticality: "MEDIUM", "req-type": "CROSSCUTTING"
	statement:                "Type: Function. Gist: language. Must: Present every user interface text, title and aria-label in Russian or English, except that the language control names the other language in that language; default from the browser language, switch with the RU/EN control or ?lang=ru|en, remember the choice in localStorage and set html lang; a switch with the RU/EN control swaps the texts in place without reloading the page, so it keeps the GRID, TOPPLE RULE, PALETTE, DROP AMOUNTS, drop counter and camera (OWNER GRN-IN-11, GRN-IN-30, GRN-IN-47)."
	"goal-rationale":         "The pack ships a Russian UI; the OWNER asked for an English interface; a language switch must not restart the sandpile, and a reload flashed the page (GRN-IN-47)."
	"iso-rationale":          "ISO/IEC 25010 learnability and inclusivity."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-09": {
	slug: "rule-menu", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: choose rule. Must: The Rule menu lists the 4 TOPPLE RULES by cell capacity (GRAINS a CELL holds without toppling, threshold - 1), smallest first: Manna, Lightning (the directed rule), BTW 4, Hex; each item reads Cell capacity: N grains with N 1, 1, 3, 5 (OWNER GRN-IN-72, GRN-IN-73, GRN-IN-79); choosing one applies it to the next simulation step and shows its short name on the dock button."
	"goal-rationale":         "Comparing TOPPLE RULES is part of exploring the sandpile; capacity says in plain words how full a CELL gets."
	"iso-rationale":          "ISO/IEC 25010 functional completeness and appropriateness recognizability."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-10": {
	slug: "always-running", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: always running. Must: The simulation runs continuously; the page offers no Play button, no paused badge and no pause key (OWNER GRN-IN-28, GRN-IN-29)."
	"goal-rationale":         "The OWNER found no use for a pause; a running pile never looks broken after a tap (GRN-IN-29)."
	"iso-rationale":          "ISO/IEC 25010 operability and user error protection."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-11": {
	slug: "menu-amounts", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: menu amounts. Must: The drop menu offers chips 1, 4, 16, 32, 64 and 128 first; each sets the DROP AMOUNT, marks only itself selected and shows +N on the drop button; no chip row exists outside the menu; the G key cycles the 6 amounts in order (OWNER GRN-IN-24)."
	"goal-rationale":         "The pack README names quick toggles of the 6 amounts."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-12": {
	slug: "drop-menu-amount", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: chosen amount. Must: The drop menu sets the DROP AMOUNT by 10 chips (1 to 65536), a number input (\"Exact amount\") clamped to 1 to 1 000 000, and a logarithmic slider (position 500 of 1000 gives 1000)."
	"goal-rationale":         "Large single drops grow the classic fractal in one tap."
	"iso-rationale":          "ISO/IEC 25010 functional correctness and user error protection."
}
requirements: "GRN-REQ-13": {
	slug: "drag-pour", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: drag pours. Must: Dragging across the GRID adds the drag amount (Off, 1, 4, 16, 32, 64 or 128) once per newly entered CELL; Off adds nothing."
	"goal-rationale":         "Drawing lines of GRAINS shapes AVALANCHES."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-14": {
	slug: "hold-pour", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: hold pours. Must: Holding a touch longer than 240 ms adds the hold amount (Off, 1, 4, 16, 32, 64 or 128) repeatedly at the held CELL until release; Off adds nothing."
	"goal-rationale":         "A steady pour feeds a growing pile."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-15": {
	slug: "drop-counter", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: drop counter. Must: The drop counter, in the top bar beside the cell inspector, counts tap, drag and hold drops; its reset button (on screens wider than 560 px) and the drop menu Reset zero the counts without opening a menu; clicking the counter opens no menu, the drop button of the dock opens the drop menu (OWNER GRN-IN-27, GRN-IN-50, GRN-IN-77, GRN-IN-84)."
	"goal-rationale":         "The counter shows how the pile was built."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-16": {
	slug: "zoom-controls", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-18"
	statement:                "Type: Function. Gist: zoom. Must: The + and - buttons zoom by a factor 1.65 at the view centre, a vertical wheel or pinch zooms at the pointer, zoom stays within 0.55 to 58 and the readout shows it; along an axis on which the GRID fits the viewport, the GRID stays wholly on screen and only a pan moves it off the centre (OWNER GRN-IN-12, GRN-IN-93)."
	"goal-rationale":         "Zoom reveals single CELLS of the fractal."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-17": {
	slug: "pan-controls", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-18"
	statement:                "Type: Function. Gist: pan. Must: Shift+wheel, a horizontal wheel, Shift-drag, two-finger drag and a drag in pan mode move the camera, also at zoom 1.05, where a two-finger drag on a phone in portrait moves the GRID up and down; a two-finger drag and pan mode add no GRAINS (OWNER GRN-IN-93)."
	"goal-rationale":         "A zoomed view must reach every part of the GRID, and a phone user moves the page with two fingers as on other sites."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-18": {
	slug: "recentre", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: recentre. Must: The recentre button, the Overview button (shown once the view moved, on screens wider than 560 px) and the keys 0 and Home restore zoom 1.05 with the GRID centred (OWNER GRN-IN-12, GRN-IN-84)."
	"goal-rationale":         "A visitor lost in a zoomed view gets back in one action."
	"iso-rationale":          "ISO/IEC 25010 user error protection."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-19": {
	slug: "palette-switch", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: choose palette. Must: The Material menu, opened by the one palette button of the dock, and the C key select each of the 5 PALETTES; the palette button shows the name and swatches of the selected PALETTE (OWNER GRN-IN-50, GRN-IN-77)."
	"goal-rationale":         "The pack README names 5 colour schemas."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
}
requirements: "GRN-REQ-20": {
	slug: "presets", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: start states. Must: The page opens on an empty GRID with a HUD total of 0, so nothing topples before the first drop or preset (OWNER GRN-IN-98); the Presets menu resets the GRID to each of 6 PRESETS (65 536, 262 144 or 1 048 576 GRAINS in the centre, the identity element under BTW 4, an empty GRID, a random field of 2 or 3 GRAINS per CELL) and sets the HUD total to the GRID sum."
	"goal-rationale":         "PRESETS start the classic experiments in one action."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-19"
}
requirements: "GRN-REQ-26": {
	slug: "cell-inspector", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: inspect a cell. Must: At zoom 2 or more, hovering a mouse over a CELL shows its GRAIN count and tier name."
	"goal-rationale":         "Reading single CELLS explains the colours."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability."
}
requirements: "GRN-REQ-27": {
	slug: "control-hints", "parent-id": "GRN-O1", criticality: "LOW", revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
	statement:                "Type: Function. Gist: control hints. Must: Every control of the dock, the zoom rail and the top bar shows a hint balloon on mouse hover, keyboard focus or a long press, which explains the control and ends with the codes of the acceptance criteria that test it (Test: GRN-AC-NN); a long press shows the hint without activating the control (OWNER GRN-IN-24, GRN-IN-26)."
	"goal-rationale":         "The OWNER maps each control to its test while validating; visitors learn a control without trying it."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability and learnability."
}
requirements: "GRN-REQ-28": {
	slug: "control-layout", "parent-id": "GRN-O1", criticality: "LOW", revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-17"
	statement:                "Type: Function. Gist: control layout. Must: Every board stat is in one control at the top of the page, centred: GRAIN total, zoom, the cell inspector, the drop counter and the game segment; every configuration control is in the dock, one bottom line: Rule, Presets, the drop button and the palette button in that order; no bar between them; no control appears twice; the top control fits on one line from 375 px: narrower screens leave out, in this order, the drop breakdown (below 1100 px), the word Drops and the XP track (below 860 px), the idle cell inspector (below 760 px), Overview and the counter reset (below 560 px) (OWNER GRN-IN-27, GRN-IN-50, GRN-IN-76, GRN-IN-77, GRN-IN-84)."
	"goal-rationale":         "One top control mirrors the centred dock and leaves the field free."
	"iso-rationale":          "ISO/IEC 25010 user interface aesthetics."
}
requirements: "GRN-REQ-31": {
	slug: "engine-fallback", "parent-id": "GRN-O1", criticality: "HIGH", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-19"
	statement:                "Type: Function. Gist: works on every WebGL2 browser. Must: The field drops, topples and follows rule changes on a browser whose GPU loses the simulation's writes (iPad WebKit): at start a self-test steps known GRIDS of the 4 rules, one with a pile of 262 144 GRAINS, through both textures and compares them with a CPU engine of the same rules; a difference, a GL error or a missing program, and at run time drops missing from the GRID sum (read when their AVALANCHE ends or when they topple nothing), unstable CELLS that do not topple in 4 samples, or a GPU step of the GRID during an AVALANCHE that differs from the CPU engine's step (checked every 2 s for the first 3 checks after a new GRID or drop, then every 15 s), move the field to the CPU engine with its GRID and the lost drops; GRID reads use RGBA_INTEGER; ?cpu forces the CPU engine and ?diag shows renderer, programs, framebuffers, self-test and engine (OWNER GRN-IN-80, GRN-IN-81, GRN-IN-83, GRN-IN-100)."
	"goal-rationale":         "On the OWNER's iPad a tap and a rule change did nothing and the Colonies flask flickered: one ping-pong texture stayed stale; later the 262 144 preset froze after one step."
	"iso-rationale":          "ISO/IEC 25010 compatibility (interoperability) and fault tolerance."
}

// Game layer (GRN-O2)
requirements: "GRN-REQ-04": {
	slug: "avalanche-xp", "parent-id": "GRN-O2", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: measured rewards. Must: Measure each AVALANCHE started by a drop as its full TOPPLE count; show at the drop point two lines, \"Avalanche: N topplings\" and what it earned (+XP, BLITZ points, combo); show \"+N grains · no avalanche\" for a tap that topples nothing; award XP of max(0, floor(log2(size+1)) - 3) per AVALANCHE, at most 1 XP per 700 ms for taps, and no XP for a drag or hold drop itself (OWNER GRN-IN-10, GRN-IN-24)."
	"goal-rationale":         "Rewards follow AVALANCHES, the phenomenon the page teaches; pouring for a minute must not level a visitor up (OWNER GRN-IN-10)."
	"iso-rationale":          "ISO/IEC 25010 functional appropriateness."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-21": {
	slug: "game-panel", "parent-id": "GRN-O2", criticality: "LOW"
	statement:                "Type: Function. Gist: game panel. Must: The game segment of the top bar opens and closes the game panel; its close button closes it; the Missions, Blitz and Badges tabs each show their content; the Missions tab explains how XP and the combo are earned, and each mission names the control to use and shows its progress (OWNER GRN-IN-24)."
	"goal-rationale":         "The panel is the entry to missions, badges and BLITZ."
	"iso-rationale":          "ISO/IEC 25010 operability."
	revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-10"
}
requirements: "GRN-REQ-22": {
	slug: "avalanche-blitz", "parent-id": "GRN-O2", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: 30 s BLITZ. Must: Start a 30 s BLITZ on a near-critical field under BTW 4 at zoom 3.2; each tap adds 1 GRAIN and the dock shows +1; score AVALANCHE size times combo; at 30 s or Stop end the BLITZ, record the best score and set the DROP AMOUNT chosen during the BLITZ, else the one before it."
	"goal-rationale":         "A timed challenge rewards aiming at critical CELLS."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-23": {
	slug: "reset-progress", "parent-id": "GRN-O2", criticality: "LOW"
	statement:                "Type: Function. Gist: reset progress. Must: Reset progress needs 2 clicks; the second sets XP, drops, missions and badges to their initial values."
	"goal-rationale":         "A visitor may start over without clearing site data."
	"iso-rationale":          "ISO/IEC 25010 user error protection."
}
requirements: "GRN-REQ-24": {
	slug: "sound-toggle", "parent-id": "GRN-O2", criticality: "LOW"
	statement:                "Type: Function. Gist: sound. Must: The sound button switches the Web Audio synth on and off; sound starts off."
	"goal-rationale":         "Sound is opt-in on a public page."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-25": {
	slug: "game-persistence", "parent-id": "GRN-O2", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: keep progress. Must: Keep GAME STATE in localStorage key granula_gamification_v2 and restore it on reload; when storage throws, the page runs with no page error."
	"goal-rationale":         "Progress across visits motivates return."
	"iso-rationale":          "ISO/IEC 25010 fault tolerance."
}

// Delivery (GRN-O3)
requirements: "GRN-REQ-07": {
	slug: "static-worker-site", "parent-id": "GRN-O3", criticality: "HIGH"
	revision: "0.0.2", "lifecycle-state": "PROPOSED", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
	"root-type": "SYSTEM", "component-name": "static-asset-set", iso: "STD-25010"
	statement:                    "Type: Function. Gist: hosting. Must: Serve public/ as static assets of the WORKER at https://HOSTNAME with HTTP 200 for / and the security headers of public/_headers; the page loads no third-party RESOURCE."
	"goal-rationale":             "Static assets need no server code (system-contract.txt GRN-ADR-01)."
	"iso-rationale":              "ISO/IEC 25010 security: confidentiality and integrity through the headers."
	"design-pattern":             "AZ-DESPAT:static-content-hosting"
	"design-pattern-rationale":   "The edge serves files directly; trade-off: no server-side logic, which no REQUIREMENT needs; alternative: a Worker script (rejected in GRN-ADR-01)."
}
requirements: "GRN-REQ-08": {
	slug: "push-to-deploy", "parent-id": "GRN-O3", criticality: "HIGH"
	revision: "0.0.2", "lifecycle-state": "PROPOSED", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
	"root-type": "SYSTEM", "component-name": "worker-deployment", iso: "STD-25010"
	statement:                    "Type: Function. Gist: continuous deployment. Must: Build and deploy the WORKER on each push to main through the Workers Builds trigger."
	"goal-rationale":             "The OWNER changes the page only through the repository (OWNER GRN-IN-02; GRN-ADR-02)."
	"iso-rationale":              "ISO/IEC 25010 maintainability: modifiability through the repository."
	"design-pattern":             "AZ-DESPAT:static-content-hosting"
	"design-pattern-rationale":   "Deployment uploads the static asset set the pattern serves; trade-off: every push to main is live; alternative: manual upload, rejected by GRN-ADR-02."
}

// PRODUCT-CAPABILITIES (product-contract.txt SECTION 06)
capabilities: [ID=string]: #PRODUCT_CAPABILITY & {"capability-id": ID & =~"^[a-z0-9]+(-[a-z0-9]+)*$", "project-id": "GRN"}
capabilities: "simulation": {
	"objective-id": "GRN-O1", "target-actors": ["visitor"], surface: "https://HOSTNAME"
	"intended-outcome": "A visitor drops GRAINS and explores TOPPLE RULES, PALETTES, PRESETS and the view."
	conditions:         "A browser with WebGL2."
	"requirement-refs": ["GRN-REQ-01", "GRN-REQ-02", "GRN-REQ-03", "GRN-REQ-05", "GRN-REQ-06", "GRN-REQ-09", "GRN-REQ-10", "GRN-REQ-11", "GRN-REQ-12", "GRN-REQ-13", "GRN-REQ-14", "GRN-REQ-15", "GRN-REQ-16", "GRN-REQ-17", "GRN-REQ-18", "GRN-REQ-19", "GRN-REQ-20", "GRN-REQ-26", "GRN-REQ-27", "GRN-REQ-28", "GRN-REQ-31"]
	"realization-refs": ["GRN-COMP-01"]
}
capabilities: "game-layer": {
	"objective-id": "GRN-O2", "target-actors": ["visitor"], surface: "https://HOSTNAME"
	"intended-outcome": "A visitor earns XP from AVALANCHES, plays BLITZ and keeps progress."
	conditions:         "As simulation; storage optional."
	"requirement-refs": ["GRN-REQ-04", "GRN-REQ-21", "GRN-REQ-22", "GRN-REQ-23", "GRN-REQ-24", "GRN-REQ-25"]
	"realization-refs": ["GRN-COMP-01"]
}
capabilities: "delivery": {
	"objective-id": "GRN-O3", "target-actors": ["OWNER"], surface: "BRANCH main of the REPOSITORY of project-contract.txt DEPLOYMENT"
	"intended-outcome": "A merge to main is live at the HOSTNAME."
	conditions:         "The Cloudflare RESOURCES of project-contract.txt DEPLOYMENT."
	"requirement-refs": ["GRN-REQ-07", "GRN-REQ-08"]
	"realization-refs": ["GRN-COMP-02", "GRN-COMP-03"]
}
