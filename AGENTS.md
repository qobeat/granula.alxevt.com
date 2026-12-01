---
doc_type: normative
date: 2026-12-01
---
# AGENTS.md

Entry for every AGENT in qobeat/granula.alxevt.com; CLAUDE.md imports this FILE. Go on in one direction only:
- To change a REPOSITORY FILE: [README.md](README.md) section 03 How To Change.
- To run the PRODUCT or its checks without changing a REPOSITORY FILE: [README.md](README.md) section 02 How To Run.
No FILE reached from those sections sends you back here or to README.md.

## Authority

In order: OWNER INPUTS (docs/plans/owner-inputs.txt); @gm/references/invariants.txt; the guardrails below;
docs/contracts/project-contract.txt; docs/contracts/agent-core.txt.
`@gm/<path>` names `<path>` in qobeat/gm at the GEMS MODEL REFERENCE of docs/contracts/project-contract.txt.
Load it from there and only when a step names it; never copy it into this REPOSITORY (OWNER GRN-IN-05).

## Guardrails

G1 Keep Cloudflare API tokens and other secrets out of REPOSITORY FILES, trace.json, EVIDENCE, CHAT-RESPONSES, DIRECTIVES and command lines; mask them.
G2 Change no Cloudflare RESOURCE (Worker, Workers Builds trigger, repo connection, custom domain, DNS record) without an OWNER REQUEST or APPROVAL for that EXECUTION.
RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-01, GRN-IN-02, GRN-IN-23); SWEBOK:software-security; ISO/IEC 27001:2022 A.5.17, A.8.2; AZ-DESPAT:gatekeeper.
