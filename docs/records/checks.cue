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
checks: "GRN-AC-40/run-1": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 64 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-41/run-1": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (412 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-42/run-1": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-43/run-1": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-44/run-1": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-45/run-1": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-46/run-1": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 5 | Infected 25 · Never infected 99.7 % | chart 434 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-47/run-1": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "3ba52dec5bea615dc390f7c1b45645f3fa2bb4f5", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T13:05:00Z", "recorded-at": "2026-12-01T13:12:17Z", "evidence-refs": ["trace.json#grn_labs_checks"]
}
checks: "GRN-AC-48/run-1": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "9.9 % beside the GRAIN total; sampled 26064, exact 26064", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-49/run-1": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "chips 256,512*,1024,2048; 1024: sum 65536, centre 1700; 256: sum 65536; after reload 1024 selected, sum 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-50/run-1": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,bio-reset,lab-menu,lab-exit; Stop and Resume; Exit restores 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-51/run-1": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 5.5 % / 3.3 % / 22.2 % over steps 100 to 600; tap seeds blue; flask after 400: yellow 69.7 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-52/run-1": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 36814 cells, rim 2785, inside 34029, empty 28722", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-53/run-1": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "b58e07701fe2c6e2725bcf687b1022c4636fd7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:30:00Z", "recorded-at": "2026-12-01T14:20:56Z", "evidence-refs": ["trace.json#grn_release15_checks"]
}
checks: "GRN-AC-48/run-2": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "7529c6c91e0903eab6b264c1467c9a8bada08c20", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "9.9 % beside the GRAIN total; sampled 26064, exact 26064", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:34:05Z", "recorded-at": "2026-12-01T14:34:05Z", "evidence-refs": ["trace.json#grn_release15_portrait"]
}
checks: "GRN-AC-49/run-2": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "7529c6c91e0903eab6b264c1467c9a8bada08c20", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 572; 256: sum 65536; after reload 1024 selected, sum 65536; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:34:05Z", "recorded-at": "2026-12-01T14:34:05Z", "evidence-refs": ["trace.json#grn_release15_portrait"]
}
checks: "GRN-AC-28/run-4": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5f3376b81ae4f3691d7815b0762574d157297b1e", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "one centred top bar; drop button and counter above the dock; dock Rule, Presets, Palette; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T14:37:08Z", "recorded-at": "2026-12-01T15:25:00Z", "evidence-refs": ["trace.json#grn_patch131_checks"]
}
checks: "GRN-AC-28/run-6": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "one centred top bar; drop button and counter above the dock; dock Rule, Presets, Palette, Labs, Clear at 640, 390 and 1280 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}
checks: "GRN-AC-50/run-2": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}
checks: "GRN-AC-51/run-2": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "GPU: plate minimum shares 5.5 % / 3.2 % / 22.2 % over steps 100 to 600; tap seeds blue; flask after 400 steps yellow 69.8 %, red and blue 0, bio-done card One strain is left: yellow. CPU (?biocpu, bio().gpu false): plate 9.6 % / 2.5 % / 20.3 %; flask yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}
checks: "GRN-AC-52/run-2": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "GPU: 37907 cells, rim 2925, inside 34982, empty 27629. CPU (?biocpu): 38203 cells, rim 2872, inside 35331, empty 27333", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}
checks: "GRN-AC-53/run-2": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}
checks: "GRN-AC-54/run-1": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c5c4bcefaa0d93d41a3eadea96c8f8b53c1b4be9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "field 65536 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T15:47:00Z", "recorded-at": "2026-12-01T15:47:00Z", "evidence-refs": ["trace.json#grn_release15_owner_video"]
}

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
checks: "GRN-AC-28/run-7": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "GPU: top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok. CPU (?cpu): top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-31/run-7": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-40/run-7": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "GPU: menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera. CPU (?cpu): menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-41/run-7": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "GPU: brief (412 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief. CPU (?cpu): brief (412 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-42/run-7": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "GPU: spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656. CPU (?cpu): spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656 (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-43/run-7": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "GPU: One spark 2 doses then day 1; recovered tap inert; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02. CPU (?cpu): One spark 2 doses then day 1; recovered tap inert; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02 (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-44/run-7": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "GPU: ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars. CPU (?cpu): ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-45/run-7": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "GPU: running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0. CPU (?cpu): running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0 (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-46/run-7": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "GPU: Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px. CPU (?cpu): Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-47/run-7": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "GPU: stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors. CPU (?cpu): stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors (on b0b815a, whose Outbreak code c9c8d93 keeps)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-48/run-7": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "GPU: 9.9 % beside the GRAIN total; sampled 26064, exact 26064. CPU (?cpu): 9.9 % beside the GRAIN total; sampled 26064, exact 26064", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-49/run-7": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "GPU: chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 856; 256: sum 65536; after reload 1024 selected, sum 65536; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90. CPU (?cpu): chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 856; 256: sum 65536; after reload 1024 selected, sum 65536; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-50/run-7": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "GPU: 4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores 65536. CPU (?cpu): 4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-51/run-7": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "GPU: plate minimum shares 5.5 % / 3.3 % / 22.2 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 69.8 %, red and blue 0. CPU (?cpu): plate minimum shares 9.7 % / 2.5 % / 20.4 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 601 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.1 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-52/run-7": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "GPU: after 150 steps: 37354 cells, rim 2871, inside 34483, empty 28182. CPU (?cpu): after 150 steps: 45327 cells, rim 3224, inside 42103, empty 20209", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-53/run-7": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "GPU: n 1436, radius 87.1, fill 0.060. CPU (?cpu): n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
}
checks: "GRN-AC-54/run-7": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "c9c8d93dbd002cf8772b24ce9d6cc687b654c09c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "GPU: field 65536 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied. CPU (?cpu): field 65536 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:13:00Z", "recorded-at": "2026-12-01T17:30:00Z", "evidence-refs": ["trace.json#grn_release15_sweep"]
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
checks: "GRN-AC-28/run-8": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "GPU: top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok. CPU (?cpu): top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-29/run-8": {
	"check-ref": "GRN-AC-29", "criterion-ref": "GRN-AC-29", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-29 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-29 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-29 expected-result"
	"observed-result": "GPU: 4 direction chips; ↘ xp+ym, ↙ xm+ym, ↖ xm+yp, ↗ xp+yp; label ends with the arrow. CPU (?cpu): 4 direction chips; ↘ xp+ym, ↙ xm+ym, ↖ xm+yp, ↗ xp+yp; label ends with the arrow", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-30/run-8": {
	"check-ref": "GRN-AC-30", "criterion-ref": "GRN-AC-30", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-30 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-30 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-30 expected-result"
	"observed-result": "GPU: spread 3: centre 0, 3 neighbours at 1, 256 settle; spread 2: centre 1, 2 neighbours at 1, 256 settle. CPU (?cpu): spread 3: centre 0, 3 neighbours at 1, 256 settle; spread 2: centre 1, 2 neighbours at 1, 256 settle", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-31/run-8": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-40/run-8": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "GPU: menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-41/run-8": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "GPU: brief (412 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-42/run-8": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "GPU: spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-43/run-8": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "GPU: One spark 2 doses then day 1; recovered tap inert; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-44/run-8": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "GPU: ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-45/run-8": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "GPU: running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-46/run-8": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "GPU: Outbreak · Act early | Day 5 | Infected 25 · Never infected 99.7 % | chart 434 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-47/run-8": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "GPU: stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-48/run-8": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "GPU: <0.1 % beside the GRAIN total; sampled 256, exact 256. CPU (?cpu): <0.1 % beside the GRAIN total; sampled 256, exact 256", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-49/run-8": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "GPU: chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 856; 256: sum 65536; after reload 1024 selected, sum 65536; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90. CPU (?cpu): chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 856; 256: sum 65536; after reload 1024 selected, sum 65536; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-50/run-8": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "GPU: 4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 2. CPU (?cpu): 4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-51/run-8": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "GPU: plate minimum shares 5.5 % / 3.3 % / 22.2 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 69.8 %, red and blue 0. CPU (?cpu): plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-52/run-8": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "GPU: after 150 steps: 37354 cells, rim 2871, inside 34483, empty 28182. CPU (?cpu): after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-53/run-8": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "GPU: n 1436, radius 87.1, fill 0.060. CPU (?cpu): n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-54/run-8": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "GPU: field 256 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied. CPU (?cpu): field 256 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-55/run-8": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "01de3bb18a46ba9d13c2476476e0af01ce47de3c", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, Colonies lag-2 equality 56 %, Outbreak day 47 I 515 R 1641; gpufault=lab0: CPU, Colonies lag-2 equality 56 %, Outbreak day 46 I 384 R 1220; gpufault=lab1: CPU, Colonies lag-2 equality 57 %, Outbreak day 48 I 408 R 1183", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T18:40:00Z", "recorded-at": "2026-12-01T18:50:00Z", "evidence-refs": ["trace.json#grn_release15_lab_guard"]
}
checks: "GRN-AC-08/run-5": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "692690cd6ff2dd1f3501824fb48689231def9502"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD 692690c"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula completed with conclusion success at 2026-12-01T17:55:42Z for main 692690c (PR #13, patch 1.3.1).", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T17:55:42Z", "recorded-at": "2026-12-01T18:05:00Z", "evidence-refs": ["trace.json#grn_prod_check_pr13"]
}

// Run-9: patch 1.3.2 candidate bb4fb00 (two-finger drag, GRN-LR-18), by THREAD TH-2; merged into the release.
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

// Run-10 (TH-1): the LAB criteria after the LABS moved to the CPU (GRN-LR-29): GRN-AC-40 to 47 on 8f388dc, GRN-AC-50 to 54 on 8b511ad (with patch 1.3.2),
// GRN-AC-55 on 4c27b60 (test hook labCells); headless Chromium with SwiftShader, run.js and run-1.5.0.js of the project files.
checks: "GRN-AC-40/run-10": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-41/run-10": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (474 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-42/run-10": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-43/run-10": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; 1 dose then the 4 s clock starts day 2; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-44/run-10": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-45/run-10": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 15 after 1.5 s; quarantined >=15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-46/run-10": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 5 | Infected 25 · Never infected 99.7 % | chart 434 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-47/run-10": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8f388dc768ae8a7b5993e28b71a3a909fef2c279", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu 3 stars after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-50/run-10": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8b511adf3ef4e2d3a55b173b0fccf6891d0f5df9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 65536", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:16:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-51/run-10": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8b511adf3ef4e2d3a55b173b0fccf6891d0f5df9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:17:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-52/run-10": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8b511adf3ef4e2d3a55b173b0fccf6891d0f5df9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:17:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-53/run-10": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8b511adf3ef4e2d3a55b173b0fccf6891d0f5df9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:17:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-54/run-10": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "8b511adf3ef4e2d3a55b173b0fccf6891d0f5df9", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "field 65536 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T19:18:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}
checks: "GRN-AC-55/run-10": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "4c27b60f8e517f90b7ee29c442713d5fbdbb210f", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 48 I 553 R 1904; labgpu: GPU, LAB GPU, 57 %, day 55 I 559 R 2260; labgpu&gpufault=lab0: CPU, LAB CPU, 57 %, day 46 I 473 R 1503; labgpu&gpufault=lab1: CPU, LAB CPU, 56 %, day 51 I 500 R 1416", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T20:02:00Z", "recorded-at": "2026-12-01T20:05:00Z", "evidence-refs": ["trace.json#grn_release15_lab_cpu"]
}

// Run-11 (TH-2): patch 1.3.3 (GRN-LR-19), merged into the release.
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


// Run-12 (TH-1): every driver criterion on the release candidate after the merge of patch 1.3.3 (public/ of 2188366 equals 2df7011);
// headless Chromium with SwiftShader, run-1.5.0.js and run.js of the project files. Supersedes run-3 to run-11 for the release.
checks: "GRN-AC-01/run-12": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-02/run-12": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-03/run-12": {
	"check-ref": "GRN-AC-03", "criterion-ref": "GRN-AC-03", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-03 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-03 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-03 expected-result"
	"observed-result": "5 palettes monotonic, tinted empty tiers #203e3c #2d3658 #343840 #362f62 #4b302c, hot colours distinct, 4 non-white finals", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-04/run-12": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 97→103; 6 rapid taps gave 3 XP in 3.7 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-05/run-12": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-06/run-12": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU in place, no reload (button \"EN\"), stores it; field, rule, palette, amount and zoom kept (128 GRAINS)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:26:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-09/run-12": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu selects 4 rules: BTW Hex, Manna, Lightning ↘, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-10/run-12": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-11/run-12": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "rows Tap, Drag, Hold; Tap chips 1..128 set the amount, label N without + and the selected chip; a tap adds exactly N; G cycles; no chip row outside the menu", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-12/run-12": {
	"check-ref": "GRN-AC-12", "criterion-ref": "GRN-AC-12", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-12 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-12 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-12 expected-result"
	"observed-result": "Tap: 12 equal chips in 2 rows from one left edge, 256..65K set 256..65536 with labels; second click turns Tap, Drag and Hold off; tap at 0 adds nothing; no +, Off, input or slider", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-13/run-12": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; drag at 0 drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-14/run-12": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 5 × 32 GRAINS; hold at 0 drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-15/run-12": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ zeroes it; the counter opens no menu; the drop button opens the drop menu, which holds no second counter or Reset", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:26:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-16/run-12": {
	"check-ref": "GRN-AC-16", "criterion-ref": "GRN-AC-16", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-16 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-16 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-16 expected-result"
	"observed-result": "buttons zoom ×1.65, wheel zooms, bounds 0.55..58, zoomed-out GRID centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-17/run-12": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-18/run-12": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred (1280x800)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:26:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-19/run-12": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via the dock palette button (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal), each with 4 squares of its tier colours; C cycles", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-20/run-12": {
	"check-ref": "GRN-AC-20", "criterion-ref": "GRN-AC-20", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-20 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-20 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-20 expected-result"
	"observed-result": "fresh page 0 GRAINS, 0 unstable, center65k 65536 rule 0, center262k 262144 rule 0, center1m 1048576 rule 0, twoPiles 65536 rule 0, identity 43168 rule 0, random3 655654 rule 0, maxStable 786432 rule 0, hex65k 65536 rule 1, mannaRice 173210 rule 2, directedSlope 196959 rule 3, clear 0 rule 3", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:26:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-21/run-12": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render; missions explain XP and combo, 6 missions with steps and progress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-22/run-12": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 4261 after 13 taps, end at 0 s records best 4261, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-23/run-12": {
	"check-ref": "GRN-AC-23", "criterion-ref": "GRN-AC-23", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-23 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-23 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-23 expected-result"
	"observed-result": "reset progress needs 2 clicks and zeroes XP", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-24/run-12": {
	"check-ref": "GRN-AC-24", "criterion-ref": "GRN-AC-24", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-24 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-24 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-24 expected-result"
	"observed-result": "sound toggles on and off", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-25/run-12": {
	"check-ref": "GRN-AC-25", "criterion-ref": "GRN-AC-25", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-25 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-25 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-25 expected-result"
	"observed-result": "XP 54, 1 drops and palettes restored after reload; storage throwing raises no error", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:26:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-26/run-12": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · colour Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-27/run-12": {
	"check-ref": "GRN-AC-27", "criterion-ref": "GRN-AC-27", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-27 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-27 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-27 expected-result"
	"observed-result": "23 controls carry a hint, an area code and a test code; the drop balloon starts with bold Grains; titles Rule, Presets, Palette, Grains, Game", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-28/run-12": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-29/run-12": {
	"check-ref": "GRN-AC-29", "criterion-ref": "GRN-AC-29", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-29 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-29 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-29 expected-result"
	"observed-result": "4 direction chips; ↘ xp+ym, ↙ xm+ym, ↖ xm+yp, ↗ xp+yp; label ends with the arrow", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-30/run-12": {
	"check-ref": "GRN-AC-30", "criterion-ref": "GRN-AC-30", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-30 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-30 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-30 expected-result"
	"observed-result": "spread 3: centre 0, 3 neighbours at 1, 256 settle; spread 2: centre 1, 2 neighbours at 1, 256 settle", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-31/run-12": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-40/run-12": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-41/run-12": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (495 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 4 parts + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-42/run-12": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 1656", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-43/run-12": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; front outlined, clock idle before the first dose; 1 dose then the 6 s clock starts day 2; 8 doses then inert; Threshold beta 0.1; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-44/run-12": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-45/run-12": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-46/run-12": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 5 | Infected 25 · Never infected 99.7 % | chart 434 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-47/run-12": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:24:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-48/run-12": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "<0.1 % beside the GRAIN total; sampled 256, exact 256", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-49/run-12": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 5x5 9412; 256: sum 65536; after reload 1024 selected, sum 0; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T22:36:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-50/run-12": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 256", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-51/run-12": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-52/run-12": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 38203 cells, rim 2872, inside 35331, empty 27333", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-53/run-12": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-54/run-12": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "field 256 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}
checks: "GRN-AC-55/run-12": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "2df7011367f5961646dd5365674cdbe60045f14b", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 56 %, Outbreak day 50 I 548 R 1843; labgpu: GPU, LAB GPU, Colonies lag-2 equality 58 %, Outbreak day 55 I 559 R 2260; labgpu&gpufault=lab0: CPU, LAB CPU, Colonies lag-2 equality 57 %, Outbreak day 46 I 437 R 1415; labgpu&gpufault=lab1: CPU, LAB CPU, Colonies lag-2 equality 57 %, Outbreak day 48 I 384 R 1090", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:21:00Z", "recorded-at": "2026-12-01T23:30:00Z", "evidence-refs": ["trace.json#grn_release15_run12"]
}

// Run-12 production check (TH-1): release PR #10 merged to main.
checks: "GRN-AC-08/run-12": {
	"check-ref": "GRN-AC-08", "criterion-ref": "GRN-AC-08", "target-ref": "Workers Builds: granula", "target-revision": "e7416d158466fedfb16c5a2db970dd2e2e0d2f26"
	"method-ref": "docs/records/acceptance.cue GRN-AC-08 action", "input-refs": ["GitHub check runs of main HEAD e7416d1"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-08 expected-result"
	"observed-result": "Workers Builds: granula completed with conclusion success at 2026-12-01T23:28:00Z for main e7416d1 (PR #10, release 1.4.0+1.5.0 with patches 1.3.1 to 1.3.3).", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-01T23:28:00Z", "recorded-at": "2026-12-01T23:40:00Z", "evidence-refs": ["trace.json#grn_prod_check_pr10"]
}

// Run-14 (TH-1): every driver criterion on the Labs clarity candidate 39ac041 (GRN-LR-32), headless Chromium (SwiftShader) in the cloud;
// AC-49 to AC-55 were repeated in smaller groups after the browser crashed following AC-49 in the full run.
checks: "GRN-AC-01/run-14": {
	"check-ref": "GRN-AC-01", "criterion-ref": "GRN-AC-01", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-01 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-01 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-01 expected-result"
	"observed-result": "BTW4, hex, Manna and directed rules topple and conserve GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-02/run-14": {
	"check-ref": "GRN-AC-02", "criterion-ref": "GRN-AC-02", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-02 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-02 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-02 expected-result"
	"observed-result": "tap adds exactly 64 GRAINS, the HUD total follows and settling keeps 64", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-03/run-14": {
	"check-ref": "GRN-AC-03", "criterion-ref": "GRN-AC-03", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-03 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-03 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-03 expected-result"
	"observed-result": "5 palettes monotonic, tinted empty tiers #203e3c #2d3658 #343840 #362f62 #4b302c, hot colours distinct, 4 non-white finals", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-04/run-14": {
	"check-ref": "GRN-AC-04", "criterion-ref": "GRN-AC-04", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-04 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-04 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-04 expected-result"
	"observed-result": "AVALANCHE pop \"Avalanche: 342 topplings / +5 XP · combo ×2\", dud pop \"+1 grain · no avalanche\", XP 100→106; 6 rapid taps gave 6 XP in 4.7 s", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-05/run-14": {
	"check-ref": "GRN-AC-05", "criterion-ref": "GRN-AC-05", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-05 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-05 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-05 expected-result"
	"observed-result": "1280x800 ok; 390x844 ok; no-WebGL2 notice en; no-WebGL2 notice ru", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-06/run-14": {
	"check-ref": "GRN-AC-06", "criterion-ref": "GRN-AC-06", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-06 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-06 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-06 expected-result"
	"observed-result": "EN has no Cyrillic in main view, 4 menus and 3 game tabs; toggle switches to RU in place, no reload (button \"EN\"), stores it; field, rule, palette, amount and zoom kept (128 GRAINS)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-09/run-14": {
	"check-ref": "GRN-AC-09", "criterion-ref": "GRN-AC-09", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-09 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-09 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-09 expected-result"
	"observed-result": "rule menu selects 4 rules: BTW Hex, Manna, Lightning ↘, BTW 4", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-10/run-14": {
	"check-ref": "GRN-AC-10", "criterion-ref": "GRN-AC-10", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-10 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-10 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-10 expected-result"
	"observed-result": "no Play button or paused badge; after Space the 64-GRAIN stack still topples", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-11/run-14": {
	"check-ref": "GRN-AC-11", "criterion-ref": "GRN-AC-11", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-11 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-11 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-11 expected-result"
	"observed-result": "rows Tap, Drag, Hold; Tap chips 1..128 set the amount, label N without + and the selected chip; a tap adds exactly N; G cycles; no chip row outside the menu", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-12/run-14": {
	"check-ref": "GRN-AC-12", "criterion-ref": "GRN-AC-12", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-12 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-12 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-12 expected-result"
	"observed-result": "Tap: 12 equal chips in 2 rows from one left edge, 256..65K set 256..65536 with labels; second click turns Tap, Drag and Hold off; tap at 0 adds nothing; no +, Off, input or slider", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-13/run-14": {
	"check-ref": "GRN-AC-13", "criterion-ref": "GRN-AC-13", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-13 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-13 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-13 expected-result"
	"observed-result": "drag of 60 px dropped 12 × 16 GRAINS; drag at 0 drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-14/run-14": {
	"check-ref": "GRN-AC-14", "criterion-ref": "GRN-AC-14", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-14 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-14 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-14 expected-result"
	"observed-result": "4 s hold dropped 4 × 32 GRAINS; hold at 0 drops none", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-15/run-14": {
	"check-ref": "GRN-AC-15", "criterion-ref": "GRN-AC-15", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-15 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-15 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-15 expected-result"
	"observed-result": "counter counts taps; HUD ↺ zeroes it; the counter opens no menu; the drop button opens the drop menu, which holds no second counter or Reset", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-16/run-14": {
	"check-ref": "GRN-AC-16", "criterion-ref": "GRN-AC-16", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-16 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-16 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-16 expected-result"
	"observed-result": "buttons zoom ×1.65, wheel zooms, bounds 0.55..58, zoomed-out GRID centred", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-17/run-14": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-18/run-14": {
	"check-ref": "GRN-AC-18", "criterion-ref": "GRN-AC-18", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-18 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-18 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-18 expected-result"
	"observed-result": "recentre button, Overview button, 0 and Home restore zoom 1.05 centred (1280x800)", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-19/run-14": {
	"check-ref": "GRN-AC-19", "criterion-ref": "GRN-AC-19", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-19 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-19 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-19 expected-result"
	"observed-result": "5 palettes via the dock palette button (Minerals, Monochrome, Neon, Kintsugi, Clay & Teal), each with 4 squares of its tier colours; C cycles", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-20/run-14": {
	"check-ref": "GRN-AC-20", "criterion-ref": "GRN-AC-20", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-20 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-20 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-20 expected-result"
	"observed-result": "fresh page 0 GRAINS, 0 unstable, center65k 65536 rule 0, center262k 262144 rule 0, center1m 1048576 rule 0, twoPiles 65536 rule 0, identity 43168 rule 0, random3 655540 rule 0, maxStable 786432 rule 0, hex65k 65536 rule 1, mannaRice 172809 rule 2, directedSlope 196790 rule 3, clear 0 rule 3", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-21/run-14": {
	"check-ref": "GRN-AC-21", "criterion-ref": "GRN-AC-21", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-21 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-21 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-21 expected-result"
	"observed-result": "HUD pill opens and closes the panel; 3 tabs render; missions explain XP and combo, 6 missions with steps and progress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-22/run-14": {
	"check-ref": "GRN-AC-22", "criterion-ref": "GRN-AC-22", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-22 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-22 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-22 expected-result"
	"observed-result": "Blitz: 1 GRAIN per tap, score 283 after 13 taps, end at 0 s records best 283, stop works, amount 16 after the end and after Stop", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-23/run-14": {
	"check-ref": "GRN-AC-23", "criterion-ref": "GRN-AC-23", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-23 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-23 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-23 expected-result"
	"observed-result": "reset progress needs 2 clicks and zeroes XP", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-24/run-14": {
	"check-ref": "GRN-AC-24", "criterion-ref": "GRN-AC-24", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-24 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-24 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-24 expected-result"
	"observed-result": "sound toggles on and off", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-25/run-14": {
	"check-ref": "GRN-AC-25", "criterion-ref": "GRN-AC-25", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-25 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-25 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-25 expected-result"
	"observed-result": "XP 54, 1 drops and palettes restored after reload; storage throwing raises no error", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-26/run-14": {
	"check-ref": "GRN-AC-26", "criterion-ref": "GRN-AC-26", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-26 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-26 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-26 expected-result"
	"observed-result": "inspector shows \"3 grains · colour Sandstone\"", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-27/run-14": {
	"check-ref": "GRN-AC-27", "criterion-ref": "GRN-AC-27", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-27 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-27 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-27 expected-result"
	"observed-result": "23 controls carry a hint, an area code and a test code; the drop balloon starts with bold Grains; titles Rule, Presets, Palette, Grains, Game", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-28/run-14": {
	"check-ref": "GRN-AC-28", "criterion-ref": "GRN-AC-28", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-28 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-28 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-28 expected-result"
	"observed-result": "top bar holds grains, zoom, inspector, drop counter, level; one bottom line Rule, Presets, Drop, Palette, Labs, Clear; 640px ok, 390px ok, 1280px ok", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-29/run-14": {
	"check-ref": "GRN-AC-29", "criterion-ref": "GRN-AC-29", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-29 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-29 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-29 expected-result"
	"observed-result": "4 direction chips; ↘ xp+ym, ↙ xm+ym, ↖ xm+yp, ↗ xp+yp; label ends with the arrow", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-30/run-14": {
	"check-ref": "GRN-AC-30", "criterion-ref": "GRN-AC-30", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-30 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-30 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-30 expected-result"
	"observed-result": "spread 3: centre 0, 3 neighbours at 1, 256 settle; spread 2: centre 1, 2 neighbours at 1, 256 settle", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-31/run-14": {
	"check-ref": "GRN-AC-31", "criterion-ref": "GRN-AC-31", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-31 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-31 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-31 expected-result"
	"observed-result": "a 64-GRAIN tap adds 64 to the GRID and the total: plain GPU, gpufault=init0 CPU, gpufault=init1 CPU, gpufault=run0 CPU, gpufault=run1 CPU, cpu CPU", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-40/run-14": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox + 3 coming; LAB hides SANDBOX controls; Blackout inert; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-41/run-14": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (532 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 5 parts (with How to win) + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-42/run-14": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 2576", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-43/run-14": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; front outlined, clock idle before the first dose; 1 dose then the 8 s clock starts day 2; 8 doses then inert; Threshold beta 0.1 and its how-to names 50 % and 10 %; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-44/run-14": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-45/run-14": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-46/run-14": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-47/run-14": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-48/run-14": {
	"check-ref": "GRN-AC-48", "criterion-ref": "GRN-AC-48", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-48 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-48 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-48 expected-result"
	"observed-result": "<0.1 % beside the GRAIN total; sampled 256, exact 256", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-49/run-14": {
	"check-ref": "GRN-AC-49", "criterion-ref": "GRN-AC-49", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-49 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-49 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-49 expected-result"
	"observed-result": "chips 256,512*,1024,2048,512×1024; 1024: sum 65536, centre 5x5 18728; 256: sum 65536; after reload 1024 selected, sum 0; phone 256,512,1024,512×1024, 512×1024 sum 65536, zoom 1.90", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-50/run-14": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,lab-speed,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-51/run-14": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-52/run-14": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-53/run-14": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-54/run-14": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "field 0 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-55/run-14": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 50 I 606 R 1946; labgpu: GPU, LAB GPU, Colonies lag-2 equality 59 %, Outbreak day 55 I 559 R 2260; labgpu&gpufault=lab0: CPU, LAB CPU, Colonies lag-2 equality 56 %, Outbreak day 46 I 582 R 1797; labgpu&gpufault=lab1: CPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 51 I 504 R 1432", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-56/run-14": {
	"check-ref": "GRN-AC-56", "criterion-ref": "GRN-AC-56", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-56 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-56 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-56 expected-result"
	"observed-result": "cycle Speed ×1 > Speed ×2 > Speed ×4 > Speed ×¼ > Speed ×½; plate 6 steps in 3 s at x1, 24 at x4; no Speed in One spark", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-57/run-14": {
	"check-ref": "GRN-AC-57", "criterion-ref": "GRN-AC-57", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "39ac0418fdfabc2a40d094ceba60b2673df28372", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-57 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-57 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-57 expected-result"
	"observed-result": "4 cards with 5 parts; Eden stops at 93.5 % step 201; DLA stops at the edge, step 47; plate ends at step 300 with 3 strains; icons: 0 px at fit, 16315 px zoomed, 3 in the top bar; Act early result: star rule, tip, bet note; Threshold grid contrast 217..310", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T08:40:00Z", "recorded-at": "2026-12-02T08:45:00Z", "evidence-refs": ["trace.json#grn_labs_clarity_run14"]
}
checks: "GRN-AC-40/run-16": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox, Blackout, Swarm and Wildfire with 2 SCENARIOS + Sandbox each; LAB hides SANDBOX controls; Blackout 1 opens from the LAB menu; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-41/run-16": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (532 chars) > bet 2 answers > play > result 3 stars, bet right > debrief 5 parts (with How to win) + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-42/run-16": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 2576", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-43/run-16": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; front outlined, clock idle before the first dose; 1 dose then the 8 s clock starts day 2; 8 doses then inert; Threshold beta 0.1 and its how-to names 50 % and 10 %; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-44/run-16": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-45/run-16": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 15 after 1.5 s; quarantined ≥15; beta 0.4; infect tap; Reset to day 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-46/run-16": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-47/run-16": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-56/run-16": {
	"check-ref": "GRN-AC-56", "criterion-ref": "GRN-AC-56", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-56 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-56 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-56 expected-result"
	"observed-result": "cycle Speed ×1 > Speed ×2 > Speed ×4 > Speed ×¼ > Speed ×½; plate 6 steps in 3 s at x1, 24 at x4; no Speed in One spark", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-57/run-16": {
	"check-ref": "GRN-AC-57", "criterion-ref": "GRN-AC-57", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-57 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-57 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-57 expected-result"
	"observed-result": "4 cards with 5 parts; Eden stops at 93.9 % step 202; DLA stops at the edge, step 45; plate ends at step 300 with 3 strains; icons: 0 px at fit, 16315 px zoomed, 3 in the top bar; Act early result: star rule, tip, bet note; Threshold grid contrast 217..310", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-58/run-16": {
	"check-ref": "GRN-AC-58", "criterion-ref": "GRN-AC-58", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-58 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-58 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-58 expected-result"
	"observed-result": "wf1 break 31 CELLS: town 100 %, 3 stars; no break: town 0 %; wf2 3 burns, largest fire 8709; sandbox: ignite, break, burn, suppress", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-59/run-16": {
	"check-ref": "GRN-AC-59", "criterion-ref": "GRN-AC-59", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-59 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-59 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-59 expected-result"
	"observed-result": "bo1 2 sheds, largest cascade 3031; bo2 3x3 relief: largest 1114, 3 stars; rings 249 px; none: 4096; sandbox: load, shed, relief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-60/run-16": {
	"check-ref": "GRN-AC-60", "criterion-ref": "GRN-AC-60", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-60 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-60 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-60 expected-result"
	"observed-result": "sw1 no beacons: 2 delivered; path of 49 beacons: 300 delivered, 0 lost, 3 stars, arrows 1370 px; sw2 no beacons: 90 % at step 444, 2 stars; sandbox: beacons, wall, hazard", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:18:09Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-50/run-16": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,lab-speed,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:19:59Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-51/run-16": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:19:59Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-52/run-16": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:19:59Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-53/run-16": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:19:59Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-54/run-16": {
	"check-ref": "GRN-AC-54", "criterion-ref": "GRN-AC-54", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-54 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-54 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-54 expected-result"
	"observed-result": "field 0 -> 0 GRAINS, rule kept, Clear last in the dock; Eden dish emptied", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:19:59Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-55/run-16": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "f0be370f2fe43458eef2b4173911b7c2f035a7f6", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 50 I 606 R 1946; labgpu: GPU, LAB GPU, Colonies lag-2 equality 58 %, Outbreak day 52 I 616 R 2180; labgpu&gpufault=lab0: CPU, LAB CPU, Colonies lag-2 equality 56 %, Outbreak day 40 I 513 R 1248; labgpu&gpufault=lab1: CPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 46 I 370 R 1035", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T09:29:54Z", "recorded-at": "2026-12-02T11:00:00Z", "evidence-refs": ["trace.json#grn_game_labs_run16"]
}
checks: "GRN-AC-17/run-18": {
	"check-ref": "GRN-AC-17", "criterion-ref": "GRN-AC-17", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-17 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-17 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-17 expected-result"
	"observed-result": "Shift+wheel, horizontal wheel and pan-mode drag move the camera without dropping GRAINS", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-40/run-18": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox, Blackout, Swarm and Wildfire with 2 SCENARIOS + Sandbox each; LAB hides SANDBOX controls; Blackout 1 opens from the LAB menu; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-41/run-18": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (269 chars) > Start > play > result Excellent: 3 stars with a 2-tick meter, no bet > debrief You did it, Why, In real life, no bet + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-42/run-18": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 2576", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-43/run-18": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; front outlined, clock idle before the first dose; 1 dose then the 8 s clock starts day 2; 8 doses then inert; Threshold beta 0.1 and its how-to names 50 % and 10 %; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-44/run-18": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-45/run-18": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 5 after 1.5 s at x1; Pause holds, Resume goes on; a 2-event drag quarantines the 1 infected households on its row and no healthy one, they recover; beta 0.4; infect tap; Reset to day 0; auto pause (ninety) at day 125; chart explained", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-46/run-18": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-47/run-18": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-56/run-18": {
	"check-ref": "GRN-AC-56", "criterion-ref": "GRN-AC-56", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-56 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-56 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-56 expected-result"
	"observed-result": "cycle Speed ×1 > Speed ×2 > Speed ×4 > Speed ×¼ > Speed ×½; plate 6 steps in 3 s at x1, 24 at x4; no Speed in One spark", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-57/run-18": {
	"check-ref": "GRN-AC-57", "criterion-ref": "GRN-AC-57", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-57 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-57 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-57 expected-result"
	"observed-result": "4 cards with 5 parts; Eden stops at 93.5 % step 201; DLA stops at the edge, step 47; plate ends at step 300 with 3 strains; icons: 0 px at fit, 16315 px zoomed, 3 in the top bar; Act early result: meter 96, 90, 50 and the next step; Threshold grid contrast 217..310", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-58/run-18": {
	"check-ref": "GRN-AC-58", "criterion-ref": "GRN-AC-58", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-58 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-58 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-58 expected-result"
	"observed-result": "wf1 break 64 CELLS in 2 lines: town 100 %, 3 stars; legend green, dry, firebreak, town; no break: town 1 %; wf2 3 burns; plane call queued (dashed square 360 px), refused again before 60 steps, water on 81 CELLS 15 steps later; top bar \"Spring, dry, wind → 2\"; wf2 3 burns, largest fire 1253; sandbox: ignite, break, burn, suppress, plane; seasons 1,2,3s,0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-59/run-18": {
	"check-ref": "GRN-AC-59", "criterion-ref": "GRN-AC-59", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-59 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-59 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-59 expected-result"
	"observed-result": "bo1 2 sheds, largest cascade 3031; bo2 3x3 relief: largest 1114, 3 stars; rings 249 px; none: 4096; sandbox: load, shed, relief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-60/run-18": {
	"check-ref": "GRN-AC-60", "criterion-ref": "GRN-AC-60", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-60 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-60 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-60 expected-result"
	"observed-result": "sw1 no beacons: 4 delivered, 187 lost, 0 stars; chain of 13 tapped beacons: 300 delivered, 0 lost, score 13 beacons, 3 stars, arrows 654 px; sw2 no beacons: 83 % in 180 steps, 0 stars; 2 beacons: 90 % at step 178, 3 stars; sandbox: beacons, wall, hazard; Beacon 5 moves, a tap makes 8, the cycle returns to 5", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-61/run-18": {
	"check-ref": "GRN-AC-61", "criterion-ref": "GRN-AC-61", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-61 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-61 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-61 expected-result"
	"observed-result": "menu 18 items with LAB prefixes, 0 headers; Rules hold the MODEL at step 9, close resumes to 23; drag sets 25 beacons, erase drag leaves 10; no bet; result names the missing source beacon, ring at CELL 325; debrief without a bet; Ctrl-drag camX 0.500 -> 0.507, 0 GRAINS dropped", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:08:05Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-30/run-18": {
	"check-ref": "GRN-AC-30", "criterion-ref": "GRN-AC-30", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-30 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-30 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-30 expected-result"
	"observed-result": "spread 3: centre 0, 3 neighbours at 1, 256 settle; spread 2: centre 1, 2 neighbours at 1, 256 settle", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:13:22Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-50/run-18": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,lab-speed,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 256", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:13:22Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-51/run-18": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:13:22Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-52/run-18": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:13:22Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-53/run-18": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:13:22Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-55/run-18": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "379af9bbc37577b279f9ad156902659d5e418865", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 35 I 459 R 1047; labgpu: GPU, LAB GPU, Colonies lag-2 equality 58 %, Outbreak day 35 I 459 R 1047; labgpu&gpufault=lab0: CPU, LAB CPU, Colonies lag-2 equality 56 %, Outbreak day 35 I 479 R 1116; labgpu&gpufault=lab1: CPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 36 I 323 R 482", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T11:22:27Z", "recorded-at": "2026-12-02T11:30:00Z", "evidence-refs": ["trace.json#grn_lab_rules_run18"]
}
checks: "GRN-AC-40/run-19": {
	"check-ref": "GRN-AC-40", "criterion-ref": "GRN-AC-40", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-40 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-40 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-40 expected-result"
	"observed-result": "menu 4 SCENARIOS + Sandbox, Blackout, Swarm and Wildfire with 2 SCENARIOS + Sandbox each; LAB hides SANDBOX controls; Blackout 1 opens from the LAB menu; Exit restores gridSum 0 and camera", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-41/run-19": {
	"check-ref": "GRN-AC-41", "criterion-ref": "GRN-AC-41", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-41 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-41 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-41 expected-result"
	"observed-result": "brief (269 chars) > Start > play > result Excellent: 3 stars with a 2-tick meter, no bet > debrief You did it, Why, In real life, no bet + https://arxiv.org/abs/1005.1694 > Next Threshold brief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-42/run-19": {
	"check-ref": "GRN-AC-42", "criterion-ref": "GRN-AC-42", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-42 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-42 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-42 expected-result"
	"observed-result": "spark ages 0..4 then recovers on day 5; One spark day 3 I 12 R 13 S 2576", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-43/run-19": {
	"check-ref": "GRN-AC-43", "criterion-ref": "GRN-AC-43", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-43 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-43 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-43 expected-result"
	"observed-result": "One spark 2 doses then day 1; recovered tap inert; front outlined, clock idle before the first dose; 1 dose then the 8 s clock starts day 2; 8 doses then inert; Threshold beta 0.1 and its how-to names 50 % and 10 %; Act early beta 0.02", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-44/run-19": {
	"check-ref": "GRN-AC-44", "criterion-ref": "GRN-AC-44", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-44 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-44 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-44 expected-result"
	"observed-result": "ob1 lost 18 days 8; ob2 saved 0.9884 days 79; ob3 saved 0.5093 days 118; ob4 saved 0.9996 days 5 used 5; all 3 stars", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-45/run-19": {
	"check-ref": "GRN-AC-45", "criterion-ref": "GRN-AC-45", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-45 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-45 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-45 expected-result"
	"observed-result": "running at day 5 after 1.5 s at x1; Pause holds, Resume goes on; a 2-event drag quarantines the 1 infected households on its row and no healthy one, they recover; beta 0.4; infect tap; Reset to day 0; auto pause (ninety) at day 125; chart explained", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-46/run-19": {
	"check-ref": "GRN-AC-46", "criterion-ref": "GRN-AC-46", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-46 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-46 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-46 expected-result"
	"observed-result": "Outbreak · Act early | Day 6 | Infected 32 · Never infected 99.6 % | chart 430 px", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-47/run-19": {
	"check-ref": "GRN-AC-47", "criterion-ref": "GRN-AC-47", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-47 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-47 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-47 expected-result"
	"observed-result": "stars.ob1 3, best.ob1 18 stored; menu ★★★ after reload; throwing storage: result, 0 page errors", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-50/run-19": {
	"check-ref": "GRN-AC-50", "criterion-ref": "GRN-AC-50", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-50 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-50 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-50 expected-result"
	"observed-result": "4 MODELS; card with source; dock bio-pause,lab-speed,bio-reset,bio-clear,lab-menu,lab-exit; Stop and Resume; Exit restores the SANDBOX sum 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-51/run-19": {
	"check-ref": "GRN-AC-51", "criterion-ref": "GRN-AC-51", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-51 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-51 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-51 expected-result"
	"observed-result": "plate minimum shares 9.6 % / 2.5 % / 20.3 % over steps 100 to 600; top bar Colonies · Rock-paper-scissors: plate | Step 600 | 3 shares, legend and chart; Clear then a blue tap seeds blue and runs on; flask after 400: yellow 70.3 %, red and blue 0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-52/run-19": {
	"check-ref": "GRN-AC-52", "criterion-ref": "GRN-AC-52", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-52 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-52 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-52 expected-result"
	"observed-result": "after 150 steps: 37685 cells, rim 2875, inside 34810, empty 27851", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-53/run-19": {
	"check-ref": "GRN-AC-53", "criterion-ref": "GRN-AC-53", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-53 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-53 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-53 expected-result"
	"observed-result": "n 1436, radius 87.1, fill 0.060", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-55/run-19": {
	"check-ref": "GRN-AC-55", "criterion-ref": "GRN-AC-55", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-55 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-55 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-55 expected-result"
	"observed-result": "plain: GPU, LAB CPU, Colonies lag-2 equality 58 %, Outbreak day 37 I 525 R 1169; labgpu: GPU, LAB GPU, Colonies lag-2 equality 58 %, Outbreak day 37 I 482 R 1067; labgpu&gpufault=lab0: CPU, LAB CPU, Colonies lag-2 equality 56 %, Outbreak day 34 I 452 R 965; labgpu&gpufault=lab1: CPU, LAB CPU, Colonies lag-2 equality 57 %, Outbreak day 36 I 323 R 482", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-56/run-19": {
	"check-ref": "GRN-AC-56", "criterion-ref": "GRN-AC-56", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-56 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-56 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-56 expected-result"
	"observed-result": "cycle Speed ×1 > Speed ×2 > Speed ×4 > Speed ×¼ > Speed ×½; plate 6 steps in 3 s at x1, 24 at x4; no Speed in One spark", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-57/run-19": {
	"check-ref": "GRN-AC-57", "criterion-ref": "GRN-AC-57", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-57 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-57 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-57 expected-result"
	"observed-result": "4 cards with 5 parts; Eden stops at 93.5 % step 201; DLA stops at the edge, step 46; plate ends at step 300 with 3 strains; icons: 0 px at fit, 16315 px zoomed, 3 in the top bar; Act early result: meter 96, 90, 50 and the next step; Threshold grid contrast 217..310", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-58/run-19": {
	"check-ref": "GRN-AC-58", "criterion-ref": "GRN-AC-58", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-58 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-58 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-58 expected-result"
	"observed-result": "wf1 break 64 CELLS in 2 lines: town 100 %, 3 stars; legend green, dry, firebreak, town; no break: town 1 %; wf2 8 burns along the west bank + 1 air drop (dashed square 396 px, refused again before 60 steps, water on 81 CELLS): 0 % beyond the river burned, 3 stars; top bar \"Summer, dry, wind → 4\"; no action: 81.2 % burned, 0 stars; sandbox: ignite, break, burn, suppress, plane; seasons 1,2,3s,0", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-59/run-19": {
	"check-ref": "GRN-AC-59", "criterion-ref": "GRN-AC-59", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-59 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-59 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-59 expected-result"
	"observed-result": "bo1 2 sheds, largest cascade 3031; bo2 3x3 relief: largest 1114, 3 stars; rings 249 px; none: 4096; sandbox: load, shed, relief", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-60/run-19": {
	"check-ref": "GRN-AC-60", "criterion-ref": "GRN-AC-60", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-60 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-60 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-60 expected-result"
	"observed-result": "sw1 no beacons: 4 delivered, 187 lost, 0 stars; chain of 13 tapped beacons: 300 delivered, 0 lost, score 13 beacons, 3 stars, arrows 654 px; sw2 no beacons: 83 % in 180 steps, 0 stars; 2 beacons: 90 % at step 178, 3 stars; sandbox: beacons, wall, hazard; Beacon 5 moves, a tap makes 8, the cycle returns to 5", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
checks: "GRN-AC-61/run-19": {
	"check-ref": "GRN-AC-61", "criterion-ref": "GRN-AC-61", "target-ref": "qobeat/granula.alxevt.com public/", "target-revision": "5621792", method: "TEST"
	"method-ref": "docs/records/acceptance.cue GRN-AC-61 action", "input-refs": ["docs/records/acceptance.cue GRN-AC-61 inputs"], "expected-result-ref": "docs/records/acceptance.cue GRN-AC-61 expected-result"
	"observed-result": "menu 18 items with LAB prefixes, 0 headers; Rules hold the MODEL at step 8, close resumes to 23; drag sets 25 beacons, erase drag leaves 10; no bet; result names the missing source beacon, ring at CELL 325; debrief without a bet; Ctrl-drag camX 0.500 -> 0.507, 0 GRAINS dropped", status: "PASS", "FailStatusInfo": ""
	"observed-at": "2026-12-02T12:10:55Z", "recorded-at": "2026-12-02T12:30:00Z", "evidence-refs": ["trace.json#grn_lab_hold_run19"]
}
