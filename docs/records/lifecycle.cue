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

lifecycle: "GRN-LR-12": {
	"subject-ref": "requirements.cue GRN-REQ-11 to GRN-REQ-15, GRN-REQ-22 revision 0.0.6 and new GRN-REQ-29, GRN-REQ-30 0.0.6; acceptance.cue default condition FIX, GRN-AC-01, GRN-AC-11 to GRN-AC-15, GRN-AC-22, GRN-VAL-AC01 inputs and new GRN-AC-29, GRN-AC-30; system.cue GRN-ADR-05 0.0.1 and allocations GRN-ALLOC-29, GRN-ALLOC-30; product-contract.txt 0.0.6, product-acceptance.txt 0.0.6, system-contract.txt 0.0.5."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-11"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-32", "GRN-IN-41", "GRN-IN-42", "GRN-IN-43", "GRN-IN-44", "GRN-IN-45", "GRN-IN-46"]
	"evidence-refs": ["trace.json#grn_rules_drop_records", "trace.json#grn_rules_drop_checks"]
	"recorded-at": "2026-12-01T12:02:04Z"
	"reason": "Rule settings for Directed and Manna, and a drop menu of Tap, Drag and Hold rows with off by a second click, no + sign and no exact amount. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-15": {
	"subject-ref": "requirements.cue GRN-REQ-02, GRN-REQ-03, GRN-REQ-06, GRN-REQ-09, GRN-REQ-15, GRN-REQ-19, GRN-REQ-20, GRN-REQ-27, GRN-REQ-28 revision 0.0.7; acceptance.cue GRN-AC-02, GRN-AC-03, GRN-AC-06, GRN-AC-09, GRN-AC-15, GRN-AC-19, GRN-AC-20, GRN-AC-22, GRN-AC-27, GRN-AC-28; product-contract.txt 0.0.7, product-acceptance.txt 0.0.7."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-12"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-47", "GRN-IN-48", "GRN-IN-50", "GRN-IN-51", "GRN-IN-53"]
	"evidence-refs": ["trace.json#grn_ui15_records", "trace.json#grn_ui15_checks"]
	"recorded-at": "2026-12-01T12:43:31Z"
	"reason": "Balanced palettes with 4 swatches, an in-place language switch, bold area codes in balloons and titles, one drop control above the dock and one palette control in it, and 11 presets that set their rule. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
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

