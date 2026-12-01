package gmdefinitions

// GRN PROJECT MANIFEST records bound by project-contract.txt: FILE_BINDING, CONFIGURATION_VALUE, DEPENDENCY, BASELINE.

let GM = "@gm/references/"
fileBindings: [K=string]: #FILE_BINDING & {"binding-key": K, "activation-condition": *"Always; the file at main HEAD governs." | string, direction: *"INBOUND" | "OUTBOUND" | "BOTH"}
fileBindings: {
	"PROJECT-CONTRACT": {"document-type": "PROJECT_CONTRACT", path: "docs/contracts/project-contract.txt", area: "NORMATIVE", purpose: "PROJECT MANIFEST.", consumers: ["every ROLE"], "template-ref": GM + "templates/project-contract.txt", "schema-ref": GM + "schemas/project-contract.cue"}
	"PRODUCT-CONTRACT": {"document-type": "PRODUCT_CONTRACT", path: "docs/contracts/product-contract.txt", area: "NORMATIVE", purpose: "NEED, OBJECTIVES, REQUIREMENTS index, capabilities.", consumers: ["OWNER", "PO", "PM", "ARCHITECT", "DEV-LEAD"], "template-ref": GM + "templates/product-contract.txt", "schema-ref": GM + "schemas/product-contract.cue"}
	"REQUIREMENTS": {"document-type": "RECORD_CARRIER", path: "docs/records/requirements.cue", area: "NORMATIVE", purpose: "NEED, OBJECTIVE and REQUIREMENT records and the GRN-CRITICALITY ENUM_DEFINITION.", consumers: ["PRODUCT-CONTRACT", "DEV-LEAD"], "schema-ref": GM + "schemas/product-contract.cue"}
	"PRODUCT-ACCEPTANCE": {"document-type": "PRODUCT_ACCEPTANCE", path: "docs/contracts/product-acceptance.txt", area: "NORMATIVE", purpose: "Acceptance scope, index, decisions and lookup checks.", consumers: ["OWNER", "DEV-LEAD", "REVIEWER"], "template-ref": GM + "templates/product-acceptance.txt", "schema-ref": GM + "schemas/product-acceptance.cue"}
	"CRITERIA": {"document-type": "RECORD_CARRIER", path: "docs/records/acceptance.cue", area: "NORMATIVE", purpose: "CRITERION records (FIXTURE INSTRUCTIONS), SCOPE and ACCEPTANCE_INDEX.", consumers: ["PRODUCT-ACCEPTANCE", "DEV-LEAD"], "schema-ref": GM + "schemas/product-acceptance.cue"}
	"CHECK-RESULTS": {"document-type": "RECORD_CARRIER", path: "docs/records/checks.cue", area: "BEHAVIOUR", purpose: "VERIFICATION CHECK_RESULT records per criterion and candidate.", consumers: ["PRODUCT-ACCEPTANCE", "REVIEWER"], "schema-ref": GM + "schemas/common.cue"}
	"VALIDATIONS": {"document-type": "RECORD_CARRIER", path: "docs/records/validations.cue", area: "BEHAVIOUR", purpose: "The OWNER's VALIDATION CHECK_RESULT records.", consumers: ["PRODUCT-ACCEPTANCE"], "schema-ref": GM + "schemas/common.cue"}
	"LIFECYCLE": {"document-type": "RECORD_CARRIER", path: "docs/records/lifecycle.cue", area: "BEHAVIOUR", purpose: "LIFECYCLE_RECORD history.", consumers: ["PRODUCT-CONTRACT", "SYSTEM-CONTRACT"], "schema-ref": GM + "schemas/worklog.cue"}
	"SYSTEM-CONTRACT": {"document-type": "SYSTEM_CONTRACT", path: "docs/contracts/system-contract.txt", area: "NORMATIVE", purpose: "DESIGN, ALLOCATION, ADR, ARCHETYPE.", consumers: ["ARCHITECT", "REVIEWER"], "template-ref": GM + "templates/system-contract.txt", "schema-ref": GM + "schemas/system-contract.cue"}
	"SYSTEM-COMPONENTS": {"document-type": "SYSTEM_COMPONENTS", path: "docs/contracts/system-components.txt", area: "NORMATIVE", purpose: "COMPONENTS, SPECS, INTERFACES, DATA CONTRACTS.", consumers: ["DEV-LEAD", "DEVELOPER"], "template-ref": GM + "templates/system-components.txt", "schema-ref": GM + "schemas/system-components.cue"}
	"SYSTEM-RECORDS": {"document-type": "RECORD_CARRIER", path: "docs/records/system.cue", area: "NORMATIVE", purpose: "Records of SYSTEM-CONTRACT and SYSTEM-COMPONENTS.", consumers: ["SYSTEM-CONTRACT", "SYSTEM-COMPONENTS"], "schema-ref": GM + "schemas/system-components.cue"}
	"PROJECT-RECORDS": {"document-type": "RECORD_CARRIER", path: "docs/records/project.cue", area: "NORMATIVE", purpose: "Records of PROJECT-CONTRACT.", consumers: ["PROJECT-CONTRACT"], "schema-ref": GM + "schemas/project-contract.cue"}
	"PRODUCT-MODEL": {"document-type": "PRODUCT_MODEL", path: "docs/contracts/product-model.txt", area: "NORMATIVE", purpose: "Concepts, states and rules of the sandpile and game.", consumers: ["ARCHITECT"], "template-ref": GM + "templates/product-model.txt", "schema-ref": GM + "schemas/product-model.cue"}
	"PROJECT-MODEL": {"document-type": "PROJECT_MODEL", path: "docs/contracts/project-model.txt", area: "NORMATIVE", purpose: "Lifecycle transitions of GRN records and the procedures bound to them.", consumers: ["PM"], "template-ref": GM + "templates/project-model.txt", "schema-ref": GM + "schemas/project-model.cue"}
	"TERMINOLOGY": {"document-type": "TERMINOLOGY", path: "docs/contracts/terminology.txt", area: "NORMATIVE", purpose: "GRN TERMS over gm TERMINOLOGY.", consumers: ["every ROLE"], "template-ref": GM + "templates/terminology.txt"}
	"INVARIANTS": {"document-type": "INVARIANTS", path: GM + "invariants.txt", area: "NORMATIVE", purpose: "Shared gm INVARIANTS; GRN adds AGENTS.md guardrails.", consumers: ["every ROLE"], direction: "OUTBOUND"}
	"README": {"document-type": "README", path: "README.md", area: "REFERENCES", purpose: "Entry for readers; How To Run and How To Change route AGENTS.", consumers: ["visitor", "OWNER", "every AGENT"], "template-ref": GM + "templates/README.md"}
	"ENTRY": {path: "AGENTS.md", area: "NORMATIVE", purpose: "Entry of every AGENT: routes, authority order, guardrails G1 and G2.", consumers: ["every AGENT"]}
	"CLAUDE-ENTRY": {path: "CLAUDE.md", area: "REFERENCES", purpose: "Imports AGENTS.md for Claude Code.", consumers: ["Claude Code"]}
	"CHANGE-CONTRACT": {path: "docs/contracts/change-contract.txt", area: "NORMATIVE", purpose: "OBLIGATIONS and CONSTRAINTS of every GRN CHANGE: authority, BRANCHES, BASELINES, REPOSITORY RULES.", consumers: ["every change ROLE"], "template-ref": GM + "templates/project-contract.txt"}
	"CHANGE-PROTOCOL": {"document-type": "PROTOCOL_DEFINITION", path: "docs/protocols/change.txt", area: "NORMATIVE", purpose: "Steps, gates and modes of a GRN CHANGE, from OWNER INPUT to VALIDATION or rollback.", consumers: ["PO", "PM", "ARCHITECT", "DEV-LEAD"], "template-ref": GM + "templates/protocol-instance.txt", "schema-ref": GM + "schemas/protocol-instance.cue with protocol-logic.cue and protocol-continuation.cue"}
	"AGENT-CORE": {path: "docs/contracts/agent-core.txt", area: "NORMATIVE", purpose: "RULES every change ROLE reads.", consumers: ["PM", "ARCHITECT", "DEV-LEAD", "DEVELOPER", "REVIEWER", "AUDITOR", "V&V"]}
	"ARCHITECT-DEV-LEAD": {path: "docs/contracts/architect-and-dev-lead.txt", area: "NORMATIVE", purpose: "RULES of ARCHITECT and DEV-LEAD ACTIONS.", consumers: ["ARCHITECT", "DEV-LEAD"]}
	"GOVERNANCE-RECORDS": {"document-type": "RECORD_CARRIER", path: "docs/records/governance.cue", area: "NORMATIVE", purpose: "GRN additions to the gm work model.", consumers: ["PM", "DEV-LEAD"]}
	"OWNER-INPUTS": {"document-type": "INPUT_SOURCE", path: "docs/plans/owner-inputs.txt", area: "BEHAVIOUR", purpose: "OWNER INPUTS that admit GRN work, verbatim, append only.", consumers: ["every ROLE"]}
	"PROJECT-PLAN": {"document-type": "PROJECT_PLAN", path: "docs/plans/project-plan.txt", area: "BEHAVIOUR", purpose: "Plan.", consumers: ["OWNER", "PM"], "template-ref": GM + "templates/project-plan.txt"}
	"PROJECT-TASKS": {"document-type": "PROJECT_TASKS", path: "docs/plans/project-tasks.txt", area: "BEHAVIOUR", purpose: "TASKS.", consumers: ["PM", "DEV-LEAD"], "template-ref": GM + "templates/project-tasks.txt"}
	"PROJECT-WORKS": {"document-type": "PROJECT_WORKS", path: "docs/plans/project-works.txt", area: "BEHAVIOUR", purpose: "WORKS.", consumers: ["DEV-LEAD"], "template-ref": GM + "templates/project-works.txt"}
	"CURRENT-TASKS": {"document-type": "CURRENT_TASKS", path: "docs/plans/current-tasks.txt", area: "BEHAVIOUR", purpose: "Current TASKS view.", consumers: ["OWNER", "PM"], "template-ref": GM + "templates/current-tasks.txt"}
	"THREADS": {path: "docs/plans/threads.txt", area: "BEHAVIOUR", purpose: "THREAD ids, titles, branches, GOALS and the GOAL that owns each TASK (OWNER GRN-IN-78).", consumers: ["OWNER", "PM"]}
	"THREAD-TASK-REPORT": {path: "docs/templates/thread-task-report.txt", area: "REFERENCES", purpose: "TEMPLATE of the per-thread task report; extends the gm activity-task report by reference.", consumers: ["PM"], "template-ref": GM + "templates/activity-task-report.txt", "schema-ref": "docs/records/governance.cue #THREAD_TASK_REPORT"}
	"TRACE": {path: "trace.json", area: "BEHAVIOUR", purpose: "EVIDENCE: TRACE entries per ACTION.", consumers: ["REVIEWER", "AUDITOR"]}
	"SITE": {path: "public/", area: "PRODUCTION", purpose: "IMPLEMENTATION served by the WORKER.", consumers: ["GRN-COMP-02"]}
	"BUILD": {path: "wrangler.toml", area: "BUILD", purpose: "WORKER configuration for production and [env.staging].", consumers: ["GRN-COMP-03"]}
}

