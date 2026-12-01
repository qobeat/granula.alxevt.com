package gmdefinitions

// VALIDATION results of the OWNER, one gm #CHECK_RESULT each; never an ATTEMPT.
// Writer: the PO, from the OWNER's run report of docs/records/acceptance.cue GRN-VAL-AC01.

validations: [string]: #CHECK_RESULT

validations: "GRN-VAL-AC01/run-1": {
	"check-result-id": "GRN-VAL-AC01/run-1", "check-ref": "GRN-VAL-AC01", "criterion-ref": "GRN-VAL-AC01"
	"target-ref": "https://HOSTNAME (production)", "target-revision": "main cd3f10f (public/ of 28a740f), the production revision at 2026-12-01T10:50Z", method: "DEMONSTRATION"
	"method-ref": "docs/records/acceptance.cue GRN-VAL-AC01 action, with the 13-step checklist relayed to the OWNER"
	"input-refs": ["docs/records/acceptance.cue GRN-VAL-AC01 inputs", "OWNER GRN-IN-24"], "expected-result-ref": "docs/records/acceptance.cue GRN-VAL-AC01 expected-result"
	"observed-result": "Step 1 not mentioned. Steps 5 to 10 ok; steps 11 and 12 answered with their number, read as ok. Step 2: the OWNER sees no need for the Play button. Step 3: the tap pop showed bare TOPPLE counts (4 shows 1, 16 shows 9) and was unclear. Step 4: works; the OWNER asked to move the chips 1 to 128 into the drop menu. Step 13: mission descriptions unclear."
	status: "FAIL"
	"FailStatusInfo": "Steps 2, 3 and 13 failed the OWNER's clarity judgement; step 4 asked for a layout change. Resolution: GRN-LR-10 changes (GRN-REQ-04, GRN-REQ-10, GRN-REQ-11, GRN-REQ-21, GRN-REQ-27, GRN-REQ-28) on staging; the OWNER re-runs GRN-VAL-AC01 as run-2."
	"performer-ref": "OWNER"
	"observed-at": "2026-12-01T10:50:11Z", "recorded-at": "2026-12-01T11:05:34Z", "evidence-refs": ["OWNER GRN-IN-24"]
}
validations: "GRN-VAL-AC01/run-2": {
	"check-result-id": "GRN-VAL-AC01/run-2", "check-ref": "GRN-VAL-AC01", "criterion-ref": "GRN-VAL-AC01"
	"target-ref": "https://HOSTNAME (production)", "target-revision": "main 692690cd6ff2dd1f3501824fb48689231def9502 (patch 1.3.1, PR #13)", method: "DEMONSTRATION"
	"method-ref": "docs/records/acceptance.cue GRN-VAL-AC01 action"
	"input-refs": ["docs/records/acceptance.cue GRN-VAL-AC01 inputs", "OWNER GRN-IN-93", "OWNER GRN-IN-94"], "expected-result-ref": "docs/records/acceptance.cue GRN-VAL-AC01 expected-result"
	"observed-result": "iPhone: \"looks good ... all else looks ok\"; desktop: \"prod on desktop also works\". One new ask: a two-finger drag should move the page up and down as on other sites (GRN-T-64, patch 1.3.2)."
	status: "PASS"
	"FailStatusInfo": ""
	"performer-ref": "OWNER"
	"observed-at": "2026-12-01T18:41:17Z", "recorded-at": "2026-12-01T18:55:00Z", "evidence-refs": ["OWNER GRN-IN-93", "OWNER GRN-IN-94"]
}
