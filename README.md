---
doc_type: normative
date: 2026-12-01
---
<!-- FILE_METADATA
file-id: GRN-README
file-version: 0.0.1
project-id: GRN
file-purpose: Introduce Granula and guide readers to run, change and accept it.
file-type: README
normative-sources: [docs/contracts/project-contract.txt, docs/contracts/product-contract.txt]
-->
# Granula (`granula.alxevt.com`)

**Version:** 1.1.0 — palettes, measured-avalanche game layer and English UI; runtime acceptance on the HOSTNAME follows the staging run (docs/contracts/product-acceptance.txt).

## 01. Purpose

Granula is an interactive WebGL2 Abelian sandpile simulator served at <https://granula.alxevt.com>.
A visitor drops grains (quick amounts 1, 4, 16, 32, 64, 128), watches avalanches on a 512 × 512 grid, switches 4 topple rules,
5 procedural PBR palettes (Clay & Teal, Minerals, Monochrome, Neon, Kintsugi; tiers rise in lightness, three end in a non-white colour)
and 6 presets, and plays the game layer: avalanches measured as exact topple counts on the GPU, XP on a log scale, ranks, 6 missions,
8 badges, a procedural Web Audio synth and a 30-second single-grain Avalanche Blitz. The UI is in Russian or English (RU/EN switch, `?lang=`).

NEED, OBJECTIVES and REQUIREMENTS: [product-contract.txt](docs/contracts/product-contract.txt).
USERS: anonymous web visitors; 1 OWNER. No accounts, no analytics, no third-party requests.

## 02. How To Run

Locally, open `public/index.html` in a browser with WebGL2, or serve the folder:

```bash
npx wrangler@4.123.0 dev        # serves public/ with the same _headers as production
```

### Production environment

| Item | Value |
|---|---|
| Hosting | Cloudflare Worker `granula`, static assets from `public/` ([wrangler.toml](wrangler.toml)) |
| Deploy | Workers Builds trigger on push to `main`: `npx wrangler@4.123.0 deploy` |
| Domain | `granula.alxevt.com` — Workers custom domain in zone `alxevt.com` |
| Staging | Worker `granula-staging` (`[env.staging]`), deployed on push to branch `staging`, at <https://granula-stage.alxevt.com> |
| Headers | [public/_headers](public/_headers) (CSP, nosniff, HSTS, Permissions-Policy) |

Setup and rollback follow the Cloudflare deploy runbook named in [project-contract.txt](docs/contracts/project-contract.txt) DEPLOYMENT.

## 03. How To Change

1. Read [AGENTS.md](AGENTS.md) and [agent-core.txt](docs/contracts/agent-core.txt).
2. Change a fact at its owner: requirements in product-contract.txt, design and decisions in system-contract.txt, components in system-components.txt.
3. Branch from `main`, change `public/` or `wrangler.toml`, open a pull request; push the same commit to `staging` to try it at granula-stage.alxevt.com.
4. Merge into `main` deploys production automatically.

## 04. Acceptance Criteria

Criteria GRN-C01 to GRN-C07 and GRN-VAL-C01: [product-acceptance.txt](docs/contracts/product-acceptance.txt). Evidence: [trace.json](trace.json).

## 05. Repository map

| Path | Content |
|---|---|
| `public/` | The site: `index.html` (self-contained app), `404.html`, `robots.txt`, `_headers` |
| `wrangler.toml` | Worker name and static-assets binding |
| `AGENTS.md`, `CLAUDE.md` | Agent entry and guardrails |
| `docs/contracts/` | Project, product, acceptance and system contracts, models, terminology |
| `docs/plans/` | Plan, tasks, current tasks, works |
| `docs/records/` | CUE records: lifecycle, validations, governance additions |
| `@gm/…` | gm invariants, terminology, templates and schemas, loaded from `qobeat/gm` (not copied) |
| `trace.json` | Evidence trace |
