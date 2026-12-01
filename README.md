<!-- FILE_METADATA
file-id: GRN-README
file-version: 0.0.2
project-id: GRN
file-purpose: Introduce Granula and guide readers to run, change and accept it.
file-type: README
normative-sources: [docs/contracts/project-contract.txt, docs/contracts/product-contract.txt]
template: @gm/references/templates/README.md
-->
# Granula (`granula.alxevt.com`)

**Version:** 1.2.0 candidate (1.1.0 in production). Actual readiness: [product-acceptance.txt](docs/contracts/product-acceptance.txt).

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

## 02. How To Run

Open `public/index.html` in a browser with WebGL2, or serve the folder with the production headers:

```bash
npx wrangler@4.123.0 dev
```

Stop with Ctrl+C. Without WebGL2 the page shows a notice instead of the grid.

### Fast Start

1. Open <https://granula.alxevt.com>.
2. Tap the grid: 64 grains drop where you tap and an avalanche spreads (the HUD grain total rises by 64).
3. Pick 1, 4, 16, 32, 64 or 128 in the quick bar to change the amount per tap.

### Production environment

| Item | Value |
|---|---|
| Hosting | Cloudflare Worker `granula`, static assets from `public/` ([wrangler.toml](wrangler.toml)) |
| Release binding | Workers Builds trigger on push to `main`: `npx wrangler@4.123.0 deploy` |
| Domain | `granula.alxevt.com`, Workers custom domain in zone `alxevt.com` |
| Staging | Worker `granula-staging`, push to branch `staging`, <https://granula-stage.alxevt.com> |
| Configuration | [public/_headers](public/_headers) (CSP, nosniff, HSTS, Permissions-Policy) |
| Data | Game progress and language stay in the visitor's localStorage (system.cue GRN-DC-01, GRN-DC-02) |

Setup and rollback follow the deploy runbook named in [project-contract.txt](docs/contracts/project-contract.txt) SECTION 05.

## 03. How To Change

Sources: `public/` and `wrangler.toml`. Requirements: [requirements.cue](docs/records/requirements.cue); tasks:
[project-tasks.txt](docs/plans/project-tasks.txt); plan: [project-plan.txt](docs/plans/project-plan.txt).

### Change Protocol

[project-model.txt](docs/contracts/project-model.txt) SECTION 05 P1 to P7 under gm at the GEMS MODEL REFERENCE
([project-contract.txt](docs/contracts/project-contract.txt) SECTION 07). Entry: an OWNER INPUT. Exit: merge into `main` by the PO.
Authority: [AGENTS.md](AGENTS.md) and [agent-core.txt](docs/contracts/agent-core.txt).

### ACCEPTANCE Criteria

Every control has one criterion GRN-AC-NN in [acceptance.cue](docs/records/acceptance.cue), written as a FIXTURE INSTRUCTION:
inputs, action and pass predicate. Results: [checks.cue](docs/records/checks.cue); the OWNER's VALIDATION GRN-VAL-AC01:
[validations.cue](docs/records/validations.cue). Index: [product-acceptance.txt](docs/contracts/product-acceptance.txt).

### Change Environment

Branch from `main`; open `public/index.html?test` in headless Chromium with SwiftShader WebGL2 to run the criteria through
`window.__granulaTest`; vet `docs/records/` with `cue vet -c` against `@gm/references/schemas/` (cue.mod language v0.14.0).
Push the candidate to `staging` before merging. Change work alone does not make production ready.

## 04. Architecture

One self-contained page served as static assets; details in [system-contract.txt](docs/contracts/system-contract.txt).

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
