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
checks: "GRN-AC-02/run-2": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "paused, one click at cell (256,256): playing true, gridSum 64, totalGrains 64, HUD \"64 grains\"; after settle gridSum 64", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:35:15Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-03/run-2": {
	"check-ref": "GRN-AC-03", "criterion-ref": "GRN-AC-03", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "ANALYSIS"
	"method-ref": "docs/records/acceptance.cue GRN-AC-03 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-03 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-03 expected-result"
	"observed-result": "5 palettes rise strictly; tier-0 luminance 0.0038 to 0.0077; minimum hot-to-tier distance 68.1; 4 non-white tier-3 colours", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:35:24Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-10/run-2": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "playing after Play, Play, Space, badge, Play+Space: false, true, false, true, true; badge matches", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:36:16Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-11/run-2": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "chips 1 to 128 each set dropAmount, one active chip, label and gridSum N; G 6 times gave 1, 4, 16, 32, 64, 128", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:39:46Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-12/run-2": {
	"check-ref": "GRN-AC-12", "criterion-ref": "GRN-AC-12", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-12 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-12 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-12 expected-result"
	"observed-result": "chips 256, 1000, 10000, 65536 set the amount; 777 gave 777; 5000000 gave 1000000; 0 gave 1; slider 500 gave 1000; one tap added 1000", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:41:44Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-13/run-2": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag 16 added 12 drag drops, Off added 0; Space mid-drag left playing false after the drag", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:53:50Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-14/run-2": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "hold 32 for 4 s: 3 hold drops, gridSum 97 = 1 + 32 x 3; Off added 0; Space during a hold left playing false after release", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:56:33Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-22/run-2": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "BTW 4, zoom 3.2, label +1; chip 16 left +1; one click +1 GRAIN; end: bestBlitz 2958 = score, amount 16, label +16; Stop ended a new BLITZ with amount 16", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:58:43Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-26/run-2": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "76f470d5ec6224a508a863cf6ddffe4c2b50fb70", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "zoom 4.72, paused; inspector visible with \"3 grains · Sandstone\"; cell(256,256) = 3", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T10:49:57Z", "recorded-at": "2026-12-01T10:59:39Z", "evidence-refs": ["trace.json#grn_review_fixes"]
}
checks: "GRN-AC-08/run-2": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "31296095f91ec97d6ff7781038b574eb96ed245f"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD 3129609"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula completed with conclusion success at 2026-12-01T11:02:58Z for main 3129609.", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:02:58Z", "recorded-at": "2026-12-01T11:03:21Z", "evidence-refs": ["trace.json#grn_prod_check_pr6"]
}
checks: "GRN-AC-01/run-3": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-02/run-3": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-03/run-3": {
	"check-ref": "GRN-AC-03", "criterion-ref": "GRN-AC-03", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "ANALYSIS"
	"method-ref": "docs/records/acceptance.cue GRN-AC-03 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-03 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-03 expected-result"
	"observed-result": "5 palettes monotonic, tinted empty tiers #12302e #161d3d #22262d #1a1040 #2e1512, hot colours distinct, 4 non-white finals", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-04/run-3": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 93→99; 6 rapid taps gave 3 XP in 3.4 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-05/run-3": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-06/run-3": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU (button \"EN\") and stores it; field, rule, palette, amount and zoom kept (65664 GRAINS)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-09/run-3": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu selects 4 rules: BTW Hex, Manna, Directed, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-10/run-3": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-11/run-3": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "drop menu chips 1..128 set the amount, label and selected chip; a tap adds exactly that amount; G cycles; no chip row outside the menu", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-12/run-3": {
	"check-ref": "GRN-AC-12", "criterion-ref": "GRN-AC-12", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-12 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-12 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-12 expected-result"
	"observed-result": "menu chips, exact input (clamped to 1..1 000 000) and slider set the tap amount", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-13/run-3": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-14/run-3": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 7 × 32 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-15/run-3": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ and menu Reset zero it", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-16/run-3": {
	"check-ref": "GRN-AC-16", "criterion-ref": "GRN-AC-16", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-16 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-16 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-16 expected-result"
	"observed-result": "buttons zoom ×1.65, wheel zooms, bounds 0.55..58, zoomed-out GRID centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-17/run-3": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-18/run-3": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-19/run-3": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via menu (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal), switch button and C key", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-20/run-3": {
	"check-ref": "GRN-AC-20", "criterion-ref": "GRN-AC-20", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-20 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-20 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-20 expected-result"
	"observed-result": "center65k 65536, center262k 262144, center1m 1048576, identity 43168, random3 655254, clear 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-21/run-3": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render; missions explain XP and combo, 6 missions with steps and progress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-22/run-3": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 4826 after 13 taps, end at 0 s records best 4826, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-23/run-3": {
	"check-ref": "GRN-AC-23", "criterion-ref": "GRN-AC-23", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-23 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-23 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-23 expected-result"
	"observed-result": "reset progress needs 2 clicks and zeroes XP", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-24/run-3": {
	"check-ref": "GRN-AC-24", "criterion-ref": "GRN-AC-24", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-24 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-24 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-24 expected-result"
	"observed-result": "sound toggles on and off", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-25/run-3": {
	"check-ref": "GRN-AC-25", "criterion-ref": "GRN-AC-25", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-25 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-25 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-25 expected-result"
	"observed-result": "XP 51, 1 drops and palettes restored after reload; storage throwing raises no error", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-26/run-3": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-27/run-3": {
	"check-ref": "GRN-AC-27", "criterion-ref": "GRN-AC-27", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-27 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-27 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-27 expected-result"
	"observed-result": "16 controls carry a hint and test code; hovering the drop button shows \"N-AC-11, GRN-AC-12, GRN-AC-13, GRN-AC-14\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-28/run-3": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "fd27678a4819dffbc797590fc634db9ee6f57d3b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "one centred top bar; drop counter above the dock; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:51:40Z", "recorded-at": "2026-12-01T11:53:49Z", "evidence-refs": ["trace.json#grn_acceptance_run_fd27678"]
}
checks: "GRN-AC-08/run-3": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "a61b33c66f778829d1c6d508e6c8f6bb217ed737"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD a61b33c"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula completed with conclusion success at 2026-12-01T11:56:11Z for main a61b33c (PR #8).", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T11:56:11Z", "recorded-at": "2026-12-01T11:57:02Z", "evidence-refs": ["trace.json#grn_prod_check_pr8"]
}
checks: "GRN-AC-07/run-3": {
	"check-ref": "GRN-AC-07", "criterion-ref": "GRN-AC-07", "target-ref": "https://granula.alxevt.com", "target-revision": "a61b33c66f778829d1c6d508e6c8f6bb217ed737"
	"method-ref": "docs/records/acceptance.cue GRN-AC-07 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-07 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-07 expected-result"
	"observed-result": "NOT-RUN: curl from the cloud container got CONNECT tunnel failed, response 403 from the agent proxy (CHANGE-PROTOCOL HG2).", status: null, "FailStatusInfo": "NOT-RUN: the proxy blocks *.alxevt.com; the OWNER checks the HOSTNAME in a browser during GRN-VAL-AC01."
	"observed-at": "2026-12-01T11:57:08Z", "recorded-at": "2026-12-01T11:57:09Z", "evidence-refs": ["trace.json#grn_prod_check_pr8"]
}

// Run-4: patch 1.3.1 candidate 5f3376b (public/ equals the release head); the criteria GRN-LR-17 changed and those its code touches.
// GRN-AC-01 and GRN-AC-05 ran on dcaf5c4, whose public/ differs from 5f3376b only in the Lightning rename of 2 strings.
checks: "GRN-AC-01/run-4": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "dcaf5c466dc31972b47275f3c0e637298ca937c9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:12:00Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-02/run-4": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64; edge drop settles to 111 with the total equal; a field press closes rule, preset, material, drop, game without dropping", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-04/run-4": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 0→41; 6 rapid taps gave 6 XP in 16.5 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:08:46Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-05/run-4": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "dcaf5c466dc31972b47275f3c0e637298ca937c9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:12:00Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-06/run-4": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU in place, no reload (button \"EN\"), stores it; field, rule, palette, amount and zoom kept (65664 GRAINS)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-09/run-4": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu ordered 2, 3, 0, 1 with capacities 1, 1, 3, 5; selects 4 rules: BTW Hex, Manna, Lightning, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-10/run-4": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:50:40Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-11/run-4": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "drop menu chips 1..128 set the amount, label and selected chip; a tap adds exactly that amount; G cycles; no chip row outside the menu", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-13/run-4": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:50:40Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-14/run-4": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 3 × 32 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:50:40Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-15/run-4": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ and menu Reset zero it", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-19/run-4": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via the dock button (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal) with matching swatches; C cycles and wraps", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-21/run-4": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render; missions explain XP and combo, 6 missions with steps and progress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:50:40Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-22/run-4": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 2315 after 13 taps, end at 0 s records best 2315, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:21:53Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-26/run-4": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-27/run-4": {
	"check-ref": "GRN-AC-27", "criterion-ref": "GRN-AC-27", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-27 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-27 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-27 expected-result"
	"observed-result": "15 controls carry a hint and test code; hovering the drop button shows \"N-AC-11, GRN-AC-12, GRN-AC-13, GRN-AC-14\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-28/run-4": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "one centred top bar; drop button and counter above the dock; dock Rule, Presets, Palette; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}

// Run-5: patch 1.3.1 candidate e7924a7 (the release tree of public/). GRN-AC-05, 06, 18, 21, 22, 26 to 28 ran on e7924a7; GRN-AC-02 and GRN-AC-15 ran again on
// e7924a7 after the driver waited for the menu animation. The others ran on d0a3ee5, whose public/ differs from e7924a7 only in top bar CSS and the counter markup;
// the driver named GRN-AC-31 by its old id GRN-AC-29 in that run (renumbered in b74ff4a, since GRN-AC-29 belongs to release 1.4.0).
checks: "GRN-AC-01/run-5": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-02/run-5": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64; edge drop settles to 111 with the total equal; a field press closes rule, preset, material, drop, game without dropping", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:53:26Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-04/run-5": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 97→103; 6 rapid taps gave 6 XP in 6.7 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-05/run-5": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-06/run-5": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU in place, no reload (button \"EN\"), stores it; field, rule, palette, amount and zoom kept (65664 GRAINS)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-09/run-5": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu ordered 2, 3, 0, 1 with capacities 1, 1, 3, 5; selects 4 rules: BTW Hex, Manna, Lightning, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-10/run-5": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-11/run-5": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "drop menu chips 1..128 set the amount, label and selected chip; a tap adds exactly that amount; G cycles; no chip row outside the menu", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-13/run-5": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-14/run-5": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 2 × 32 GRAINS; Off drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-15/run-5": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ and menu Reset zero it", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:53:26Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-18/run-5": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-19/run-5": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via the dock button (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal) with matching swatches; C cycles and wraps", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-21/run-5": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render; missions explain XP and combo, 6 missions with steps and progress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-22/run-5": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 999 after 13 taps, end at 0 s records best 999, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-26/run-5": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-27/run-5": {
	"check-ref": "GRN-AC-27", "criterion-ref": "GRN-AC-27", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-27 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-27 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-27 expected-result"
	"observed-result": "15 controls carry a hint and test code; hovering the drop button shows \"N-AC-11, GRN-AC-12, GRN-AC-13, GRN-AC-14\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-28/run-5": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "e7924a715d0ef009c18cf0b2d0944bc2a62b6c6b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:48:48Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-31/run-5": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d0a3ee5b7f5d11cd103e686b5594fff8ffaaa0b7", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:03:20Z", "recorded-at": "2026-12-01T17:54:00Z", "evidence-refs": ["trace.json#grn_patch131_run5"]
}
checks: "GRN-AC-08/run-5": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "692690cd6ff2dd1f3501824fb48689231def9502"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD 692690c"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula completed with conclusion success at 2026-12-01T17:55:42Z for main 692690c (PR #13, patch 1.3.1).", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:55:42Z", "recorded-at": "2026-12-01T18:05:00Z", "evidence-refs": ["trace.json#grn_prod_check_pr13"]
}

// Run-9: patch 1.3.2 candidate bb4fb00 (two-finger drag, GRN-LR-18): the criteria whose code the camera clamp touches. Run-6 to run-8 belong to
// the release line of THREAD TH-1. The same GRN-AC-17 driver step failed on main 692690c (camY stayed 0.5 at 18:49:33Z), as the OWNER saw.
checks: "GRN-AC-16/run-9": {
	"check-ref": "GRN-AC-16", "criterion-ref": "GRN-AC-16", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "bb4fb006ca0d1fc21c5204b6bff52b4f9355fde0", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-16 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-16 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-16 expected-result"
	"observed-result": "buttons zoom ×1.65, wheel zooms, bounds 0.55..58, zoomed-out GRID centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:05:03Z", "recorded-at": "2026-12-01T19:08:00Z", "evidence-refs": ["trace.json#grn_patch132"]
}
checks: "GRN-AC-17/run-9": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "bb4fb006ca0d1fc21c5204b6bff52b4f9355fde0", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS; 390x844 two-finger drag moves camY 0.500 -> 0.866 -> 0.134, stops at -0.031 with the GRID on screen (y 0..409), 0 recentres", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:55:27Z", "recorded-at": "2026-12-01T19:08:00Z", "evidence-refs": ["trace.json#grn_patch132"]
}
checks: "GRN-AC-18/run-9": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "bb4fb006ca0d1fc21c5204b6bff52b4f9355fde0", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:05:03Z", "recorded-at": "2026-12-01T19:08:00Z", "evidence-refs": ["trace.json#grn_patch132"]
}
checks: "GRN-AC-26/run-9": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "bb4fb006ca0d1fc21c5204b6bff52b4f9355fde0", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:05:03Z", "recorded-at": "2026-12-01T19:08:00Z", "evidence-refs": ["trace.json#grn_patch132"]
}