// The one literal of the gm revision; configurationValues and dependencies derive from it.
let GMREV = "0721fc0bfa027f09e321d9f2273d0c78039f9520"

configurationValues: [K=string]: #CONFIGURATION_VALUE & {key: K}
configurationValues: {
	CRITICALITY_DOMAIN: {value: "GRN-CRITICALITY", "value-type": "ENUM_DEFINITION reference", scope: "Every GRN NEED, OBJECTIVE and REQUIREMENT", source: "docs/records/requirements.cue criticalityDomain", "constraint-ref": GM + "schemas/product-contract.cue #REQUIREMENT criticality"}
	HOSTNAME: {value: "granula.alxevt.com", "value-type": "hostname", scope: "PRODUCTION", source: "OWNER GRN-IN-01"}
	"STAGING HOSTNAME": {value: "granula-stage.alxevt.com", "value-type": "hostname", scope: "STAGING", source: "OWNER GRN-IN-07"}
	"GEMS MODEL REFERENCE": {value: "qobeat/gm@" + GMREV, "value-type": "git revision", scope: "@gm/ references", source: "OWNER GRN-IN-05"}
	"CUE VERSION": {value: "v0.14.1 or later with cue.mod language v0.14.0 for gm schemas", "value-type": "tool version", scope: "cue vet of docs/records/", source: "OWNER GRN-IN-18"}
	"REPORT REQUIREMENT RULE": {value: "requirement-slug project-governance gives req-id GM-TPM-INVARIANTS, the file-id of @gm/references/invariants.txt, which governs GRN governance work", "value-type": "RULE text", scope: "activity-task report req-id cells", source: "OWNER GRN-IN-22", "constraint-ref": GM + "templates/activity-task-report.txt SECTION 02"}
	"REPORT REGULAR RULE": {value: "Mode REGULAR omits only the rows that the TEMPLATE omits; no further TASK is omitted", "value-type": "RULE text", scope: "activity-task report mode REGULAR", source: "OWNER GRN-IN-22", "constraint-ref": GM + "templates/activity-task-report.txt SECTION DEFAULTS"}
}

