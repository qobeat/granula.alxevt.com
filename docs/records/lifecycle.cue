package gmdefinitions

// GRN LIFECYCLE_RECORDs (gm #LIFECYCLE_RECORD), a RECORD_CARRIER appended per decision.

lifecycle: [ID=string]: #LIFECYCLE_RECORD & {"lifecycle-record-id": ID} & {
	"project-id": "GRN"
	"authority-refs": ["@gm/references/invariants.txt AUTHORITY", "project-contract.txt ROLE BINDINGS (OWNER, PO)"]
	"recording-actor-ref": "ARCHITECT"
}

lifecycle: "GRN-LR-01": {
	"subject-ref": "product-contract.txt GRN-NEED-01, GRN-O1 to GRN-O3, GRN-REQ-01 to GRN-REQ-08"
	"subject-revision": "0.0.1"
	"previous-record-ref": null
	"previous-state": null
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-01", "GRN-IN-02", "GRN-IN-03"]
	"evidence-refs": ["trace.json#grn_initial_import"]
	"recorded-at": "2026-12-01T01:20:00Z"
	"reason": "Initial requirements derived from the OWNER's granula-site-pack.zip; the PO approves them by merging the first PULL REQUEST."
}

lifecycle: "GRN-LR-02": {
	"subject-ref": "product-contract.txt GRN-NEED-01, GRN-O1 to GRN-O3, GRN-REQ-01 to GRN-REQ-08"
	"subject-revision": "0.0.1"
	"previous-record-ref": "GRN-LR-01"
	"previous-state": "PROPOSED"
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO"]
	"decision-source-refs": ["GRN-IN-06", "PR #1 merged into main as a3dafea"]
	"evidence-refs": ["trace.json#grn_merge_pr1"]
	"recorded-at": "2026-12-01T07:59:00Z"
	"decided-at": "2026-12-01T01:23:08Z"
	"reason": "GRN-LR-01 named the merge of the first PULL REQUEST as the PO approval; the OWNER said \"its fine, go ahead\" (GRN-IN-06) and PR #1 merged at the decided-at time. Recorded late during the governance audit."
}

lifecycle: "GRN-LR-03": {
	"subject-ref": "product-contract.txt GRN-REQ-02 to GRN-REQ-06; product-acceptance.txt GRN-C04, GRN-C05"
	"subject-revision": "0.0.2"
	"previous-record-ref": "GRN-LR-02"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-08", "GRN-IN-09", "GRN-IN-10", "GRN-IN-11", "GRN-IN-12", "GRN-IN-13"]
	"evidence-refs": ["trace.json#grn_palette_redesign", "trace.json#grn_gameplay_rework", "trace.json#grn_camera_play_fix", "trace.json#grn_english_ui"]
	"recorded-at": "2026-12-01T07:59:00Z"
	"reason": "Revision 0.0.2 of these REQUIREMENTS states the OWNER requests of the thread 'Improve granula color scheme and gameplay'. The implementation in PR #3 was built before PO approval; the PO approves this revision by merging PR #3."
}
