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

lifecycle: "GRN-LR-04": {
	"subject-ref": "system-contract.txt GRN-ADR-01 to GRN-ADR-04 (docs/records/system.cue adrs)"
	"subject-revision": "0.0.1"
	"previous-record-ref": null
	"previous-state": null
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO", "OWNER"]
	"decision-source-refs": ["GRN-IN-06 and PR #1 merge a3dafea (GRN-ADR-01 to 03)", "GRN-IN-07 and PR #2 merge 40ac55f (GRN-ADR-04)"]
	"evidence-refs": ["trace.json#grn_merge_pr1", "trace.json#grn_line_audit"]
	"recorded-at": "2026-12-01T09:48:34Z"
	"decided-at": "2026-12-01T02:09:24Z"
	"reason": "The ADRs had no LIFECYCLE_RECORD (line audit finding); an OWNER REQUEST is direct APPROVAL inside its scope and the merges carried them. Recorded late; decided-at is the later merge."
}

lifecycle: "GRN-LR-05": {
	"subject-ref": "product-contract.txt 0.0.2 GRN-REQ-02 to GRN-REQ-06; product-acceptance.txt 0.0.2 GRN-C04, GRN-C05"
	"subject-revision": "0.0.2"
	"previous-record-ref": "GRN-LR-03"
	"previous-state": "PROPOSED"
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO"]
	"decision-source-refs": ["GRN-IN-17", "PR #3 merged into main as ad8ae5f", "GRN-IN-19 \"after redesign, which i approve\""]
	"evidence-refs": ["trace.json#grn_merge_pr3"]
	"recorded-at": "2026-12-01T09:48:34Z"
	"decided-at": "2026-12-01T08:12:47Z"
	"reason": "GRN-LR-03 named the merge of PR #3 as the PO approval; the OWNER confirmed the redesign in GRN-IN-19."
}