dependencies: "GRN-DEP-GM": #DEPENDENCY & {
	"dependency-id": "GRN-DEP-GM", "source-ref": "https://github.com/qobeat/gm", revision: GMREV
	purpose: "gm INVARIANTS, TERMINOLOGY, TEMPLATES and SCHEMAS.", "consumer-refs": ["AGENTS.md", "docs/contracts/", "docs/records/"]
	"entry-ref": "@gm/AGENTS.md", compatibility: "Records vet against the schemas at this revision.", "availability-condition": "qobeat/gm readable by the ACTOR."
}
dependencies: "GRN-DEP-CF-RUNBOOK": #DEPENDENCY & {
	"dependency-id": "GRN-DEP-CF-RUNBOOK", "source-ref": "anthropic-skills:cloudflare references/runbook.md", revision: "Live: the skill version installed in the session."
	purpose: "Account constants and the steps that set up a WORKER, its Workers Builds trigger, repository connection and custom domain."
	"consumer-refs": ["docs/contracts/project-contract.txt SECTION 05 DEPLOYMENT", "fileBindings README: Deployment procedure"]
	"entry-ref": "references/runbook.md", compatibility: "Commands use wrangler 4.123.0; a step that fails stops the setup and is reported.", "availability-condition": "Only when a DEPLOYMENT RESOURCE is set up or recreated with OWNER APPROVAL (guardrail G2)."
}

