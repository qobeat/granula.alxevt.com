package gmdefinitions

import "list"

// GRN SYSTEM records bound by system-contract.txt (SCOPE_DESCRIPTION, DESIGN, ALLOCATION, ADR, ARCHETYPE, STANDARD_USE, PATTERN_USE)
// and system-components.txt (SCOPE_DESCRIPTION, COMPONENT, COMPONENT_SPEC, INTERFACE, DATA_CONTRACT). Deployment values: project-contract.txt DEPLOYMENT.

scopes: "GRN-SCOPE-SYSTEM": #SCOPE_DESCRIPTION & {
	"scope-id": "GRN-SCOPE-SYSTEM"
	purpose:    "Realize GRN-REQ-01 to GRN-REQ-30 as one static SITE behind one Cloudflare WORKER per environment."
	"in-scope": ["public/", "wrangler.toml", "the WORKERS, Workers Builds triggers and custom domains of project-contract.txt DEPLOYMENT"]
	"out-of-scope": ["server-side code", "accounts", "analytics", "third-party RESOURCES"]
	actors: ["ARCHITECT (owning ROLE)", "DEV-LEAD", "REVIEWER"]
	environment:            "The Cloudflare RESOURCES of project-contract.txt DEPLOYMENT; any browser with WebGL2."
	"activation-condition": "The revision at main HEAD."
}
scopes: "GRN-SCOPE-COMPONENTS": #SCOPE_DESCRIPTION & {
	"scope-id": "GRN-SCOPE-COMPONENTS"
	purpose:    "Decompose GRN-DESIGN-01 into bounded components."
	"in-scope": ["public/", "wrangler.toml", "the Cloudflare RESOURCES of project-contract.txt DEPLOYMENT"]
	"out-of-scope": ["visitor browsers"]
	actors:                 scopes["GRN-SCOPE-SYSTEM"].actors
	environment:            scopes["GRN-SCOPE-SYSTEM"].environment
	"activation-condition": scopes["GRN-SCOPE-SYSTEM"]["activation-condition"]
}
let SYS = scopes["GRN-SCOPE-SYSTEM"]["scope-id"]
let CMP = scopes["GRN-SCOPE-COMPONENTS"]["scope-id"]

standards: [ID=string]: #STANDARD_USE & {"standard-id": ID}
standards: "STD-29148": {
	title: "Systems and software engineering - Life cycle processes - Requirements engineering", edition: "ISO/IEC/IEEE 29148:2018"
	locator: "https://www.iso.org/standard/72089.html"
	"applicable-content": "Requirement ownership, unique identification, source traceability and verification criteria."
	"local-rule-refs": ["docs/records/requirements.cue", "docs/records/acceptance.cue"]
	rationale:          "Each GRN REQUIREMENT is SINGULAR, identified and bound to one criterion."
	"assessment-scope": "GRN REQUIREMENT and CRITERION records."
	limits:             "A source citation does not establish implementation; no certification is claimed."
}
standards: "STD-42010": {
	title: "Software, systems and enterprise - Architecture description", edition: "ISO/IEC/IEEE 42010:2022"
	locator: "https://www.iso.org/standard/74393.html"
	"applicable-content": "Stakeholders, concerns, views and architecture decisions."
	"local-rule-refs": ["docs/contracts/system-contract.txt"]
	rationale:          "The GRN design, allocation and ADRs form the architecture description."
	"assessment-scope": "system-contract.txt and system-components.txt."
	limits:             "It governs the description, not the correctness of the architecture."
}
standards: "STD-25010": {
	title: "Systems and software engineering - Product quality model", edition: "ISO/IEC 25010:2023"
	locator: "https://www.iso.org/standard/78176.html"
	"applicable-content": "Functional suitability, interaction capability, compatibility, reliability, security and maintainability characteristics."
	"local-rule-refs": ["docs/records/requirements.cue iso-rationale"]
	rationale:          "Each GRN REQUIREMENT names the quality characteristic it serves."
	"assessment-scope": "GRN-REQ-01 to GRN-REQ-30 and GRN-REQ-40 to GRN-REQ-53."
	limits:             "No threshold beyond the GRN criteria; no conformity claim."
}

