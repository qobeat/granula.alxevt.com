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
	revision:                "0.0.3"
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
	statement:               "Description: The OWNER needs a public, zero-install web page at the HOSTNAME where a visitor explores the Abelian sandpile: drops GRAINS, watches AVALANCHES, switches TOPPLE RULES, PALETTES and PRESETS, plays the GAME LAYER, and investigates real-life problems in LABS, on desktop and phone. The page must live in the repository of the same name and deploy from it without manual steps."
	"verification-directive": "Criteria GRN-AC-01 to GRN-AC-28 and GRN-AC-40 to GRN-AC-47 of docs/records/acceptance.cue."
	"validation-directive":   VAL
	"root-goal-part":         null
	"goal-rationale":         "One static page keeps the product cheap to host and fast to load."
	"component-name":         "granula-site"
	"lifecycle-record-ref":   "docs/records/lifecycle.cue GRN-LR-20"
}

objectives: [ID=string]: #OBJECTIVE & {
	"objective-id":          ID
	"root-goal-id":          ID
	revision:                *"0.0.2" | string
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
	"lifecycle-record-ref":  *"docs/records/lifecycle.cue GRN-LR-08" | string
}
objectives: "GRN-O1": {
	criticality:              "HIGH"
	statement:                "Type: Function. Gist: interactive sandpile. Must: Simulate and render the sandpile with DROP, TOPPLE RULE, PALETTE and PRESET controls."
	"verification-directive": "Criteria of GRN-REQ-01 to GRN-REQ-03, GRN-REQ-05, GRN-REQ-06, GRN-REQ-09 to GRN-REQ-20, GRN-REQ-26 to GRN-REQ-31, GRN-REQ-48, GRN-REQ-49 and GRN-REQ-54."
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
objectives: "GRN-O4": {
	revision: "0.0.3", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-26"
	criticality:              "MEDIUM"
	statement:                "Type: Function. Gist: LABS. Must: Offer LABS in which a visitor investigates a real-life problem as a MODEL on the GRID, through SCENARIOS with a brief, a bet, a measured result and a sourced debrief, and through a LAB SANDBOX."
	"verification-directive": "Criteria of GRN-REQ-40 to GRN-REQ-47 and GRN-REQ-50 to GRN-REQ-53 and GRN-REQ-55."
	"goal-rationale":         "The OWNER wants targeted, meaningful gameplay that investigates real-life problems such as epidemic control (OWNER GRN-IN-36, GRN-IN-40)."
	"component-name":         "simulator-page"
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
	revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-24"
}
requirements: "GRN-REQ-03": {
	slug: "palette-legibility", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Quality. Gist: legible, balanced palettes. Scale: per PALETTE, relative luminance order of tiers 0 to 3, luminance, brightest channel and channel spread of tier 0, luminance of tier 3, sRGB distance of each toppling colour to each tier colour, count of PALETTES whose tier 3 has a channel below 225. Meter: GRN-AC-03. Goal: 5 PALETTES strictly rising, tier 0 luminance from 0.03 to 0.05 with brightest channel at least 40 and spread at least 8 (a lifted, tinted tone of the PALETTE, not black), tier 3 luminance at most 0.82, every distance at least 60, at least 3 PALETTES with a non-white tier 3 (OWNER GRN-IN-08, GRN-IN-09, GRN-IN-25, GRN-IN-47). Fail: any palette outside Goal."
	"goal-rationale":         "Monotonic lightness keeps the fractal legible; a distinct toppling colour shows where GRAINS are still moving."
	"iso-rationale":          "ISO/IEC 25010 user interface aesthetics and appropriateness recognizability."
	revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-15"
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
	revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-24"
}
requirements: "GRN-REQ-09": {
	slug: "rule-menu", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: choose rule. Must: The Rule menu lists the 4 TOPPLE RULES by cell capacity (GRAINS a CELL holds without toppling, threshold - 1), smallest first: Manna, Lightning (the directed rule), BTW 4, Hex; each item reads Cell capacity: N grains with N 1, 1, 3, 5 (OWNER GRN-IN-72, GRN-IN-73, GRN-IN-79); choosing one applies it to the next simulation step and shows its short name on the dock button."
	"goal-rationale":         "Comparing TOPPLE RULES is part of exploring the sandpile; capacity says in plain words how full a CELL gets."
	"iso-rationale":          "ISO/IEC 25010 functional completeness and appropriateness recognizability."
	revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-24"
}
requirements: "GRN-REQ-10": {
	slug: "always-running", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: always running. Must: Outside a LAB (GRN-REQ-40) the simulation runs continuously; the page offers no Play button, no paused badge and no pause key (OWNER GRN-IN-28, GRN-IN-29)."
	"goal-rationale":         "The OWNER found no use for a pause; a running pile never looks broken after a tap (GRN-IN-29)."
	"iso-rationale":          "ISO/IEC 25010 operability and user error protection."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-20"
}
requirements: "GRN-REQ-11": {
	slug: "menu-amounts", "parent-id": "GRN-O1", criticality: "HIGH"
	statement:                "Type: Function. Gist: tap amounts. Must: The drop menu holds the rows Tap, Drag and Hold, each with its name and a one-line hint; the Tap row has 2 rows of 6 chips of equal size, 1, 4, 16, 32, 64, 128 and 256, 512, 1K, 4K, 10K, 65K (1000, 4000, 10000, 65536), aligned left; a Tap chip sets the DROP AMOUNT, marks only itself selected and shows N, without a + sign, on the drop button; no chip row exists outside the menu; the G key cycles 1, 4, 16, 32, 64, 128 (OWNER GRN-IN-24, GRN-IN-41, GRN-IN-43, GRN-IN-45, GRN-IN-46)."
	"goal-rationale":         "The pack README names quick toggles of the 6 amounts; large single drops grow the classic fractal in one tap."
	"iso-rationale":          "ISO/IEC 25010 functional correctness and appropriateness recognizability."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
}
requirements: "GRN-REQ-12": {
	slug: "touch-off", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: turn a touch off. Must: Clicking the selected chip of the Tap, Drag or Hold row sets that amount to 0 and selects no chip in that row; a tap with Tap at 0 adds no GRAINS and counts no drop; the menu has no Off chip and no exact-amount input or slider (OWNER GRN-IN-41, GRN-IN-44)."
	"goal-rationale":         "The OWNER asked for Off as a click on the active chip and found the exact-amount controls unclear."
	"iso-rationale":          "ISO/IEC 25010 operability and user error protection."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
}
requirements: "GRN-REQ-13": {
	slug: "drag-pour", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: drag pours. Must: Dragging across the GRID adds the Drag amount (1, 4, 16, 32, 64 or 128) once per newly entered CELL; Drag at 0 adds nothing (GRN-REQ-12)."
	"goal-rationale":         "Drawing lines of GRAINS shapes AVALANCHES."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
}
requirements: "GRN-REQ-14": {
	slug: "hold-pour", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: hold pours. Must: Holding a touch longer than 240 ms adds the Hold amount (1, 4, 16, 32, 64 or 128) repeatedly at the held CELL until release; Hold at 0 adds nothing (GRN-REQ-12)."
	"goal-rationale":         "A steady pour feeds a growing pile."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
}
requirements: "GRN-REQ-15": {
	slug: "drop-counter", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: drop counter. Must: The drop counter, in the top bar beside the cell inspector, counts tap, drag and hold drops; its reset button (on screens wider than 560 px) and the drop menu Reset zero the counts without opening a menu; clicking the counter opens no menu, the drop button of the dock opens the drop menu; the drop menu holds no second counter (OWNER GRN-IN-27, GRN-IN-41, GRN-IN-50, GRN-IN-77, GRN-IN-84)."
	"goal-rationale":         "The counter shows how the pile was built."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.9", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-27"
}
requirements: "GRN-REQ-16": {
	slug: "zoom-controls", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-18"
	statement:                "Type: Function. Gist: zoom. Must: The + and - buttons zoom by a factor 1.65 at the view centre, a vertical wheel or pinch zooms at the pointer, zoom stays within 0.55 to 58 and the readout shows it; along an axis on which the GRID fits the viewport, the GRID stays wholly on screen and only a pan moves it off the centre (OWNER GRN-IN-12, GRN-IN-93)."
	"goal-rationale":         "Zoom reveals single CELLS of the fractal."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-17": {
	slug: "pan-controls", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: pan. Must: Shift+wheel, a horizontal wheel, Shift-drag, Ctrl-drag or Cmd-drag (OWNER GRN-IN-111), two-finger drag and a drag in pan mode move the camera, also at zoom 1.05, where a two-finger drag on a phone in portrait moves the GRID up and down; a two-finger drag and pan mode add no GRAINS (OWNER GRN-IN-93)."
	"goal-rationale":         "A zoomed view must reach every part of the GRID, and a phone user moves the page with two fingers as on other sites."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-18": {
	slug: "recentre", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: recentre. Must: The recentre button, the Overview button (shown once the view moved, on screens wider than 560 px) and the keys 0 and Home restore zoom 1.05 with the GRID centred (OWNER GRN-IN-12, GRN-IN-84)."
	"goal-rationale":         "A visitor lost in a zoomed view gets back in one action."
	"iso-rationale":          "ISO/IEC 25010 user error protection."
	revision: "0.0.9", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-27"
}
requirements: "GRN-REQ-19": {
	slug: "palette-switch", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: choose palette. Must: The Material menu, opened by the palette button of the dock, and the C key select each of the 5 PALETTES; the palette button shows the name and the 4 tier colours of the selected PALETTE as squares, tier 0 (empty CELLS) included (OWNER GRN-IN-47, GRN-IN-50, GRN-IN-77)."
	"goal-rationale":         "The pack README names 5 colour schemas."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
	revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-24"
}
requirements: "GRN-REQ-20": {
	slug: "presets", "parent-id": "GRN-O1", criticality: "MEDIUM"
	statement:                "Type: Function. Gist: start states. Must: The page opens on an empty GRID with a HUD total of 0, so nothing topples before the first drop or PRESET (OWNER GRN-IN-98); the Presets menu holds 11 PRESETS, each a known pattern or real-life case with a one-line description and the rule it sets; choosing one resets the GRID, sets its TOPPLE RULE and rule setting and sets the HUD total to the GRID sum: on BTW 4 65 536, 262 144 or 1 048 576 GRAINS in the centre, two piles of 32 768, the identity element, a random field of 2 or 3 GRAINS per CELL and 3 in every CELL; on Hex 65 536 in the centre; on Manna spread 2 a random field of 0 or 1; on Directed down-right a random field of 0 or 1; and an empty GRID that keeps the rule (OWNER GRN-IN-51)."
	"goal-rationale":         "PRESETS start the classic experiments in one action."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
	revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-31"
}
requirements: "GRN-REQ-26": {
	slug: "cell-inspector", "parent-id": "GRN-O1", criticality: "LOW"
	statement:                "Type: Function. Gist: inspect a cell. Must: At zoom 2 or more, hovering a mouse over a CELL shows its GRAIN count and tier name."
	"goal-rationale":         "Reading single CELLS explains the colours."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability."
}
requirements: "GRN-REQ-27": {
	slug: "control-hints", "parent-id": "GRN-O1", criticality: "LOW", revision: "0.0.8", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-24"
	statement:                "Type: Function. Gist: control hints. Must: Every control of the dock, the zoom rail and the top bar, the zoom readout and the cell inspector included, shows a hint balloon on mouse hover, keyboard focus or a long press; the balloon starts with the bold area code of the control (Game, Rule, Palette, Grains, Presets, View or Settings, in the interface language), explains the control and ends with the codes of the acceptance criteria that test it (Test: GRN-AC-NN); the menu or panel a control opens starts its title with the same bold code; a long press shows the hint without activating the control (OWNER GRN-IN-24, GRN-IN-26, GRN-IN-47, GRN-IN-48, GRN-IN-53, GRN-IN-77)."
	"goal-rationale":         "The OWNER maps each control to its test while validating; visitors learn a control without trying it."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability and learnability."
}
requirements: "GRN-REQ-28": {
	slug: "control-layout", "parent-id": "GRN-O1", criticality: "LOW", revision: "0.0.11", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-27"
	statement:                "Type: Function. Gist: control layout. Must: Outside a LAB (GRN-REQ-40) every board stat is in one control at the top of the page, centred: GRAIN total and occupied share, zoom, the cell inspector, the drop counter and the game segment; every configuration control is in the dock, one bottom line: Rule, Presets, the drop button, the palette button, Labs and Clear (GRN-REQ-54) in that order; no bar between them; no control appears twice; the top control fits on one line from 375 px: narrower screens leave out, in this order, the drop breakdown (below 1100 px), the word Drops and the XP track (below 860 px), the idle cell inspector (below 760 px), Overview and the counter reset (below 560 px) (OWNER GRN-IN-27, GRN-IN-40, GRN-IN-50, GRN-IN-51, GRN-IN-76, GRN-IN-77, GRN-IN-80, GRN-IN-84)."
	"goal-rationale":         "One top control mirrors the centred dock and leaves the field free."
	"iso-rationale":          "ISO/IEC 25010 user interface aesthetics."
}
requirements: "GRN-REQ-29": {
	slug: "directed-direction", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
	statement:                "Type: Function. Gist: cascade direction. Must: With Directed chosen, the Rule menu shows 4 chips ↘, ↙, ↖, ↗; under the chosen one a toppling CELL sends 1 GRAIN to its horizontal and 1 to its vertical neighbour on that side, and the dock label shows the rule name with the arrow (OWNER GRN-IN-32)."
	"goal-rationale":         "The OWNER asked for a control of the cascade direction; each direction grows a mirrored pattern."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
}
requirements: "GRN-REQ-30": {
	slug: "manna-spread", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: Manna spread. Must: With Manna chosen, the Rule menu shows a Cell capacity section with the chips 1 and 2 (spread 2 and 3) and never the word разброс; under spread S a CELL with at least S GRAINS topples by sending 1 GRAIN to each of S random neighbours, GRAINS are conserved, and the dock label adds the capacity 2 when the spread is 3. The BTW 4 item reads Cell capacity: 3 grains · a 4th grain spills one each to the 4 neighbours (OWNER GRN-IN-32, GRN-IN-125)."
	"goal-rationale":         "The OWNER asked that other TOPPLE RULES get their own controls; the spread changes the stochastic pattern."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
}

// LABS (GRN-O4): MODELS of real-life problems on the GRID (OWNER GRN-IN-36, GRN-IN-40)
requirements: "GRN-REQ-40": {
	slug: "lab-menu", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-22"
	statement:                "Type: Function. Gist: LABS entry. Must: The dock holds a Labs control that opens a menu of the LABS Outbreak, Colonies (GRN-REQ-50), Blackout, Swarm and Wildfire; Outbreak lists its 4 SCENARIOS with the stars earned and its LAB SANDBOX, the other 3 show as coming and do nothing when chosen. Opening a SCENARIO or LAB SANDBOX stops the SANDBOX simulation and replaces the top bar, the bar above the dock and the dock with the LAB bar and the LAB dock; the LAB dock offers Scenarios and Exit; Exit restores the GRID, GRAIN total and camera of the SANDBOX as they were when the LAB opened. A language switch while a LAB is open relabels it in place and keeps its state (OWNER GRN-IN-36, GRN-IN-40, GRN-IN-47)."
	"goal-rationale":         "One entry and a clean return keep the SANDBOX intact while a visitor investigates a problem."
	"iso-rationale":          "ISO/IEC 25010 operability and recoverability."
}
requirements: "GRN-REQ-41": {
	slug: "scenario-flow", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: SCENARIO flow. Must: A SCENARIO runs as brief (the problem, the goal, Start and Rules), play, result (0 to 3 stars, the outcome the MODEL measured, the score; Debrief and Replay) and debrief (what happened, why, where it is real with a link to its source; Replay and Next, where Next of the last SCENARIO opens the LAB SANDBOX). Start goes straight to play: no LAB asks for a bet. Replay rebuilds the SCENARIO world and returns to play (OWNER GRN-IN-40, GRN-IN-116)."
	"goal-rationale":         "A sourced debrief after play turns a run into a lesson about a real problem; the OWNER found the bet confusing and asked to remove it."
	"iso-rationale":          "ISO/IEC 25010 functional appropriateness and learnability."
}
requirements: "GRN-REQ-42": {
	slug: "outbreak-rule", "parent-id": "GRN-O4", criticality: "HIGH", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: Outbreak MODEL. Must: Each Outbreak day updates every HOUSEHOLD at once: a healthy HOUSEHOLD becomes infected when at least one of its 4 infected neighbours passes the infection, each with probability beta drawn from a hash of the GRID position, the step seed and the direction; an infected HOUSEHOLD recovers after D days infected; a quarantined HOUSEHOLD is an infected one that infects nobody, keeps its days infected and recovers after D of them; vaccinated and recovered HOUSEHOLDS never change. The same SCENARIO, actions and timing give the same days (OWNER GRN-IN-36, GRN-IN-40, GRN-IN-122)."
	"goal-rationale":         "A seeded, lattice SIR MODEL is the smallest one that shows chains of infection, thresholds and walls."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-43": {
	slug: "outbreak-tools", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.4", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: Outbreak tools. Must: In play a tap on a healthy HOUSEHOLD vaccinates it while the SCENARIO grants a DOSE; One spark outlines every healthy HOUSEHOLD beside an infected one, grants 2 DOSES a day and starts the next day after the second DOSE, Skip day or 8 seconds of the day, whichever comes first, losing the unused DOSES; the clock starts with the first DOSE and Skip day shows the seconds left (?test stops the clock until the test hook labClock(true)); Too few doses grants 8 DOSES before Run and Scatter gives the rest at random; Threshold offers distancing levels 0 to 90 % before Run, which multiply beta by 1 minus the level; Act early offers a Distancing switch that multiplies beta by 0.1 while on and spends one of its 20 budget days per day on. A tap on any other HOUSEHOLD or outside the region changes nothing (OWNER GRN-IN-40, GRN-IN-97, GRN-IN-101, GRN-IN-103)."
	"goal-rationale":         "Each tool is one real intervention: vaccination, distancing level, timing of measures."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-44": {
	slug: "outbreak-scenarios", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: Outbreak SCENARIOS. Must: Offer the 4 SCENARIOS of public/index.html OUTBREAK_SCENARIOS with their worlds, seeds, beta, D, scores and stars: One spark (51x51, beta 1, D 1; score: HOUSEHOLDS lost; 3 stars at most 30, 2 at most 60, 0 when the outbreak reaches the edge), Threshold (96x96, beta 0.2, D 5; score 100 saved minus 0.4 per distancing percent; stars at 78, 70, 50), Too few doses (96x64, a river with two bridges; score: percent saved; stars at 50, 25, 5) and Act early (96x96; score 100 saved minus half a point per day of distancing; stars at 96, 90, 50). Saved is the share of HOUSEHOLDS never infected; a SCENARIO ends when no HOUSEHOLD is infected, and One spark also at the edge or day 80 (OWNER GRN-IN-40, GRN-IN-103)."
	"goal-rationale":         "Each SCENARIO teaches one lesson found in the literature: containment speed, the epidemic threshold, placement at a cut, early action."
	"iso-rationale":          "ISO/IEC 25010 functional completeness."
}
requirements: "GRN-REQ-45": {
	slug: "outbreak-sandbox", "parent-id": "GRN-O4", criticality: "LOW", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-20"
	statement:                "Type: Function. Gist: Outbreak LAB SANDBOX. Must: The Outbreak LAB SANDBOX starts a 128x128 region with one infected HOUSEHOLD at its centre and runs 10 days a second; it offers Infect (tap), Vaccinate and Quarantine (tap or drag; quarantine lasts 14 days), Settings with sliders for transmission 5 to 60 %, days infected 1 to 10 and distancing 0 to 90 %, and Reset to the start; it keeps no score (OWNER GRN-IN-40)."
	"goal-rationale":         "Free play lets a visitor test their own hypotheses after the SCENARIOS."
	"iso-rationale":          "ISO/IEC 25010 functional appropriateness."
}
requirements: "GRN-REQ-46": {
	slug: "lab-measures", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-28"
	statement:                "Type: Function. Gist: LAB bar. Must: While a LAB is open the LAB bar shows the LAB and SCENARIO name, the day, the infected count, the share never infected and a chart of infected and total infections per day, and while a SCENARIO plays a second line shows its how-to; continuous SCENARIOS advance at their rate of 3 to 16 days a second, at most 12 days per frame (OWNER GRN-IN-40; the iPad question of 2026-12-01T18:43:15Z)."
	"goal-rationale":         "The score is the outcome of the MODEL, so the visitor must see that outcome as it unfolds."
	"iso-rationale":          "ISO/IEC 25010 user engagement and appropriateness recognizability."
}
requirements: "GRN-REQ-47": {
	slug: "lab-progress", "parent-id": "GRN-O4", criticality: "LOW", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-20"
	statement:                "Type: Function. Gist: LAB progress. Must: Keep the best stars and best score of each SCENARIO in localStorage key granula_labs_v1 and show the stars in the Labs menu; when storage throws, the LABS run with no page error (OWNER GRN-IN-40)."
	"goal-rationale":         "Stars across visits invite a visitor to improve a strategy."
	"iso-rationale":          "ISO/IEC 25010 fault tolerance."
}

// Release 1.5.0 (TH-1-G3): field size, occupied share and the Colonies LAB
requirements: "GRN-REQ-48": {
	slug: "occupied-share", "parent-id": "GRN-O1", criticality: "LOW", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-22"
	statement:                "Type: Function. Gist: occupied share. Must: Beside the HUD GRAIN total show the share of CELLS that hold at least 1 GRAIN, in percent of the GRID, with <0.1 % for a share above 0 and below 0.1 %, 1 decimal below 10 % and whole numbers from 10 %, updated from the GRID at least every 3 frames (OWNER GRN-IN-63)."
	"goal-rationale":         "The share tells how far the pile has spread over the field, which the GRAIN total alone does not."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability."
}
requirements: "GRN-REQ-49": {
	slug: "grid-size", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-22"
	statement:                "Type: Function. Gist: field size. Must: The Presets menu offers GRID sides of 256, 512, 1024 and 2048 CELLS and a portrait field of 512 by 1024 CELLS for phones, within the GPU MAX_TEXTURE_SIZE and at most 1024 on a coarse pointer; GRAINS leave the portrait field at its edges as at the GRID border; a choice rebuilds the GRID, lays the last chosen PRESET again, frames the camera and is kept in localStorage key granula_grid_v1; a GRID of 1024 runs 24 and of 2048 runs 12 steps a frame, so a frame costs at most 4 times the 512 GRID (OWNER GRN-IN-62, GRN-IN-64)."
	"goal-rationale":         "A bigger field lets big PRESETS spread without reaching the edge; a smaller one runs fast on weak devices."
	"iso-rationale":          "ISO/IEC 25010 time behaviour and adaptability."
}
requirements: "GRN-REQ-50": {
	slug: "colonies-lab", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-23"
	statement:                "Type: Function. Gist: Colonies LAB. Must: The Labs menu lists the LAB Colonies with 4 MODELS: rock-paper-scissors on a plate, rock-paper-scissors in a flask, Eden colony and branching colony (DLA). A MODEL opens with a card of what it shows, what to watch, what the visitor will see and its source, and runs after Watch; its dock holds Stop or Resume, Reset, Clear, Models and Exit, and Clear empties the dish; the LAB bar shows the MODEL, the step and its counts; the MODEL steps on the GPU and, where its shader does not build, on the CPU with the same rules; Exit restores the SANDBOX as GRN-REQ-40 states (OWNER GRN-IN-52, GRN-IN-80)."
	"goal-rationale":         "Known biology on the same GRID shows how simple local rules make the patterns of real colonies."
	"iso-rationale":          "ISO/IEC 25010 operability and recoverability."
}
requirements: "GRN-REQ-51": {
	slug: "rps-strains", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.5", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: rock-paper-scissors strains. Must: On a dish of 256 by 256 CELLS (at most the GRID) 3 strains start in 16 by 16 patches with half the spots empty; each step an occupied spot dies with probability 1/3 (red, killer), 0.25 plus 1.5 times the share of red among its 8 neighbours (blue, sensitive) or 0.30 (yellow, resistant), and an empty spot takes the strain of 1 random neighbour (plate) or of 1 random spot of the dish (flask). A tap seeds a 5 by 5 patch of the chosen strain. The strains are named Snake (red), Hare (blue) and Mongoose (yellow). The MODEL runs 2 steps a second; when 1 strain is left of a dish that held 2 or more it stops and its card names the strain, the step and the lesson; the plate, unless stopped by the visitor, ends after 300 steps and its card names the strains alive. The LAB top bar shows Colonies, the MODEL name, the step and each strain's share beside its icon, a legend line of which strain beats which and that black is empty, and a chart of the 3 shares over time (Kerr et al. 2002; OWNER GRN-IN-52, GRN-IN-80, GRN-IN-85, GRN-IN-105, GRN-IN-106, GRN-IN-107; the iPad video of 2026-12-01T18:46:08Z)."
	"goal-rationale":         "Local dispersal keeps all 3 strains; mixing leaves 1, as in the experiment of Kerr et al. 2002."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-52": {
	slug: "eden-growth", "parent-id": "GRN-O4", criticality: "LOW", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: Eden colony. Must: From 1 cell in the centre of a 256 by 256 dish, each step an empty spot with a colony cell among its 8 neighbours joins with probability 0.25; a colony cell with an empty spot among its 4 neighbours shows as the light rim; a tap plants a cell; the MODEL runs 2.5 steps a second and stops when the colony covers 90 % of the dish, and its card names the share, the steps and the cells (Eden 1961; OWNER GRN-IN-52, GRN-IN-106, GRN-IN-108)."
	"goal-rationale":         "Growth at the edge with plenty of food gives a solid colony with a rough edge."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}
requirements: "GRN-REQ-53": {
	slug: "dla-growth", "parent-id": "GRN-O4", criticality: "LOW", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: branching colony. Must: From 1 cell in the centre of a 192 by 192 dish, walkers start one at a time 5 CELLS outside the colony radius, step to 1 of 4 neighbours (strides of half the gap far from it), restart beyond twice the radius plus 20 and stick on first touch of the colony among 8 neighbours; the last 120 stuck cells show light; growth stops 6 CELLS before the dish edge, where the MODEL ends and its card names the steps and the cells; a tap plants a seed (Witten and Sander 1981; OWNER GRN-IN-52, GRN-IN-105)."
	"goal-rationale":         "Food that arrives by diffusion reaches branch tips first, so the colony branches like Bacillus subtilis on poor agar."
	"iso-rationale":          "ISO/IEC 25010 functional correctness."
}

requirements: "GRN-REQ-55": {
	slug: "lab-gpu-guard", "parent-id": "GRN-O4", criticality: "HIGH", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-29"
	statement:                "Type: Function. Gist: the LABS work when a GPU texture stays stale. Must: The LABS step on the CPU over their region and write the result into the GRID textures; ?labgpu steps them on the GPU, where on every GPU step of Colonies or Outbreak a checksum of the central 64 by 64 CELLS of the LAB region is compared with the 2 steps before; when the state equals the one 2 steps back and differs from the step before 3 times, the LAB goes on from the texture that changed on the CPU engine and ?diag names the switch; ?gpufault=lab0 and lab1 lose the LAB writes into texture 0 or 1 with ?labgpu (OWNER GRN-IN-91; the iPad screenshot of 2026-12-01T18:49:12Z)."
	"goal-rationale":         "On the OWNER's iPad the Colonies plate froze and every second step showed the old state, so empty spots jumped between 2 places; the start self-test checks only the SANDBOX; in One spark a DOSE is written every day, so the guard never saw 3 GPU steps in a row and the iPad lost the spread."
	"iso-rationale":          "ISO/IEC 25010 fault tolerance."
}
requirements: "GRN-REQ-56": {
	slug: "lab-clarity", "parent-id": "GRN-O4", criticality: "HIGH", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: every LAB explains itself. Must: Outbreak draws a darker 1 px line between HOUSEHOLDS when a cell is 3 to 9 px wide; the Threshold how-to line names the chosen level and the daily infection chance it gives, and the Act early line names whether distancing is on, the days left and the infected count; each result names the outcome, how the score is made, what each star needs, one tip when below 3 stars, and that the bet does not change the stars; the One spark debrief adds How to win. Every Colonies MODEL card has What it is, What to do (with how the MODEL ends), Colours, What you will see and Where it is real, its result card has What happened, Why and Where it is real, and the LAB bar keeps a colour legend; at 28 CSS px per cell or more the rock-paper-scissors cells carry the outline of their animal (OWNER GRN-IN-103, GRN-IN-104, GRN-IN-105, GRN-IN-107)."
	"goal-rationale":         "The OWNER could not see the HOUSEHOLDS, did not know what to do in Threshold and Act early, read a 0-star result with a right bet as a contradiction, and asked what each Colonies MODEL shows and how it ends."
	"iso-rationale":          "ISO/IEC 25010 appropriateness recognizability and learnability."
}
requirements: "GRN-REQ-57": {
	slug: "lab-speed", "parent-id": "GRN-O4", criticality: "MEDIUM", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-32"
	statement:                "Type: Function. Gist: LAB speed. Must: Every running LAB except One spark shows a Speed button that steps through x1, x2, x4, x1/4 and x1/2 and multiplies the steps a second of the SCENARIO or MODEL (OWNER GRN-IN-106)."
	"goal-rationale":         "The OWNER found the MODELS too fast to follow and asked for a speed control."
	"iso-rationale":          "ISO/IEC 25010 operability."
}
requirements: "GRN-REQ-58": {
	slug: "game-labs", "parent-id": "GRN-O4", criticality: "HIGH", revision: "0.0.4", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: Wildfire, Blackout and Swarm LABS. Must: The Labs menu lists Wildfire, Blackout and Swarm with 2 SCENARIOS each and a Sandbox, and no LAB as coming. Wildfire runs a forest fire after Drossel-Schwabl with tree age and weather: a year is 100 steps (spring, summer, autumn, winter); trees grow on bare ground except in winter; from mid-spring to the end of summer trees older than 150 steps are dry, the rest green; a burning CELL sets a neighbour alight with 90 % (dry tree, town) or 8 % (green tree); snow divides the chance by 10 and rain (a few showers a year) by 4 and ends dryness; the wind (direction and speed 0 to 4, new every 25 steps, shown in the LAB bar with the season and weather) multiplies the chance downwind by 1 + speed/2 and throws sparks over water, firebreak or bare ground narrower than its speed; lightning strikes dry trees only and is ringed on the field; rivers stop fire; the Air drop tool puts out and wets a 9 by 9 square 15 steps after the call and can be called every 60 steps. Firebreaks (wind up to 2) gives 70 firebreak CELLS to drag before an 800-step season and scores the share of the town left; Hold the river is one dry summer of 120 steps: a fire front starts along the west edge, the wind blows east at 3 or 4 (so sparks cross the river 2 CELLS wide) and there is no lightning; before Run and during play it gives 8 burns of an 11 by 11 square and the Air drop, and scores the share of the forest east of the river that burns (stars at 1, 10, 40 %). The legend lists only what the SCENARIO has. Blackout runs the BTW sandpile as a loaded network (a node with 4 units fails and passes one to each neighbour): Shed load gives 20 sheds of a 5 by 5 square during 1 500 units of load; Spare capacity gives 9 relief nodes that absorb load before the run; both score the largest cascade. Swarm holds one robot a CELL: a robot that enters a beacon takes its direction for 5 moves (2, 3, 5, 8 or 12 in the Sandbox, by the Beacon button) or until a wall or robot stops it; a robot with no direction moves at random relative to its heading, ahead, left, right or back with 40, 25, 25, 10 %, or 0, 25, 25, 50 % when the CELL ahead is blocked, blocked choices dropping out; a tap places a beacon pointing east and further taps turn it and remove it, a drag lays a row and a drag from a beacon erases one. Deliver needs 290 of 300 robots at the target past hazards and scores the beacons (stars at 13, 18, 30 of 40); Cover needs 90 % of a building visited within 180 steps and scores the beacons (stars at 2, 4, 8 of 20). Each SCENARIO has a short start card and Rules (GRN-REQ-59) with What it is, The model, What to do, The end, Stars, Tools and Colours, a result with its score, star rules and a tip, and a debrief with What happened, Why, How to win, Where it is real with a source, and What the model leaves out; each Sandbox has every tool of its LAB and no end; the Speed control applies (OWNER GRN-IN-40, GRN-IN-109, GRN-IN-116, GRN-IN-117, GRN-IN-118, GRN-IN-123, GRN-IN-124, GRN-IN-126)."
	"goal-rationale":         "The OWNER approved the four-Lab gameplay proposal and asked to build Blackout, Swarm and Wildfire after the clarity fixes."
	"iso-rationale":          "ISO/IEC 25010 functional completeness and appropriateness recognizability."
}
requirements: "GRN-REQ-59": {
	slug: "lab-rules", "parent-id": "GRN-O4", criticality: "HIGH", revision: "0.0.2", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-34"
	statement:                "Type: Function. Gist: rules at any time. Must: The Labs menu is one list with no group headers, every item named LAB: item (Swarm: Deliver, Outbreak: Sandbox); the LAB bar has a Rules link that opens the full rules of the SCENARIO, MODEL or Sandbox on screen at any time (what it is, the model, what to do, the end, the stars, the tools, the colours) and holds the MODEL until Got it or the link closes them; every start card shows only the first two sentences of the brief, the goal and a pointer to Rules, with Start and Rules buttons. In Swarm a press on a beacon followed by a drag erases every beacon on the way and gives its budget back. No LAB has a bet. Every result shows the stars and a verdict (Goal not reached, A result: 1 star, Good: 2 stars, Excellent: 3 stars), what happened, a meter whose ticks are the star thresholds, and one next step: below 3 stars a concrete fix (in Swarm Deliver the CELL where one robot following the beacons from the source would stop, ringed on the field; below 3 stars after a pass, the beacons used against the 3-star limit), at 3 stars a pointer to the Debrief or the next SCENARIO; Replay is the main button below 3 stars. Every debrief shows You did it or What happened, Why, How to do better only below 3 stars, In real life with a source; Hint and What the model leaves out move to Rules The Outbreak Sandbox runs 10/3 days a second at x1, has Pause, pauses by itself when no HOUSEHOLD is infected or 90 % have been ill (the LAB bar says which), shows the colour legend in the second line, explains the chart (red: infected now scaled to its peak; grey: share ever infected) on hover and in Rules, and its Vaccinate and Quarantine reach every CELL a mouse drag passes; Quarantine acts on infected HOUSEHOLDS only (OWNER GRN-IN-110, GRN-IN-112, GRN-IN-113, GRN-IN-114, GRN-IN-115, GRN-IN-119, GRN-IN-120, GRN-IN-121, GRN-IN-122)."
	"goal-rationale":         "The OWNER found the long start cards hard to use and the group headers redundant, wanted the rules reachable during play, and had to remove beacons one tap at a time."
	"iso-rationale":          "ISO/IEC 25010 learnability and operability."
}
requirements: "GRN-REQ-54": {
	slug: "clear-field", "parent-id": "GRN-O1", criticality: "MEDIUM", revision: "0.0.1", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-23"
	statement:                "Type: Function. Gist: empty the field. Must: The Clear button, last in the dock, closes any open menu, stops a BLITZ and lays the empty field: every CELL of the GRID holds 0 GRAINS, the rule, its settings, the PALETTE and the GRID size stay as chosen, and the empty field is the PRESET laid again after a GRID size change (OWNER GRN-IN-80)."
	"goal-rationale":         "The OWNER asked for a reset to an empty board, one tap from the dock instead of the Presets menu."
	"iso-rationale":          "ISO/IEC 25010 operability."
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
	slug: "avalanche-blitz", "parent-id": "GRN-O2", criticality: "MEDIUM", revision: "0.0.6", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
	statement:                "Type: Function. Gist: 30 s BLITZ. Must: Start a 30 s BLITZ on a near-critical field under BTW 4 at zoom 3.2; each tap adds 1 GRAIN and the dock shows 1; score AVALANCHE size times combo; at 30 s or Stop end the BLITZ, record the best score and set the DROP AMOUNT chosen during the BLITZ, else the one before it."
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
	"requirement-refs": ["GRN-REQ-01", "GRN-REQ-02", "GRN-REQ-03", "GRN-REQ-05", "GRN-REQ-06", "GRN-REQ-09", "GRN-REQ-10", "GRN-REQ-11", "GRN-REQ-12", "GRN-REQ-13", "GRN-REQ-14", "GRN-REQ-15", "GRN-REQ-16", "GRN-REQ-17", "GRN-REQ-18", "GRN-REQ-19", "GRN-REQ-20", "GRN-REQ-26", "GRN-REQ-27", "GRN-REQ-28", "GRN-REQ-29", "GRN-REQ-30", "GRN-REQ-31", "GRN-REQ-48", "GRN-REQ-49", "GRN-REQ-54"]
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
capabilities: "labs": {
	"objective-id": "GRN-O4", "target-actors": ["visitor"], surface: "https://HOSTNAME"
	"intended-outcome": "A visitor tests a strategy against a real-life problem in a MODEL and learns why it worked or failed."
	conditions:         "As simulation; storage optional."
	"requirement-refs": ["GRN-REQ-40", "GRN-REQ-41", "GRN-REQ-42", "GRN-REQ-43", "GRN-REQ-44", "GRN-REQ-45", "GRN-REQ-46", "GRN-REQ-47", "GRN-REQ-50", "GRN-REQ-51", "GRN-REQ-52", "GRN-REQ-53", "GRN-REQ-55", "GRN-REQ-56", "GRN-REQ-57", "GRN-REQ-58", "GRN-REQ-59"]
	"realization-refs": ["GRN-COMP-01"]
}

requirements: "GRN-REQ-31": {
	slug: "engine-fallback", "parent-id": "GRN-O1", criticality: "HIGH", revision: "0.0.7", "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-19"
	statement:                "Type: Function. Gist: works on every WebGL2 browser. Must: The field drops, topples and follows rule changes on a browser whose GPU loses the simulation's writes (iPad WebKit): at start a self-test steps known GRIDS of the 4 rules, one with a pile of 262 144 GRAINS, through both textures and compares them with a CPU engine of the same rules; a difference, a GL error or a missing program, and at run time drops missing from the GRID sum (read when their AVALANCHE ends or when they topple nothing), unstable CELLS that do not topple in 4 samples, or a GPU step of the GRID during an AVALANCHE that differs from the CPU engine's step (checked every 2 s for the first 3 checks after a new GRID or drop, then every 15 s), move the field to the CPU engine with its GRID and the lost drops; GRID reads use RGBA_INTEGER; ?cpu forces the CPU engine and ?diag shows renderer, programs, framebuffers, self-test and engine (OWNER GRN-IN-80, GRN-IN-81, GRN-IN-83, GRN-IN-100)."
	"goal-rationale":         "On the OWNER's iPad a tap and a rule change did nothing and the Colonies flask flickered: one ping-pong texture stayed stale; later the 262 144 preset froze after one step."
	"iso-rationale":          "ISO/IEC 25010 compatibility (interoperability) and fault tolerance."
}