baselines: "GRN-BL-1.1": #BASELINE & {
	"baseline-id": "GRN-BL-1.1", "source-revision": "ad8ae5ff3d0b87619e07948aa80eeea3fac05259", "governing-revision": "product-contract.txt 0.0.2"
	composition: ["public/", "wrangler.toml", "docs/"], scope: "PRODUCTION version 1.1.0 deployed from main", "acceptance-refs": []
}

// Report SOURCES of @gm/references/templates/activity-task-report.txt (project-contract.txt SECTION 04 REPORT; OWNER GRN-IN-22).
activityTaskReportBinding: #ACTIVITY_TASK_REPORT_BINDING & {
	"time-zone":         "America/New_York"
	"zone-label":        "ET"
	"requirement-rule":  "docs/records/project.cue configurationValues REPORT REQUIREMENT RULE"
	"message-source":    "docs/plans/owner-inputs.txt: the GRN-IN-NN that TASK.intent-id starts with"
	"assignment-source": "docs/plans/current-tasks.txt SECTION 05 ASSIGNMENTS (governance.cue #CURRENT_TASK_ASSIGNMENT)"
	"governance-repos":  ["qobeat/gm"]
	"thread-source":     "the THREAD list of the granula.alxevt.com Claude project, read at render time"
	"regular-rule":      "docs/records/project.cue configurationValues REPORT REGULAR RULE"
}

// Per-thread task report (docs/templates/thread-task-report.txt, OWNER GRN-IN-38); it extends activityTaskReportBinding.
threadTaskReportBinding: #THREAD_TASK_REPORT_BINDING & {
	"base-binding":   "docs/records/project.cue activityTaskReportBinding"
	"agents-source":  "docs/plans/project-works.txt SECTION 03 WORK AGENTS (governance.cue #WORK_AGENTS)"
	"running-source": "each THREAD's own count of its running SUBAGENTS, asked at render time; 0 for a resolved THREAD"
}