lifecycle: "GRN-LR-20": {
	"subject-ref": "requirements.cue GRN-NEED-01 0.0.3, new GRN-O4 0.0.1, new GRN-REQ-40 to GRN-REQ-47 0.0.1, GRN-REQ-10 and GRN-REQ-28 0.0.6, new capability labs; acceptance.cue new GRN-AC-40 to GRN-AC-47 and GRN-ACC-04, GRN-VAL-AC01 inputs; system.cue new GRN-ADR-10, GRN-ALLOC-40 to GRN-ALLOC-47 and GRN-DC-04 0.0.1, GRN-COMP-01 and GRN-SPEC-01 0.0.4, GRN-IF-01 and GRN-IF-03 0.0.3; product-contract.txt 0.0.6, product-acceptance.txt 0.0.6, product-model.txt 0.0.5, system-contract.txt 0.0.5, system-components.txt 0.0.5, terminology.txt 0.0.3."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-11"
	"previous-state": "APPROVED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-36", "GRN-IN-40"]
	"evidence-refs": ["trace.json#grn_labs_tuning", "trace.json#grn_labs_outbreak"]
	"recorded-at": "2026-12-01T12:21:00Z"
	"reason": "Step 1 of the approved LABS plan: the shared LAB foundation and the Outbreak LAB with 4 SCENARIOS and a LAB SANDBOX, shown on the STAGING HOSTNAME first. Production and approval only on the OWNER's OK (GRN-IN-36); the PO approves by merging its PULL REQUEST."
}
lifecycle: "GRN-LR-21": {
	"subject-ref": "merge of the 1.4.0 candidate (GRN-LR-12, GRN-LR-15) with the LABS (GRN-LR-20): requirements.cue GRN-REQ-28 revision 0.0.8; acceptance.cue GRN-VAL-AC01 inputs; system.cue assessment scope, GRN-IF-01 inputs; product-contract.txt 0.0.8, product-acceptance.txt 0.0.8, system-contract.txt 0.0.6."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-20"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-40", "GRN-IN-50", "GRN-IN-51", "GRN-IN-55"]
	"evidence-refs": ["trace.json#grn_release15_merge"]
	"recorded-at": "2026-12-01T13:55:37Z"
	"reason": "One tree holds rule settings, the drop menu, palettes, area codes, presets and the LABS; outside a LAB the dock holds Rule, Presets, the palette button and Labs. GRN-LR-15 and GRN-LR-20 both precede it. The PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-22": {
	"subject-ref": "Release 1.5.0 scope: requirements.cue GRN-O4 0.0.2, GRN-REQ-40 0.0.2, new GRN-REQ-48 to GRN-REQ-53 0.0.1; acceptance.cue new GRN-AC-48 to GRN-AC-53, GRN-VAL-AC01 inputs, GRN-ACC-01 and GRN-ACC-04 criteria; system.cue new GRN-ALLOC-48 to GRN-ALLOC-53 and GRN-DC-05 0.0.1, GRN-COMP-01 and GRN-SPEC-01 0.0.5, GRN-IF-01 and GRN-IF-03 0.0.4; product-contract.txt 0.0.9, product-acceptance.txt 0.0.9, system-contract.txt 0.0.7, system-components.txt 0.0.6."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-21"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-52", "GRN-IN-62", "GRN-IN-63", "GRN-IN-64"]
	"evidence-refs": ["trace.json#grn_bio_tuning", "trace.json#grn_release15_g3"]
	"recorded-at": "2026-12-01T14:13:22Z"
	"reason": "The share of occupied CELLS beside the GRAIN total, a GRID size control of 256 to 2048 CELLS, and the Colonies LAB with rock-paper-scissors strains, Eden growth and DLA. Shown on the STAGING HOSTNAME first; the PO approves it by merging its PULL REQUEST (GRN-IN-17)."
}
lifecycle: "GRN-LR-23": {
	"subject-ref": "OWNER feedback on release 1.5.0 STAGING: requirements.cue GRN-REQ-28 0.0.9, GRN-REQ-50 and GRN-REQ-51 0.0.2, new GRN-REQ-54 0.0.1; acceptance.cue GRN-AC-28, GRN-AC-50, GRN-AC-51, new GRN-AC-54, GRN-ACC-01 criteria; system.cue new GRN-ALLOC-54; product-contract.txt and product-acceptance.txt 0.0.10."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-22"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-80"]
	"evidence-refs": ["trace.json#grn_release15_owner_video"]
	"recorded-at": "2026-12-01T15:40:00Z"
	"reason": "The OWNER video from an iPad showed the flask MODEL flickering and taps doing nothing: the Colonies shader did not build on WebKit, so the page swapped stale textures. The shader drops the dynamic index of a const array, a CPU path runs the same rules where it still fails, the rock-paper-scissors MODELS stop when 1 strain is left, and a Clear button empties the field and the dish (OWNER GRN-IN-80)."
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
lifecycle: "GRN-LR-24": {
	"subject-ref": "merge of patch 1.3.1 (GRN-LR-17, b74ff4a) into release 1.4.0+1.5.0 (GRN-LR-23): requirements.cue GRN-O1 verification-directive, GRN-REQ-02, GRN-REQ-06, GRN-REQ-09, GRN-REQ-15, GRN-REQ-19, GRN-REQ-27 0.0.8, GRN-REQ-28 0.0.10, GRN-REQ-31 0.0.6, capability simulation; acceptance.cue GRN-AC-09, GRN-AC-15, GRN-AC-19, GRN-AC-27, GRN-AC-28, GRN-AC-31, GRN-ACC-01 scope and run index; system.cue new GRN-ALLOC-31; checks.cue GRN-AC-28/run-6 (was the release run-4); product-contract.txt and product-acceptance.txt 0.0.11."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-23"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-75", "GRN-IN-79", "GRN-IN-80", "GRN-IN-83", "GRN-IN-84", "GRN-IN-85"]
	"evidence-refs": ["trace.json#grn_release15_merge131"]
	"recorded-at": "2026-12-01T16:45:00Z"
	"reason": "The release carries the patch (OWNER GRN-IN-75): every board stat in the top bar and every configuration control in one dock line, now Rule, Presets, drop, Palette, Labs and Clear; the Lightning name; the GPU self-test with the CPU engine, extended to the Manna spread, the 4 Lightning directions and the portrait field; the LABS read and write through the same engine, so Outbreak and Colonies also run on a GPU that loses its writes (iPad WebKit, GRN-IN-80, GRN-IN-83)."
}
lifecycle: "GRN-LR-25": {
	"subject-ref": "OWNER question on the Colonies screenshot and the control sweep (GRN-T-60, GRN-T-61): requirements.cue GRN-REQ-51 0.0.3; acceptance.cue GRN-AC-51, GRN-ACC-01 and GRN-ACC-04 check-refs; checks.cue run-7 of the release criteria; product-contract.txt and product-acceptance.txt 0.0.12."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-24"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-85"]
	"evidence-refs": ["trace.json#grn_release15_sweep"]
	"recorded-at": "2026-12-01T17:30:00Z"
	"reason": "The OWNER asked how to read a STAGING screenshot, whether the LAB top line should name the experiment, and for a check of all controls. The screenshot shows the SANDBOX broken by the iPad GPU fault; its cause is a ping-pong texture that WebKit leaves stale (GRN-REQ-31), not the Colonies shader as GRN-LR-23 states. The LAB top bar already names the MODEL; it gains a legend of which strain beats which, a colour dot per share and a share chart. A sweep of every control on desktop, phone and iPad sizes found and fixed: Escape did not close menus, a cleared dish seeded with 1 strain ended at once, the LABS read the GRID with RED_INTEGER, and the LABS did not follow the CPU engine."
}
lifecycle: "GRN-LR-26": {
	"subject-ref": "OWNER iPad videos of Colonies and Outbreak (GRN-T-63): requirements.cue GRN-O4 0.0.3, new GRN-REQ-55 0.0.1 and capability labs; acceptance.cue new GRN-AC-55 and the labs index; system.cue new GRN-ALLOC-55; product-contract.txt and product-acceptance.txt 0.0.13."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-25"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-89", "GRN-IN-90", "GRN-IN-91"]
	"evidence-refs": ["trace.json#grn_release15_lab_guard"]
	"recorded-at": "2026-12-01T18:00:00Z"
	"reason": "The OWNER saw empty spots of the Colonies plate jump between 2 places on an iPad. Frames of the video show every second state equal to the one 2 steps before while the other changes: WebKit left one ping-pong texture stale in the LAB pass, which the start self-test of the SANDBOX does not cover. A LAB guard finds the repeat and goes on from the good texture on the CPU engine. The Outbreak video is the expected epidemic wave; there the page had already moved to the CPU engine after the GPU lost dropped GRAINS (GRN-REQ-31)."
}
lifecycle: "GRN-LR-27": {
	"subject-ref": "merge of patch 1.3.1 final candidate e7924a7 (base b74ff4a) into release 1.4.0+1.5.0: requirements.cue GRN-REQ-15 and GRN-REQ-18 0.0.9, GRN-REQ-28 0.0.11; acceptance.cue GRN-AC-28 expected-result."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-26"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-84", "GRN-IN-89"]
	"evidence-refs": ["trace.json#grn_release15_lab_guard"]
	"recorded-at": "2026-12-01T18:00:00Z"
	"reason": "The release carries the final patch top bar: it fits on one line from 375 px by leaving out, as the screen narrows, the drop breakdown, the word Drops and the XP track, the idle cell inspector, Overview and the counter reset; the release keeps the occupied share, Labs and Clear (GRN-REQ-28)."
}
lifecycle: "GRN-LR-28": {
	"subject-ref": "OWNER question on Outbreak One spark (iPad, 2026-12-01T18:43:15Z): requirements.cue GRN-REQ-46 0.0.2; acceptance.cue GRN-AC-46."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-27"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-89"]
	"evidence-refs": ["trace.json#grn_release15_lab_guard"]
	"recorded-at": "2026-12-01T18:55:00Z"
	"reason": "The OWNER saw One spark wait on day 1 and asked how it works: the SCENARIO waits for 2 vaccinations a day, but its how-to was only on the closed brief card. While a SCENARIO plays, the LAB bar now keeps the how-to on a second line."
}
lifecycle: "GRN-LR-29": {
	"subject-ref": "OWNER iPad screenshot of One spark at day 10 (2026-12-01T18:49:12Z) and Colonies video (18:46:08Z): requirements.cue GRN-REQ-43 0.0.2, GRN-REQ-51 0.0.4, GRN-REQ-55 0.0.2; acceptance.cue GRN-AC-43, GRN-AC-55."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-28"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-89", "GRN-IN-91", "GRN-IN-96", "GRN-IN-97"]
	"evidence-refs": ["trace.json#grn_release15_lab_cpu"]
	"recorded-at": "2026-12-01T19:15:00Z"
	"reason": "On the iPad One spark kept 1 infected HOUSEHOLD for 10 days with beta 1 and D 1: the GPU lost the LAB writes, and the guard of GRN-REQ-55 0.0.1 never fired because a DOSE is written every day. The LABS now step on the CPU over their region (at most 256 by 256 CELLS), the same MODEL as the GPU pass, so GRN-AC-40 to GRN-AC-47 give the same numbers; ?labgpu keeps the GPU with the guard. The OWNER asked for running days: One spark ends a day after 4 seconds and loses the unused DOSES. The Colonies video ran on the CPU after the guard and showed the correct MODEL; the OWNER found it too fast and jumpy, so the plate and the flask run 6 steps a second instead of 12."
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
lifecycle: "GRN-LR-30": {
	"subject-ref": "OWNER iPad test of One spark (2026-12-01T21:00:37Z, a bit difficult to play): requirements.cue GRN-REQ-43 0.0.3; acceptance.cue GRN-AC-43."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-29"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-101", "GRN-IN-102"]
	"evidence-refs": ["trace.json#grn_release15_ob1_easier"]
	"recorded-at": "2026-12-01T21:15:00Z"
	"reason": "The OWNER's screenshot shows the outbreak at the edge on day 20 with the DOSES spread inside it. The winning plan of GRN-AC-44 vaccinates only HOUSEHOLDS beside an infected one, at most 5 a day, so One spark now outlines them; a day lasts 6 seconds instead of 4 and the clock starts with the first DOSE, so the brief and the first move are not rushed."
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
lifecycle: "GRN-LR-31": {
	"subject-ref": "merge of patch 1.3.3 (GRN-LR-19, code commit d509464, main c666fca) into release 1.4.0+1.5.0: requirements.cue GRN-REQ-20 0.0.8 (the release's 11 PRESETS with the empty start), GRN-REQ-31 0.0.7; acceptance.cue GRN-AC-20, GRN-AC-25, GRN-AC-31 and the run index."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-30"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["ARCHITECT"]
	"decision-source-refs": ["GRN-IN-98", "GRN-IN-100", "GRN-IN-102"]
	"evidence-refs": ["trace.json#grn_release15_merge133"]
	"recorded-at": "2026-12-01T22:20:00Z"
	"reason": "The OWNER approved the release for production once all known issues are fixed (GRN-IN-102) and asked to merge the release with the patch. The release now opens on an empty GRID like 1.3.3, keeps the portrait-field offsets of its GPU self-test and adds the 262 144 pile to it, and excludes the LAB faults from the new ?gpufault=state0|state1 path."
}
lifecycle: "GRN-LR-32": {
	"subject-ref": "Labs clarity: requirements.cue GRN-REQ-43 0.0.4, GRN-REQ-44 0.0.2, GRN-REQ-51 0.0.5, GRN-REQ-52 0.0.2, GRN-REQ-53 0.0.2, GRN-REQ-56 0.0.1, GRN-REQ-57 0.0.1; acceptance.cue GRN-AC-41, GRN-AC-42, GRN-AC-43, GRN-AC-44, GRN-AC-46, GRN-AC-50, GRN-AC-51, GRN-AC-56, GRN-AC-57 and the run index."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-31"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["OWNER", "ARCHITECT"]
	"decision-source-refs": ["GRN-IN-103", "GRN-IN-104", "GRN-IN-105", "GRN-IN-106", "GRN-IN-107", "GRN-IN-108", "GRN-IN-109"]
	"evidence-refs": ["trace.json#grn_labs_clarity_run14"]
	"recorded-at": "2026-12-02T07:20:00Z"
	"reason": "After release 1.4.0+1.5.0 the OWNER found the Outbreak SCENARIOS and Colonies MODELS unclear: no visible HOUSEHOLDS, no hint what to do, a result that did not say what happened, MODELS that never stopped and ran too fast. The OWNER named the strains Snake, Hare and Mongoose, asked for icons on cells only at big zoom, Eden to stop at 90 %, and approved the staging build for production (07:09:36Z)."
}
lifecycle: "GRN-LR-33": {
	"subject-ref": "Game LABS: requirements.cue GRN-REQ-58 0.0.1; acceptance.cue GRN-AC-40, GRN-AC-58, GRN-AC-59, GRN-AC-60 and the run index."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-32"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["OWNER", "ARCHITECT"]
	"decision-source-refs": ["GRN-IN-40", "GRN-IN-109"]
	"evidence-refs": ["trace.json#grn_game_labs_run16"]
	"recorded-at": "2026-12-02T10:30:00Z"
	"reason": "The OWNER approved the four-Lab gameplay proposal (GRN-IN-40) and answered yes to building Blackout, Swarm and Wildfire after the clarity fixes (GRN-IN-109). The three LABS replace the coming items of the Labs menu; production waits for the OWNER's check on staging."
}
lifecycle: "GRN-LR-34": {
	"subject-ref": "LAB rules and results, Swarm beacons, Outbreak Sandbox, Wildfire weather, Manna labels: requirements.cue GRN-REQ-59 0.0.2, GRN-REQ-58 0.0.4, GRN-REQ-41 0.0.2, GRN-REQ-42 0.0.2, GRN-REQ-30 0.0.7, GRN-REQ-17 0.0.8; acceptance.cue GRN-AC-30, GRN-AC-41, GRN-AC-45, GRN-AC-50, GRN-AC-57, GRN-AC-58, GRN-AC-59, GRN-AC-60, GRN-AC-61 and the run index."
	"subject-revision": "the revision named per subject in subject-ref"
	"previous-record-ref": "GRN-LR-33"
	"previous-state": "PROPOSED"
	"requested-state": "PROPOSED"
	"recorded-state": "PROPOSED"
	"deciding-actor-refs": ["OWNER", "ARCHITECT"]
	"decision-source-refs": ["GRN-IN-110", "GRN-IN-111", "GRN-IN-112", "GRN-IN-113", "GRN-IN-114", "GRN-IN-115", "GRN-IN-116", "GRN-IN-117", "GRN-IN-118", "GRN-IN-119", "GRN-IN-120", "GRN-IN-121", "GRN-IN-122", "GRN-IN-123", "GRN-IN-124", "GRN-IN-125", "GRN-IN-126"]
	"evidence-refs": ["trace.json#grn_lab_rules_run18"]
	"recorded-at": "2026-12-02T10:40:00Z"
	"reason": "On staging the OWNER asked for a flat Labs menu, Rules reachable at any time with short start cards, Ctrl-drag panning, erasing beacons by drag, a clearer result, a debrief that follows the outcome, and found the bet unexplained and its verdict read as failure after a win; then asked to drop the bet, score Swarm by fewest beacons with beacon headings and random free moves, slow and pause the Outbreak Sandbox with quarantine for the sick, rebuild Wildfire with tree age, seasons, rain, wind, rivers and air drops, and relabel the Manna chips. Then the OWNER chose to rework Burns and air drops into Hold the river (GRN-IN-126)."
}
