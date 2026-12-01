<!-- FILE_METADATA
file-id: GRN-README
file-version: 0.0.3
project-id: GRN
file-purpose: Introduce Granula and guide readers to run, change and accept it.
file-type: README
normative-sources: [docs/contracts/project-contract.txt, docs/contracts/product-contract.txt]
template: @gm/references/templates/README.md
-->
# Granula (`granula.alxevt.com`)

**Version:** 1.2.0 in production; release closes with OWNER VALIDATION GRN-VAL-AC01. Actual readiness: [product-acceptance.txt](docs/contracts/product-acceptance.txt).

## 01. Purpose

Granula is an interactive WebGL2 Abelian sandpile simulator at <https://granula.alxevt.com>. A visitor drops grains on a 512 × 512 grid,
watches avalanches, switches 4 topple rules, 5 palettes and 6 presets, and plays a game layer scored from measured avalanches.

| Item | Value |
|---|---|
| NEED and OBJECTIVES | [product-contract.txt](docs/contracts/product-contract.txt) SECTION 03, 04 |
| DOMAIN | NAICS 2022 `513210` Software Publishers ([World Of Taxonomy](https://worldoftaxonomy.com/), system `naics_2022`) |
| USERS | Anonymous web visitors on desktop and phone; 1 OWNER. No accounts, analytics or third-party requests. |
| PRODUCT-CAPABILITIES | `simulation`, `game-layer`, `delivery` ([requirements.cue](docs/records/requirements.cue) capabilities) |
| COMPETITORS | Desktop sandpile programs and static sandpile image galleries; no dated comparison has been made, so no differentiation is claimed. |
| MARKET NICHE | Free, no-install sandpile play in a phone or desktop browser for curious visitors; no market study has been made. |

## 02. How To Run

Run agents start here. Nothing in this section changes a REPOSITORY FILE; a change agent records results.

| Use | Prerequisite | Action | Expected result |
|---|---|---|---|
| View | Browser with WebGL2 | Open `public/index.html` or <https://granula.alxevt.com> | The grid renders; without WebGL2 a notice replaces it |
| Serve with production headers | Node.js 22 | `npx wrangler@4.123.0 dev`; stop with Ctrl+C | <http://localhost:8787> serves the page with [public/_headers](public/_headers) |
| Run the criteria | Playwright Chromium, SwiftShader WebGL2 | Open `public/index.html?test`; run each GRN-AC-NN of [acceptance.cue](docs/records/acceptance.cue) via `window.__granulaTest` | PASS or FAIL per criterion and commit |
| Check the hosts | HTTPS access | GET <https://granula.alxevt.com/> and <https://granula-stage.alxevt.com/> | 200 `text/html` with the CSP of `public/_headers` |

Any static server can serve `public/` for the criteria; control ids and the `?test` hook are in `public/index.html`.

### Fast Start

1. Open <https://granula.alxevt.com>.
2. Tap the grid: 64 grains drop where you tap and an avalanche spreads (the HUD grain total rises by 64).
3. Pick 1, 4, 16, 32, 64 or 128 in the quick bar to change the amount per tap.

### Production environment

Production is the Cloudflare Worker `granula` at `granula.alxevt.com`, deployed from `main`; staging is `granula-stage.alxevt.com`,
deployed from branch `staging`. Owner of the bindings, commands and runbook: [project-contract.txt](docs/contracts/project-contract.txt) SECTION 05.
Game progress and language stay in the visitor's localStorage ([system.cue](docs/records/system.cue) GRN-DC-01, GRN-DC-02).

## 03. How To Change

Change agents start here and read in this order; every step points forward only.

1. gm BOOTSTRAP: @gm/AGENTS.md (gm INVARIANTS, then TERMINOLOGY).
2. The FILES of your ROLE:

| ROLE | FILES |
|---|---|
| PM | [agent-core.txt](docs/contracts/agent-core.txt), [project-contract.txt](docs/contracts/project-contract.txt) |
| ARCHITECT, DEV-LEAD | the PM FILES and [architect-and-dev-lead.txt](docs/contracts/architect-and-dev-lead.txt) |
| DEVELOPER, REVIEWER, AUDITOR, V&V | [agent-core.txt](docs/contracts/agent-core.txt) and the IMMUTABLE DIRECTIVE of the dispatch |

3. The FILES your DIRECTIVE or TASK names; [project.cue](docs/records/project.cue) fileBindings give each FILE's path, owner subject and template-ref.
   For a FILE that instantiates a gm TEMPLATE, load that TEMPLATE and only the SCHEMA definitions it names for the SECTIONS you change.

Sources: `public/` and `wrangler.toml`. Requirements: [requirements.cue](docs/records/requirements.cue); tasks:
[project-tasks.txt](docs/plans/project-tasks.txt); plan: [project-plan.txt](docs/plans/project-plan.txt).

### Change Protocol

[project-model.txt](docs/contracts/project-model.txt) SECTION 05 P1 to P7. Entry: an OWNER INPUT in
[owner-inputs.txt](docs/plans/owner-inputs.txt). Exit: merge into `main` by the PO.

### ACCEPTANCE Criteria

Every control has one criterion GRN-AC-NN in [acceptance.cue](docs/records/acceptance.cue), written as a FIXTURE INSTRUCTION:
inputs, action and pass predicate. Results: [checks.cue](docs/records/checks.cue); the OWNER's VALIDATION GRN-VAL-AC01:
[validations.cue](docs/records/validations.cue). Index: [product-acceptance.txt](docs/contracts/product-acceptance.txt).

### Change Environment

Branch from `main`; run the criteria as in section 02; vet `docs/records/` as [agent-core.txt](docs/contracts/agent-core.txt)
REPOSITORY WORK states. Push the candidate to `staging` before merging. Change work alone does not make production ready.

## 04. Architecture

One HTML page with inline scripts and styles, served as static assets; details in [system-contract.txt](docs/contracts/system-contract.txt).

### Archetype

AZ-DESPAT:static-content-hosting (GRN-ARCH-01): all behaviour runs in the browser, the edge only serves files.

### Principles

Static assets only (GRN-ADR-01); deploy from the repository (GRN-ADR-02); staging before production (GRN-ADR-04);
gm loaded by reference, never copied (GRN-ADR-03).

### System Components

GRN-COMP-01 Simulator page, GRN-COMP-02 Static asset set, GRN-COMP-03 Worker and deployment:
[system-components.txt](docs/contracts/system-components.txt).

### Data Contracts / Schemas

GAME STATE (`granula_gamification_v2`) and language (`granula_lang`) in localStorage; records under `docs/records/` follow
`@gm/references/schemas/`.

### System Contract

Design GRN-DESIGN-01, allocations GRN-ALLOC-NN and ADRs GRN-ADR-01 to 04: [system.cue](docs/records/system.cue).

### Project Contract

Manifest, file bindings, deployment and OWNER INPUTS: [project-contract.txt](docs/contracts/project-contract.txt),
records in [project.cue](docs/records/project.cue). Evidence: [trace.json](trace.json).
