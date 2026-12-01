package gmdefinitions

// VERIFICATION results of the GRN criteria (gm #CHECK_RESULT), one per criterion and candidate run.
// Writer: the DEV-LEAD, executing the FIXTURE INSTRUCTIONS of acceptance.cue in headless Chromium with SwiftShader WebGL2.

checks: [ID=string]: #CHECK_RESULT & {"check-result-id": ID, method: *"TEST" | "ANALYSIS" | "INSPECTION" | "DEMONSTRATION", "performer-ref": "DEV-LEAD"}

checks: "GRN-AC-01/run-1": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-02/run-1": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS and resumes a paused simulation", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-03/run-1": {
	"check-ref": "GRN-AC-03", "criterion-ref": "GRN-AC-03", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "ANALYSIS"
	"method-ref": "docs/records/acceptance.cue GRN-AC-03 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-03 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-03 expected-result"
	"observed-result": "5 palettes monotonic, hot colours distinct, 4 non-white finals", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-04/run-1": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"342 · +5 XP ×2\", XP 93→99; 6 rapid taps gave 2 XP in 1.9 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-05/run-1": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-06/run-1": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU (button \"EN\") and stores it", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-09/run-1": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu selects 4 rules: BTW Hex, Manna, Directed, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-10/run-1": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "Play button, Space and the paused badge toggle the simulation", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-11/run-1": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "6 quick chips set the amount, label and active chip; a tap adds exactly that amount; G cycles", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-12/run-1": {
	"check-ref": "GRN-AC-12", "criterion-ref": "GRN-AC-12", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-12 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-12 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-12 expected-result"
	"observed-result": "menu chips, exact input (clamped to 1..1 000 000) and slider set the tap amount", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-13/run-1": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-14/run-1": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 6 × 32 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-15/run-1": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ and menu Reset zero it", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-16/run-1": {
	"check-ref": "GRN-AC-16", "criterion-ref": "GRN-AC-16", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-16 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-16 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-16 expected-result"
	"observed-result": "buttons zoom ×1.65, wheel zooms, bounds 0.55..58, zoomed-out GRID centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-17/run-1": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-18/run-1": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-19/run-1": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via menu (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal), switch button and C key", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-20/run-1": {
	"check-ref": "GRN-AC-20", "criterion-ref": "GRN-AC-20", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-20 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-20 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-20 expected-result"
	"observed-result": "center65k 65536, center262k 262144, center1m 1048576, identity 43168, random3 655528, clear 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-21/run-1": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-22/run-1": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 560 after 13 taps, end at 0 s records best 560, stop works", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-23/run-1": {
	"check-ref": "GRN-AC-23", "criterion-ref": "GRN-AC-23", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-23 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-23 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-23 expected-result"
	"observed-result": "reset progress needs 2 clicks and zeroes XP", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-24/run-1": {
	"check-ref": "GRN-AC-24", "criterion-ref": "GRN-AC-24", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-24 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-24 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-24 expected-result"
	"observed-result": "sound toggles on and off", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-25/run-1": {
	"check-ref": "GRN-AC-25", "criterion-ref": "GRN-AC-25", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-25 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-25 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-25 expected-result"
	"observed-result": "XP 51, 1 drops and palettes restored after reload; storage throwing raises no error", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-26/run-1": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd26d7b687a053e5509eb04f792c3ae4b35445f9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:10:35Z", "recorded-at": "2026-12-01T10:10:51Z", "evidence-refs": ["trace.json#grn_acceptance_run"]
}
checks: "GRN-AC-07/run-1": {
	"check-ref": "GRN-AC-07", "criterion-ref": "GRN-AC-07", "target-ref": "https://granula.alxevt.com", "target-revision": "28a740fbe92b4a211d93ad059efa4616e88717a5"
	"method-ref": "docs/records/acceptance.cue GRN-AC-07 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-07 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-07 expected-result"
	"observed-result": "GET / 200 text/html with Content-Security-Policy and X-Content-Type-Options nosniff; body sha256 d86cd0f1 equals public/index.html; only granula.alxevt.com requested; GET /missing 404 with the 404 page.", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:13:23Z", "recorded-at": "2026-12-01T10:13:23Z", "evidence-refs": ["trace.json#grn_prod_check_pr4"]
}
checks: "GRN-AC-08/run-1": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "28a740fbe92b4a211d93ad059efa4616e88717a5"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD 28a740f"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula concluded success at 2026-12-01T10:13:01Z on main HEAD 28a740f.", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:13:01Z", "recorded-at": "2026-12-01T10:13:23Z", "evidence-refs": ["trace.json#grn_prod_check_pr4"]
}