patterns: [ID=string]: #PATTERN_USE & {"pattern-id": ID}
patterns: "AZ-DESPAT:static-content-hosting": {
	name: "Static Content Hosting", locator: "https://learn.microsoft.com/en-us/azure/architecture/patterns/static-content-hosting"
	problem:      "Serving a static page through application code costs compute and adds failure modes."
	mechanism:    "The Cloudflare edge serves public/ as Workers static assets with no Worker script."
	allocation:   "GRN-COMP-02 and GRN-COMP-03 (GRN-REQ-07, GRN-REQ-08)."
	consequences: "No server logic is available; every deploy replaces the whole asset set."
	alternative:  "A Worker script serving the page, rejected in GRN-ADR-01."
	"check-refs": ["GRN-AC-07", "GRN-AC-08"]
}
patterns: "AZ-DESPAT:gatekeeper": {
	name: "Gatekeeper", locator: "https://learn.microsoft.com/en-us/azure/architecture/patterns/gatekeeper"
	problem:      "The page must reach browsers only with its security headers."
	mechanism:    "The Cloudflare edge applies public/_headers to every response before it reaches the browser."
	allocation:   "GRN-COMP-02 (GRN-REQ-07)."
	consequences: "Header changes need a deploy; the page cannot load third-party RESOURCES under its CSP."
	alternative:  "Meta-tag CSP only, which cannot set X-Content-Type-Options."
	"check-refs": ["GRN-AC-07"]
}

design: "GRN-DESIGN-01": #SYSTEM_DESIGN & {
	id: "GRN-DESIGN-01", revision: "0.0.3", "scope-ref": SYS
	purpose:          "Realize GRN-REQ-01 to GRN-REQ-30 as one static SITE behind one Cloudflare WORKER."
	"design-summary": "public/index.html is one page FILE holding its CSS, HTML and an IIFE script. The GRID lives in two R32UI textures ping-ponged by an integer fragment shader that also counts TOPPLES in an odometer texture; a reduce pass reads AVALANCHE activity back every 3 frames; a display shader draws tiers and toppling colours of the PALETTE. The GAME LAYER, i18n and the Web Audio synth run in the same script; GAME STATE persists in localStorage. The WORKER serves public/ without a script."
	"model-refs": ["docs/contracts/product-model.txt"]
	"archetype-ref": "GRN-ARCH-01"
	"component-refs": ["GRN-COMP-01", "GRN-COMP-02", "GRN-COMP-03"]
	"interface-refs": ["GRN-IF-01", "GRN-IF-02", "GRN-IF-03"]
	"data-contract-refs": ["GRN-DC-01", "GRN-DC-02", "GRN-DC-03", "GRN-DC-04", "GRN-DC-05"]
	"allocation-refs": [for k, _ in allocations {k}]
	"adr-refs": ["GRN-ADR-01", "GRN-ADR-02", "GRN-ADR-03", "GRN-ADR-04", "GRN-ADR-05", "GRN-ADR-10"]
	"implementation-refs": ["public/index.html", "public/_headers", "wrangler.toml"]
	"source-refs": ["docs/contracts/product-contract.txt", "OWNER GRN-IN-01"]
}

archetypes: "GRN-ARCH-01": #ARCHETYPE_BINDING & {
	id: "GRN-ARCH-01", revision: "0.0.1", "scope-ref": SYS, "design-ref": "GRN-DESIGN-01"
	"pattern-ref":         "AZ-DESPAT:static-content-hosting"
	"selection-rationale": "All behaviour runs in the browser; the server only hands out files."
	"requirement-refs": ["GRN-REQ-07", "GRN-REQ-08"]
	"design-rule-refs": ["GRN-ADR-01"]
	"conformance-check-refs": ["GRN-AC-07"]
	"source-refs": ["https://learn.microsoft.com/en-us/azure/architecture/patterns/static-content-hosting"]
}

