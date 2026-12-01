package gmdefinitions

// GRN LIFECYCLE_RECORDs (gm #LIFECYCLE_RECORD), a RECORD_CARRIER appended per decision.

lifecycle: [ID=string]: #LIFECYCLE_RECORD & {"lifecycle-record-id": ID} & {
	"project-id": "GRN"
	"authority-refs": ["qobeat/gm references/invariants.txt AUTHORITY", "project-contract.txt ROLE BINDINGS (OWNER, PO)"]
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