lifecycle: "GRN-LR-06": {
	"subject-ref": "requirements.cue GRN-REQ-01 to GRN-REQ-06 and GRN-REQ-09 to GRN-REQ-26 revision 0.0.3; acceptance.cue GRN-AC-01 to GRN-AC-26, GRN-VAL-AC01; contracts, models and system records of this revision"
	"subject-revision": "0.0.3"
	"previous-record-ref": "GRN-LR-05"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-19", "GRN-IN-20"]
	"evidence-refs": ["trace.json#grn_acceptance_rewrite", "trace.json#grn_line_audit"]
	"recorded-at": "2026-12-01T09:48:34Z"
	"reason": "Revision 0.0.3 splits the controls into singular REQUIREMENTS with one FIXTURE criterion each and brings the contracts into the gm sections. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}

lifecycle: "GRN-LR-07": {
	"subject-ref": "GRN-LR-06 subject (requirements.cue and acceptance.cue revision 0.0.3 with the contracts of PR #4)"
	"subject-revision": "0.0.3"
	"previous-record-ref": "GRN-LR-06"
	"previous-state": "PROPOSED"
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO"]
	"decision-source-refs": ["GRN-IN-17", "PR #4 merged into main as 28a740f"]
	"evidence-refs": ["trace.json#grn_prod_check_pr4"]
	"recorded-at": "2026-12-01T10:13:23Z"
	"decided-at": "2026-12-01T10:12:22Z"
	"reason": "GRN-LR-06 named the merge of its PULL REQUEST as the PO approval; the OWNER approved all merges in GRN-IN-17."
}

lifecycle: "GRN-LR-08": {
	"subject-ref": "TXT: README.md 0.0.3, agent-core.txt 0.0.2, project-contract.txt 0.0.4, project-model.txt 0.0.3, product-contract.txt 0.0.4, product-acceptance.txt 0.0.4, product-model.txt 0.0.3, terminology.txt 0.0.2, system-contract.txt 0.0.3, system-components.txt 0.0.3. Records: GRN-NEED-01 and GRN-O1 to GRN-O3 0.0.2; GRN-REQ-01 to GRN-REQ-06 and GRN-REQ-09 to GRN-REQ-26 0.0.4; GRN-REQ-07, GRN-REQ-08 0.0.2; GRN-ADR-01 to GRN-ADR-04 0.0.2; GRN-DESIGN-01, components and specs 0.0.3; interfaces and data contracts 0.0.2; acceptance.cue criteria GRN-AC-13, GRN-AC-14, GRN-AC-22, GRN-AC-26."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-07"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-21", "GRN-IN-22", "GRN-IN-23"]
	"evidence-refs": ["trace.json#grn_audit_final", "trace.json#grn_dedup", "trace.json#grn_bootstrap_checks"]
	"recorded-at": "2026-12-01T10:28:52Z"
	"reason": "One owner per fact across the contracts and models, one-way agent bootstrap, and the last LINE-AUDIT ROUND FINDINGS F-18 to F-48. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}

lifecycle: "GRN-LR-09": {
	"subject-ref": "GRN-LR-08 subject (the TXT FILES and records it names, each at its named revision)"
	"subject-revision": "the revision named per subject in GRN-LR-08 subject-ref"
	"previous-record-ref": "GRN-LR-08"
	"previous-state": "PROPOSED"
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO"]
	"decision-source-refs": ["GRN-IN-17", "PR #6 merged into main as 3129609"]
	"evidence-refs": ["trace.json#grn_prod_check_pr6"]
	"recorded-at": "2026-12-01T11:03:21Z"
	"decided-at": "2026-12-01T11:02:01Z"
	"reason": "GRN-LR-08 named the merge of its PULL REQUEST as the PO approval; the OWNER approved all merges in GRN-IN-17."
}

lifecycle: "GRN-LR-10": {
	"subject-ref": "requirements.cue GRN-REQ-02, GRN-REQ-03, GRN-REQ-04, GRN-REQ-06, GRN-REQ-10, GRN-REQ-11, GRN-REQ-13, GRN-REQ-14, GRN-REQ-15, GRN-REQ-20, GRN-REQ-21 revision 0.0.5 and new GRN-REQ-27, GRN-REQ-28 0.0.5; acceptance.cue GRN-AC-02 to GRN-AC-04, GRN-AC-06, GRN-AC-10, GRN-AC-11, GRN-AC-13, GRN-AC-14, GRN-AC-20 to GRN-AC-22, GRN-AC-26 and new GRN-AC-27, GRN-AC-28; product-contract.txt 0.0.5, product-acceptance.txt 0.0.5, product-model.txt 0.0.4, system-contract.txt 0.0.4, system-components.txt 0.0.4 with system.cue GRN-DC-03 0.0.1."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-09"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-24", "GRN-IN-25", "GRN-IN-26", "GRN-IN-27", "GRN-IN-28", "GRN-IN-29", "GRN-IN-30"]
	"evidence-refs": ["docs/records/validations.cue GRN-VAL-AC01/run-1", "trace.json#grn_validation_changes"]
	"recorded-at": "2026-12-01T11:05:34Z"
	"reason": "The OWNER's VALIDATION notes: no pause, amounts inside the drop menu, one top control, clear tap feedback and missions, hint balloons with test codes, tinted empty cells, and a language switch that keeps the field. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}

lifecycle: "GRN-LR-13": {
	"subject-ref": "TXT: README.md 0.0.4, AGENTS.md authority order, agent-core.txt 0.0.3, project-contract.txt 0.0.5, project-model.txt 0.0.4, new change-contract.txt 0.0.1, new docs/protocols/change.txt 0.0.1, the change-contract reference lines of product-contract.txt and product-acceptance.txt 0.0.5. New docs/templates/thread-task-report.txt. Records: project.cue fileBindings CHANGE-CONTRACT, CHANGE-PROTOCOL, THREAD-TASK-REPORT, the PROJECT-MODEL purpose, dependencies GRN-DEP-CF-RUNBOOK and threadTaskReportBinding; governance.cue #WORK_AGENTS and the thread report definitions."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-09"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-33", "GRN-IN-34", "GRN-IN-38"]
	"evidence-refs": ["trace.json#grn_change_contract", "trace.json#grn_change_checks"]
	"recorded-at": "2026-12-01T11:18:57Z"
	"reason": "The deployment procedure gets one owner in README.md; the change RULES and steps move into a change contract and a change protocol by @gm/ TEMPLATES. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}

lifecycle: "GRN-LR-11": {
	"subject-ref": "GRN-LR-10 subject (the TXT FILES and records it names, each at its named revision)"
	"subject-revision": "the revision named per subject in GRN-LR-10 subject-ref"
	"previous-record-ref": "GRN-LR-10"
	"previous-state": "PROPOSED"
	"requested-state": "APPROVED"
	"recorded-state": "APPROVED"
	"deciding-actor-refs": ["PO"]
	"decision-source-refs": ["GRN-IN-17", "GRN-IN-31", "PR #8 merged into main as a61b33c"]
	"evidence-refs": ["trace.json#grn_acceptance_run_fd27678", "trace.json#grn_prod_check_pr8"]
	"recorded-at": "2026-12-01T11:57:02Z"
	"decided-at": "2026-12-01T11:55:29Z"
	"reason": "GRN-LR-10 named the merge of its PULL REQUEST as the PO approval; the OWNER approved all merges in GRN-IN-17 and asked for production in GRN-IN-31."
}
lifecycle: "GRN-LR-16": {
	"subject-ref": "TXT: project-contract.txt 0.0.6 (TASKS line), change-contract.txt 0.0.2 (GRN-CC-12), docs/protocols/change.txt 0.0.2 (FR2)."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-13"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-67", "GRN-IN-68", "GRN-IN-70"]
	"evidence-refs": ["trace.json#grn_tasks_records"]
	"recorded-at": "2026-12-01T13:40:58Z"
	"reason": "project-tasks.txt is the one owner of TASK state; the project contract, the change contract and the change protocol name it. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-17": {
	"subject-ref": "requirements.cue GRN-REQ-02, GRN-REQ-06, GRN-REQ-09, GRN-REQ-15, GRN-REQ-18, GRN-REQ-19, GRN-REQ-27, GRN-REQ-28 revision 0.0.6 and new GRN-REQ-31; acceptance.cue GRN-AC-02, GRN-AC-04, GRN-AC-06, GRN-AC-09, GRN-AC-15, GRN-AC-19, GRN-AC-22, GRN-AC-27, GRN-AC-28 and new GRN-AC-31; product-contract.txt 0.0.6, product-acceptance.txt 0.0.6."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-10"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-47", "GRN-IN-50", "GRN-IN-64", "GRN-IN-65", "GRN-IN-71", "GRN-IN-72", "GRN-IN-73", "GRN-IN-75", "GRN-IN-76", "GRN-IN-77", "GRN-IN-79", "GRN-IN-80", "GRN-IN-81", "GRN-IN-83", "GRN-IN-84"]
	"evidence-refs": ["trace.json#grn_patch131_records", "trace.json#grn_patch131_checks"]
	"recorded-at": "2026-12-01T14:05:00Z"
	"reason": "Patch 1.3.1: the GRAIN total follows the GRID sum, a press on the field with a menu open only closes it, the Rule menu by cell capacity with Directed renamed Lightning, an in-place language switch, and one drop control above the dock and one palette control in it. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-18": {
	"subject-ref": "requirements.cue GRN-REQ-16 and GRN-REQ-17 revision 0.0.7; acceptance.cue GRN-AC-17."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-17"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-93"]
	"evidence-refs": ["trace.json#grn_patch132"]
	"recorded-at": "2026-12-01T18:55:00Z"
	"reason": "Patch 1.3.2: along an axis on which the GRID fits the screen a pan may move it while it stays wholly on screen, so a two-finger drag on a phone in portrait moves the field up and down; recentre, Overview, 0 and Home still centre it. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-19": {
	"subject-ref": "requirements.cue GRN-REQ-20 and GRN-REQ-31 revision 0.0.7; acceptance.cue GRN-AC-20, GRN-AC-25 and GRN-AC-31."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-18"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-98", "GRN-IN-100"]
	"evidence-refs": ["trace.json#grn_patch133"]
	"recorded-at": "2026-12-01T20:20:00Z"
	"reason": "Patch 1.3.3: the page opens on an empty GRID with a HUD total of 0 instead of 65 536 GRAINS toppling in the centre, so nothing plays before the first drop or preset; the 65 536 preset stays in the Presets menu. On the OWNER's iPad the 262 144 preset froze after one step while the odometer still counted: the self-test adds a pile of that size and, during an AVALANCHE, a GPU step is compared with the CPU engine's step. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