// Run-11 (TH-2 takes odd run numbers from run-11 on, TH-1 even ones): patch 1.3.3. GRN-AC-04, 22 and 31 ran on d509464; GRN-AC-02, 10, 20 and 25 on
// 450dcdc, whose public/ differs only in the run-time guard (lost drops found when only some are missing or when they topple nothing).
checks: "GRN-AC-02/run-11": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "450dcdc397b7a72c858acdc82a72d0f01b169898", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64; edge drop settles to 111 with the total equal; a field press closes rule, preset, material, drop, game without dropping", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T20:59:29Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-04/run-11": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d5094647b8feb39ba83bcd3d7e1f0f13b5e21815", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 0→41; 6 rapid taps gave 6 XP in 7.3 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:04:21Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-10/run-11": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "450dcdc397b7a72c858acdc82a72d0f01b169898", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T20:59:29Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-20/run-11": {
	"check-ref": "GRN-AC-20", "criterion-ref": "GRN-AC-20", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "450dcdc397b7a72c858acdc82a72d0f01b169898", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-20 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-20 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-20 expected-result"
	"observed-result": "fresh page 0 GRAINS, 0 unstable, center65k 65536, center262k 262144, center1m 1048576, identity 43168, random3 655300, clear 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T20:59:29Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-22/run-11": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d5094647b8feb39ba83bcd3d7e1f0f13b5e21815", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 1103 after 13 taps, end at 0 s records best 1103, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:04:21Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-25/run-11": {
	"check-ref": "GRN-AC-25", "criterion-ref": "GRN-AC-25", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "450dcdc397b7a72c858acdc82a72d0f01b169898", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-25 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-25 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-25 expected-result"
	"observed-result": "XP 54, 1 drops and palettes restored after reload; storage throwing raises no error", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T20:59:29Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
checks: "GRN-AC-31/run-11": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "d5094647b8feb39ba83bcd3d7e1f0f13b5e21815", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU; 262 144 preset keeps all GRAINS and grows: plain rule 0 GPU (unstable 1908 -> 2201), plain rule 2 GPU (unstable 26 -> 44), gpufault=state0 rule 0 CPU (unstable 9 -> 1249), gpufault=state1 rule 0 CPU (unstable 2201 -> 3233)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:04:21Z", "recorded-at": "2026-12-01T22:08:00Z", "evidence-refs": ["trace.json#grn_patch133"]
}
