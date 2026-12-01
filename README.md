<!-- FILE_METADATA
file-id: GRN-README
file-version: 0.0.4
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
| Run the criteria | The GRN-SCOPE-ACCEPTANCE environment | Run each GRN-AC-NN of [acceptance.cue](docs/records/acceptance.cue) as written | PASS or FAIL per criterion and commit |
| Check the hosts | HTTPS access | GET <https://granula.alxevt.com/> and <https://granula-stage.alxevt.com/> | 200 `text/html` with the CSP of `public/_headers` |

Browser criteria open `public/index.html` with the query that GRN-SCOPE-ACCEPTANCE names, from any static server; control ids and `window.__granulaTest` are in that page.

### Fast Start

1. Open <https://granula.alxevt.com>.
2. Tap the grid: 64 grains drop where you tap and an avalanche spreads (the HUD grain total rises by 64).
3. Pick 1, 4, 16, 32, 64 or 128 in the quick bar to change the amount per tap.

### Production environment

Production is the Cloudflare Worker `granula` at `granula.alxevt.com`, deployed from `main`; staging is `granula-stage.alxevt.com`,
deployed from branch `staging`. Bindings: [project-contract.txt](docs/contracts/project-contract.txt) SECTION 05 DEPLOYMENT.
Game progress and language stay in the visitor's localStorage ([system.cue](docs/records/system.cue) GRN-DC-01, GRN-DC-02).

## 03. How To Change

Change agents start here and read in this order; every step points forward only.

1. gm BOOTSTRAP: @gm/AGENTS.md (gm INVARIANTS, then TERMINOLOGY).
2. The change contract [change-contract.txt](docs/contracts/change-contract.txt): authority, BRANCHES, BASELINES and REPOSITORY rules of every CHANGE.
3. The FILES of your ROLE:

| ROLE | FILES |
|---|---|
| PM | [agent-core.txt](docs/contracts/agent-core.txt), [project-contract.txt](docs/contracts/project-contract.txt) |
| ARCHITECT, DEV-LEAD | the PM FILES and [architect-and-dev-lead.txt](docs/contracts/architect-and-dev-lead.txt) |
| DEVELOPER, REVIEWER, AUDITOR, V&V | [agent-core.txt](docs/contracts/agent-core.txt) and the IMMUTABLE DIRECTIVE of the dispatch |

4. The FILES your DIRECTIVE or TASK names; [project.cue](docs/records/project.cue) fileBindings give each FILE's path, subject and template-ref.
   Load gm TEMPLATES and SCHEMAS as project-contract.txt SECTION 06 states.

Sources: `public/` and `wrangler.toml`. Requirements: [requirements.cue](docs/records/requirements.cue); tasks:
[project-tasks.txt](docs/plans/project-tasks.txt); plan: [project-plan.txt](docs/plans/project-plan.txt).

### Change Protocol

The change protocol [change.txt](docs/protocols/change.txt) (GRN-CHANGE-PROTOCOL): mode change PE1 to PE9, mode rollback PE10, PE5, PE7, PE8.
Entry: an OWNER INPUT in [owner-inputs.txt](docs/plans/owner-inputs.txt) (EG1). Exit: XG1, the OWNER's VALIDATION of the release; XG2 after a rollback.
Authority: change-contract.txt SECTION 02. gm revision: project-contract.txt SECTION 07.

### ACCEPTANCE Criteria

Every control has one criterion GRN-AC-NN in [acceptance.cue](docs/records/acceptance.cue), written as a FIXTURE INSTRUCTION:
inputs, action and pass predicate. Results: [checks.cue](docs/records/checks.cue); the OWNER's VALIDATION GRN-VAL-AC01:
[validations.cue](docs/records/validations.cue). Index: [product-acceptance.txt](docs/contracts/product-acceptance.txt).

### Change Environment

Branch from `main`; run the criteria as in section 02; vet `docs/records/` as change-contract.txt GRN-CC-10 states.
Change work alone does not make production ready: a release closes with the OWNER's VALIDATION.

#### Deployment procedure

A push to `staging` deploys <https://granula-stage.alxevt.com>; a merge into `main` deploys <https://granula.alxevt.com>.
Each push starts a Cloudflare Workers Builds run that reports to GitHub as check run `Workers Builds: <WORKER>`.
No manual `wrangler deploy` (GRN-CC-05). `B` below is the candidate's BRANCH, `C` its head commit; `gh` is the GitHub CLI.

1. Stage (change protocol PE6). This moves `staging` to a commit with the candidate's tree, without force (GRN-CC-04, GRN-CC-09):
   ```sh
   git fetch origin staging "$B"
   mapfile -t S < <(git commit-tree "$C^{tree}" -p origin/staging -p "$C" -m "Stage $C")
   git push origin "$S:refs/heads/staging"
   ```
2. Check the staging build, 1 to 2 minutes after the push. Expected: `Workers Builds: granula-staging` with conclusion `success`.
   ```sh
   gh api "repos/qobeat/granula.alxevt.com/commits/$S/check-runs" --jq '.check_runs[] | [.name, .status, .conclusion] | @tsv'
   ```
3. Verify staging: <https://granula-stage.alxevt.com/> answers 200 with the candidate page, and GRN-AC-02 passes there.
   Record the results in checks.cue and trace.json. A FAIL repeats step 1 if `staging` holds another tree, else returns to the BRANCH (PE4).
4. Release (PE7): the PULL REQUEST is merged into `main` (squash) as GRN-CC-02 states. Its merge commit `M` deploys production.
5. Check the production build (PE8, GRN-AC-08): the command of step 2 with `$M` in place of `$S`. Expected: `Workers Builds: granula`, `success`.
6. Verify production: run GRN-AC-07 at <https://granula.alxevt.com/>; record both results in checks.cue, the approval in lifecycle.cue, and trace.json.
   If the cloud container cannot reach the host, record NOT-RUN with its cause and ask the OWNER to open the page (HG2).
7. Close the release (PE9): the OWNER runs GRN-VAL-AC01 and the PO records it in validations.cue.

**Rollback (PE10).** On a FAIL in step 5 or 6, or a production defect, revert the release merge commit `M` on a BRANCH of `main`,
run its criteria (PE5), merge it through a PULL REQUEST (PE7), then repeat steps 5 and 6 for the revert's merge commit (PE8):
```sh
git fetch origin main && git switch -c "revert-$M" origin/main && git revert --no-edit "$M" && git push -u origin "revert-$M"
```
In an emergency, and only with OWNER APPROVAL (guardrail G2), roll the WORKER `granula` back in the Cloudflare dashboard
(Workers & Pages, granula, Deployments), or run `npx wrangler@4.123.0 rollback --name granula --message "<reason>"` with
`CLOUDFLARE_API_TOKEN` set in the environment, never on the command line (guardrail G1).
Merge the revert afterwards, or the next merge deploys the defect again (GRN-CC-11).

**Set up or recreate the Cloudflare RESOURCES** (WORKERS, Workers Builds triggers, repository connection, custom domains) only with
OWNER APPROVAL (guardrail G2), by the runbook `references/runbook.md` of the `anthropic-skills:cloudflare` skill, with the bindings of
project-contract.txt SECTION 05 DEPLOYMENT.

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

Manifest, file bindings and deployment: [project-contract.txt](docs/contracts/project-contract.txt),
records in [project.cue](docs/records/project.cue). Evidence: [trace.json](trace.json).