let PAGE = ["01", "02", "03", "04", "05", "06", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31"]
let LABS = ["40", "41", "42", "43", "44", "45", "46", "47", "50", "51", "52", "53", "55"]
let PAGE15 = ["48", "49", "54"]
allocations: [ID=string]: #DESIGN_ALLOCATION & {id: ID, revision: *"0.0.3" | string, rationale: *"The page implements every visitor-facing behaviour (GRN-ADR-01)." | string}
allocations: {
	for n in LABS {
		"GRN-ALLOC-\(n)": {
			revision: "0.0.1", "requirement-ref": "GRN-REQ-\(n)", "target-ref": "GRN-COMP-01", "target-file-type": "SYSTEM_COMPONENTS"
			contribution: "The LABS section of public/index.html realizes the behaviour on the GRID textures.", rationale: "GRN-ADR-10."
			"criterion-refs": ["GRN-AC-\(n)"]
			"source-refs": ["docs/records/requirements.cue GRN-REQ-\(n)"]
		}
	}
	for n in PAGE15 {
		"GRN-ALLOC-\(n)": {
			revision: "0.0.1", "requirement-ref": "GRN-REQ-\(n)", "target-ref": "GRN-COMP-01", "target-file-type": "SYSTEM_COMPONENTS"
			contribution: "public/index.html realizes the behaviour on the GRID textures and the reduction."
			"criterion-refs": ["GRN-AC-\(n)"]
			"source-refs": ["docs/records/requirements.cue GRN-REQ-\(n)"]
		}
	}
	for n in PAGE {
		"GRN-ALLOC-\(n)": {
			"requirement-ref": "GRN-REQ-\(n)", "target-ref": "GRN-COMP-01", "target-file-type": "SYSTEM_COMPONENTS"
			contribution: "public/index.html realizes the behaviour."
			"criterion-refs": ["GRN-AC-\(n)"]
			"source-refs": ["docs/records/requirements.cue GRN-REQ-\(n)"]
		}
	}
	"GRN-ALLOC-07": {
		"requirement-ref": "GRN-REQ-07", "target-ref": "GRN-COMP-02", "target-file-type": "SYSTEM_COMPONENTS"
		contribution: "The asset set and its headers.", rationale: "Static content hosting (GRN-ADR-01)."
		"criterion-refs": ["GRN-AC-07"], "source-refs": ["docs/records/requirements.cue GRN-REQ-07"]
	}
	"GRN-ALLOC-07B": {
		"requirement-ref": "GRN-REQ-07", "target-ref": "GRN-COMP-03", "target-file-type": "SYSTEM_COMPONENTS"
		contribution: "The WORKER and custom domain that serve the asset set.", rationale: "GRN-ADR-02."
		"criterion-refs": ["GRN-AC-07"], "source-refs": ["docs/records/requirements.cue GRN-REQ-07"]
	}
	"GRN-ALLOC-08": {
		"requirement-ref": "GRN-REQ-08", "target-ref": "GRN-COMP-03", "target-file-type": "SYSTEM_COMPONENTS"
		contribution: "The Workers Builds trigger on main.", rationale: "GRN-ADR-02."
		"criterion-refs": ["GRN-AC-08"], "source-refs": ["docs/records/requirements.cue GRN-REQ-08"]
	}
}

adrs: [ID=string]: #ADR & {id: ID, revision: *"0.0.2" | string, "scope-ref": SYS, "lifecycle-state": "PROPOSED", "neutral-consequences": [...]}
adrs: "GRN-ADR-01": {
	title: "Static assets only", context: "The OWNER's site pack is one HTML page FILE holding its CSS and script."
	decision:  "Serve the SITE as Workers static assets with no Worker script; keep the page one FILE with zero dependencies."
	rationale: "Nothing in GRN-REQ-01 to GRN-REQ-28 needs server logic or bundling. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-01 \"finish this implementation\"); MF-PRACTICE:bliki/Yagni \"some capability we presume our software needs in the future should not be built now\"; ISO/IEC 25010:2023 maintainability; AZ-DESPAT:static-content-hosting \"Deploy static content to a cloud-based storage service that can deliver it directly to the client.\""
	alternatives: ["A Worker script or a framework build step."]
	"positive-consequences": ["No server code to fail or pay for."], "negative-consequences": ["No server-side storage for GAME STATE."]
	"requirement-refs": ["GRN-REQ-07"], "component-refs": ["GRN-COMP-02", "GRN-COMP-03"]
	"decided-at": "2026-12-01T01:23:07Z", "decided-by": "PO", "decision-evidence-ref": "PR #1 merge a3dafea"
	"source-refs": ["INITIAL IMPLEMENTATION SOURCE", "MF-PRACTICE:bliki/Yagni", "AZ-DESPAT:static-content-hosting"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
}
adrs: "GRN-ADR-02": {
	title: "Cloudflare Workers Builds instead of GitHub Pages", context: "The pack shipped a GitHub Pages workflow for qobeat/granula."
	decision:  "Deploy with a Workers Builds trigger on main and a Workers custom domain, as for the other alxevt.com sites; drop the pack's GitHub Pages workflow, CNAME, .nojekyll and publish helpers."
	rationale: "The OWNER asked for the Cloudflare route; the repository name differs from qobeat/granula. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-02 \"use cloud flare admin mcp, same as you deployed gcm\"); MF-PRACTICE:bliki/ContinuousDelivery \"every change goes through the pipeline and automatically gets put into production\"; SWEBOK:software-configuration-management; ISO/IEC/IEEE 12207:2017; no DESPAT fits a deploy route (GM ADAPTATIONS)."
	alternatives: ["GitHub Pages."]
	"positive-consequences": ["One deploy route for all alxevt.com sites."], "negative-consequences": ["Cloudflare RESOURCES are in the GUARDED-AREA (project-contract.txt SECTION 02)."]
	"requirement-refs": ["GRN-REQ-08"], "component-refs": ["GRN-COMP-03"]
	"decided-at": "2026-12-01T01:23:07Z", "decided-by": "PO", "decision-evidence-ref": "PR #1 merge a3dafea"
	"source-refs": ["OWNER GRN-IN-02", "anthropic-skills:cloudflare references/runbook.md", "MF-PRACTICE:bliki/ContinuousDelivery"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
}
adrs: "GRN-ADR-03": {
	title: "Governance model of GCM without MESSAGES", context: "The OWNER asked to copy the GCM governance model without messages."
	decision:  "Adopt the GCM document set without project-communications.txt, communications.cue, the MESSAGE REPOSITORY, LEDGER task links and inputs/ message bodies; load gm templates and schemas through @gm/ instead of copying them."
	rationale: "GRN has no AGENT MESSAGE channel. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-03 \"copy governance model from gcm but without messages\"; GRN-IN-05 \"do not duplicate governance files from gm repo, load them via @\"); SWEBOK:software-engineering-management; ISO/IEC/IEEE 12207:2017; no DESPAT fits a PROCESS DECISION (GM ADAPTATIONS)."
	alternatives: ["The full GCM set."]
	"positive-consequences": ["One source of gm definitions."], "negative-consequences": ["Checks need a gm checkout at the GEMS MODEL REFERENCE."]
	"requirement-refs": []
	"decided-at": "2026-12-01T01:23:07Z", "decided-by": "PO", "decision-evidence-ref": "PR #1 merge a3dafea"
	"source-refs": ["OWNER GRN-IN-03", "OWNER GRN-IN-05"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
}
adrs: "GRN-ADR-04": {
	title: "STAGING environment", context: "The OWNER asked for a staging environment like lich.alxevt.com."
	decision:  "Add [env.staging] Worker granula-staging, deployed on each push to BRANCH staging by its own Workers Builds trigger and served at granula-stage.alxevt.com; a CHANGE reaches staging first, main deploys production."
	rationale: "The OWNER named the lich.alxevt.com pattern with a fixed hostname. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-07 \"setup staging environment granula-stage.alxevt.com like it is done in lich.axlevt.com\"); MF-PRACTICE:bliki/DeploymentPipeline \"Each stage provides increasing confidence, usually at the cost of extra time.\"; SWEBOK:software-configuration-management; ISO/IEC/IEEE 12207:2017; no DESPAT fits a deploy route (GM ADAPTATIONS)."
	alternatives: ["Workers preview URLs per PULL REQUEST."]
	"positive-consequences": ["A CHANGE is checked on a real hostname before production."], "negative-consequences": ["A second WORKER and trigger to keep."]
	"requirement-refs": ["GRN-REQ-08"], "component-refs": ["GRN-COMP-03"]
	"decided-at": "2026-12-01T02:09:24Z", "decided-by": "OWNER", "decision-evidence-ref": "OWNER GRN-IN-07; PR #2 merge 40ac55f"
	"source-refs": ["OWNER GRN-IN-07", "qobeat/lichess.alxevt.com wrangler.jsonc env.staging", "MF-PRACTICE:bliki/DeploymentPipeline"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-08"
}
adrs: "GRN-ADR-05": {
	revision: "0.0.1", title: "Per-rule settings registry", context: "The OWNER asked for a direction control of the Directed rule and for other TOPPLE RULES to get their own controls."
	decision:  "Keep one RULE_SETTINGS table keyed by TOPPLE RULE id; each entry names a state key, its chip values and labels. The Rule menu renders the chips of the chosen rule, the shaders read the values as uniforms (u_dir, u_spread, u_threshold), and the language carry keeps them."
	rationale: "A further rule control is one table entry, with no new menu code. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-32 \"other modes may also have own controls - architect/design this and implement properly\"); SWEBOK:software-design; ISO/IEC 25010:2023 maintainability: modifiability; no AZ-DESPAT or EIP-DESPAT fits a table inside one page FILE."
	alternatives: ["A hand-written control per rule in the menu code.", "A separate settings panel outside the Rule menu."]
	"positive-consequences": ["Settings sit next to the rule they change.", "One code path validates and applies every setting."], "negative-consequences": ["A setting with no chip form (a free number) needs a new control kind."]
	"requirement-refs": ["GRN-REQ-29", "GRN-REQ-30"], "component-refs": ["GRN-COMP-01"]
	"source-refs": ["OWNER GRN-IN-32"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-12"
}

adrs: "GRN-ADR-10": {
	revision: "0.0.1"
	title: "LAB MODELS run on the GRID textures of the page", context: "The OWNER approved four LABS of real-life problems (GRN-IN-40); each needs a MODEL stepped and drawn on a lattice."
	decision:  "Run each LAB MODEL as its own step, count and display shaders on the GRID and odometer textures of the page, inside a centred region; save the SANDBOX GRID and camera when a LAB opens and restore them on Exit; keep SCENARIOS as data in the page."
	rationale: "The page already owns a 512x512 GPU lattice, its reduce pass and camera, so a LAB adds shaders, not a second engine. RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-36 \"design modes so we can investigate real-life problems\"; GRN-IN-40 approval of the four LABS); MF-PRACTICE:bliki/Yagni; ISO/IEC 25010:2023 maintainability; no DESPAT fits an in-page simulation choice (GM ADAPTATIONS)."
	alternatives: ["A separate page per LAB.", "A CPU simulation in JavaScript."]
	"positive-consequences": ["One FILE and one deploy; regions up to 512x512 step at frame rate."], "negative-consequences": ["public/index.html grows; a LAB and the SANDBOX cannot run at once."]
	"requirement-refs": ["GRN-REQ-40", "GRN-REQ-42", "GRN-REQ-46"], "component-refs": ["GRN-COMP-01"]
	"decided-at": "2026-12-01T11:53:16Z", "decided-by": "OWNER", "decision-evidence-ref": "OWNER GRN-IN-40"
	"source-refs": ["OWNER GRN-IN-36", "OWNER GRN-IN-40", "MF-PRACTICE:bliki/Yagni"], "lifecycle-record-ref": "docs/records/lifecycle.cue GRN-LR-20"
}

components: [ID=string]: #COMPONENT & {id: ID, revision: *"0.0.3" | string, "design-ref": "GRN-DESIGN-01"}
components: "GRN-COMP-01": {
	revision: "0.0.5"
	name: "Simulator page", purpose: "Simulate, render and gamify the sandpile and the LABS in the browser."
	responsibility: "GRID textures, simulation, odometer and reduce shaders; display shader with PALETTES; DROP, zoom and pan input; menus; PRESETS; GAME LAYER; LABS with their MODEL shaders, SCENARIOS and LAB SANDBOX; i18n; Web Audio synth."
	"spec-refs": ["GRN-SPEC-01"], "provided-interface-refs": ["GRN-IF-01", "GRN-IF-03"], "required-interface-refs": []
	"data-contract-refs": ["GRN-DC-01", "GRN-DC-02", "GRN-DC-03", "GRN-DC-04", "GRN-DC-05"], "implementation-refs": ["public/index.html"], "source-refs": ["GRN-DESIGN-01"]
}
components: "GRN-COMP-02": {
	name: "Static asset set", purpose: "Supply the edge with the FILES and headers of the SITE."
	responsibility: "public/index.html, public/404.html, public/robots.txt, public/_headers."
	"spec-refs": ["GRN-SPEC-02"], "provided-interface-refs": [], "required-interface-refs": ["GRN-IF-02"]
	"implementation-refs": ["public/"], "source-refs": ["GRN-DESIGN-01"]
}
components: "GRN-COMP-03": {
	name: "Worker and deployment", purpose: "Serve the asset set and redeploy it as project-contract.txt DEPLOYMENT binds."
	responsibility: "wrangler.toml; the WORKERS, Workers Builds triggers and custom domains of project-contract.txt DEPLOYMENT."
	"spec-refs": ["GRN-SPEC-03"], "provided-interface-refs": ["GRN-IF-02"], "required-interface-refs": []
	"implementation-refs": ["wrangler.toml", "docs/contracts/project-contract.txt DEPLOYMENT"], "source-refs": ["GRN-DESIGN-01"]
}

specs: [ID=string]: #COMPONENT_SPEC & {id: ID, revision: *"0.0.3" | string, "behaviour-model-refs": ["docs/contracts/product-model.txt"], "operating-condition-refs": ["\(SYS) environment"]}
specs: "GRN-SPEC-01": {
	revision: "0.0.5"
	"component-ref": "GRN-COMP-01", purpose: "Specify the page against its allocated requirements."
	"requirement-refs": [for n in list.Concat([PAGE, PAGE15, LABS]) {"GRN-REQ-\(n)"}], "allocation-refs": [for n in list.Concat([PAGE, PAGE15, LABS]) {"GRN-ALLOC-\(n)"}]
	"satisfaction-boundary": "Behaviour inside a WebGL2 browser tab; the GPU driver and the browser are outside."
	"interface-refs": ["GRN-IF-01", "GRN-IF-03"], "data-contract-refs": ["GRN-DC-01", "GRN-DC-02", "GRN-DC-03", "GRN-DC-04", "GRN-DC-05"]
	"verification-case-refs": [for n in list.Concat([PAGE, PAGE15, LABS]) {"GRN-AC-\(n)"}], "implementation-refs": ["public/index.html"], "source-refs": ["GRN-DESIGN-01"]
}
specs: "GRN-SPEC-02": {
	"component-ref": "GRN-COMP-02", purpose: "Specify the asset set and headers."
	"requirement-refs": ["GRN-REQ-07"], "allocation-refs": ["GRN-ALLOC-07"]
	"satisfaction-boundary": "Files under public/ as served by the edge."
	"verification-case-refs": ["GRN-AC-07"], "implementation-refs": ["public/"], "source-refs": ["GRN-DESIGN-01"]
}
specs: "GRN-SPEC-03": {
	"component-ref": "GRN-COMP-03", purpose: "Specify the WORKERS and their triggers."
	"requirement-refs": ["GRN-REQ-07", "GRN-REQ-08"], "allocation-refs": ["GRN-ALLOC-07B", "GRN-ALLOC-08"]
	"satisfaction-boundary": "Cloudflare account RESOURCES named in project-contract.txt DEPLOYMENT."
	"verification-case-refs": ["GRN-AC-07", "GRN-AC-08"], "implementation-refs": ["wrangler.toml"], "source-refs": ["GRN-ADR-02", "GRN-ADR-04"]
}

interfaces: [ID=string]: #INTERFACE & {id: ID, revision: *"0.0.2" | string, "compatibility-policy-ref": *"Breaking change needs a new REQUIREMENT revision with PO APPROVAL." | string}
interfaces: "GRN-IF-01": {
	name: "Visitor controls", "owner-component-ref": "GRN-COMP-01", direction: "INBOUND"
	purpose:   "Let a visitor drive the simulation."
	operation: "Pointer, touch, wheel and keyboard events on the canvas, dock, quick bar, rail, HUD and game panel; URL query lang."
	revision: "0.0.4"
	"input-contract-refs": ["docs/records/requirements.cue GRN-REQ-02, GRN-REQ-09 to GRN-REQ-30, GRN-REQ-40 to GRN-REQ-53"], "output-contract-refs": ["rendered canvas and DOM"], "error-contract-refs": ["GRN-REQ-05 no-WebGL2 notice"]
	"source-refs": ["GRN-DESIGN-01"]
}
interfaces: "GRN-IF-02": {
	name: "Static HTTP delivery", "owner-component-ref": "GRN-COMP-03", direction: "OUTBOUND"
	purpose:   "Deliver the asset set to browsers."
	operation: "HTTPS GET of / and asset paths at the HOSTNAME and STAGING HOSTNAME."
	"input-contract-refs": ["public/"], "output-contract-refs": ["public/_headers"], "error-contract-refs": ["public/404.html"]
	"source-refs": ["GRN-ADR-01"]
}
interfaces: "GRN-IF-03": {
	name: "Acceptance observation hook", "owner-component-ref": "GRN-COMP-01", direction: "OUTBOUND"
	revision: "0.0.4"
	purpose:   "Expose state to criterion runs: cell, gridSum, occupied, unstable, state, game, palettes, cellToClient, lab, labCell, labCellToClient, bio and labProgress only read; bioRun advances a Colonies MODEL; settle runs the simulation; setBlitzEnd moves the BLITZ end; labRun runs LAB days without frames."
	operation: "With ?test in the URL, window.__granulaTest offers cell, gridSum, occupied, unstable, settle, state, game, palettes, cellToClient, setBlitzEnd, lab, labCell, labCellToClient, labRun, bio, bioRun and labProgress; without ?test it is absent."
	"input-contract-refs": ["URL query test"], "output-contract-refs": ["docs/records/acceptance.cue criteria actions"], "error-contract-refs": []
	"source-refs": ["OWNER GRN-IN-19"]
}

dataContracts: [ID=string]: #DATA_CONTRACT & {id: ID, revision: *"0.0.2" | string, "scope-ref": CMP, "owner-ref": "GRN-COMP-01", "schema-language": *"JSON in localStorage" | string, "compatibility-policy-ref": "A breaking change uses a new storage key."}
dataContracts: "GRN-DC-01": {
	name: "GAME STATE", purpose: "Keep XP, drops, missions, badges and records across visits."
	"schema-ref": "public/index.html defaultGameState() under key granula_gamification_v2"
	"record-type-refs": ["defaultGameState"], "semantic-rule-refs": ["GRN-REQ-25"]
	"producer-refs": ["GRN-COMP-01 saveGameState"], "consumer-refs": ["GRN-COMP-01 loadGameState"]
	"source-refs": ["GRN-REQ-25"]
}
dataContracts: "GRN-DC-02": {
	name: "Language choice", purpose: "Remember the visitor's UI language."
	"schema-ref": "public/index.html LANG_KEY granula_lang: ru or en"
	"record-type-refs": ["LANG_KEY"], "semantic-rule-refs": ["GRN-REQ-06"]
	"producer-refs": ["GRN-COMP-01 lang toggle"], "consumer-refs": ["GRN-COMP-01 language resolution"]
	"source-refs": ["GRN-REQ-06"]
}
dataContracts: "GRN-DC-03": {
	revision: "0.0.1", "schema-language": "JSON in sessionStorage"
	name: "Language switch carry", purpose: "Carry the field and the controls over the reload of a language switch; read once, then removed."
	"schema-ref": "public/index.html saveLangCarry() under key granula_lang_carry: grid (base64 bytes, 255 marks a CELL listed in big), big, ruleId, paletteId, dropAmount, dragDropAmount, holdDropAmount, dropStats, camX, camY, zoom"
	"record-type-refs": ["CARRY_KEY"], "semantic-rule-refs": ["GRN-REQ-06"]
	"producer-refs": ["GRN-COMP-01 saveLangCarry"], "consumer-refs": ["GRN-COMP-01 restoreLangCarry"]
	"source-refs": ["GRN-REQ-06", "OWNER GRN-IN-30"]
}
dataContracts: "GRN-DC-04": {
	revision: "0.0.1"
	name: "LAB progress", purpose: "Keep the best stars and score of each SCENARIO across visits."
	"schema-ref": "public/index.html labProgress under key granula_labs_v1: {v: 1, stars: {scenarioId: 0 to 3}, best: {scenarioId: score}}"
	"record-type-refs": ["LAB_STORAGE_KEY"], "semantic-rule-refs": ["GRN-REQ-47"]
	"producer-refs": ["GRN-COMP-01 saveLabProgress"], "consumer-refs": ["GRN-COMP-01 renderLabsMenuHTML"]
	"source-refs": ["GRN-REQ-47", "OWNER GRN-IN-40"]
}
dataContracts: "GRN-DC-05": {
	revision: "0.0.1"
	name: "GRID size", purpose: "Keep the chosen GRID side across visits."
	"schema-ref": "public/index.html under key granula_grid_v1: one of 256, 512, 1024, 2048 as a decimal string; a missing or not allowed value gives 512"
	"record-type-refs": ["GRID_STORAGE_KEY"], "semantic-rule-refs": ["GRN-REQ-49"]
	"producer-refs": ["GRN-COMP-01 setGridSize"], "consumer-refs": ["GRN-COMP-01 page start"]
	"source-refs": ["GRN-REQ-49", "OWNER GRN-IN-64"]
}
