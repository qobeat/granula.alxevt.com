---
doc_type: normative
date: 2026-12-01
---
# AGENTS.md

GRN index for every AGENT (CLAUDE.md imports it): start from [gm AGENTS.md](https://github.com/qobeat/gm/blob/main/AGENTS.md), read the FILES of your ROLE row,
then the FILES your DIRECTIVE or WORK names.

## Load from gm

gm governance FILES are not copied here; load them from qobeat/gm at docs/contracts/project-contract.txt GEMS MODEL REFERENCE.
`@gm/<path>` names `<path>` in that REPOSITORY:

@gm/AGENTS.md
@gm/references/invariants.txt
@gm/references/terminology.txt
@gm/references/templates/
@gm/references/schemas/

## Roles

| ROLE | FILES read at start |
|---|---|
| PM | docs/contracts/agent-core.txt, docs/contracts/project-contract.txt |
| ARCHITECT, DEV-LEAD | the PM FILES and docs/contracts/architect-and-dev-lead.txt |
| DEVELOPER, REVIEWER, AUDITOR, V&V | docs/contracts/agent-core.txt and the IMMUTABLE DIRECTIVE of its dispatch |

## Guardrails

G1 Keep Cloudflare API tokens and other secrets out of REPOSITORY FILES, trace.json, EVIDENCE, CHAT-RESPONSES, DIRECTIVES and command lines; mask them.
G2 Change no Cloudflare RESOURCE (Worker, Workers Builds trigger, repo connection, custom domain, DNS record) without an OWNER REQUEST or APPROVAL for that EXECUTION.
RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-01, GRN-IN-02); SWEBOK:software-security; ISO/IEC 27001:2022 A.5.17, A.8.2; AZ-DESPAT:gatekeeper.
