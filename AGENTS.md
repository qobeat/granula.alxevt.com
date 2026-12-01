---
doc_type: normative
date: 2026-12-01
---
# AGENTS.md

Entry for every AGENT in qobeat/granula.alxevt.com. Go on in one direction only:
- To change a REPOSITORY FILE: [README.md](README.md) section 03 How To Change.
- To run the PRODUCT or its checks without changing a REPOSITORY FILE: [README.md](README.md) section 02 How To Run.
Back-links only as docs/contracts/project-model.txt GRN-PINV-03 allows.

## Authority

In order: OWNER INPUTS (docs/plans/owner-inputs.txt); @gm/references/invariants.txt; the guardrails below;
docs/contracts/project-contract.txt; docs/contracts/change-contract.txt;
docs/contracts/agent-core.txt.
`@gm/<path>` names `<path>` in qobeat/gm at the GEMS MODEL REFERENCE (docs/records/project.cue configurationValues).
Load it as docs/contracts/project-contract.txt SECTION 06 states; never copy it into this REPOSITORY.
RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-23 "any cycles, go back, loops between files in bootstrapping must be removed";
GRN-IN-05 "do not duplicate governance files from gm repo, load them via @"); SWEBOK:software-configuration-management;
ISO/IEC/IEEE 12207:2017; AZ-DESPAT:gateway-routing.

## Guardrails

G1 Keep Cloudflare API tokens and other secrets out of REPOSITORY FILES, trace.json, EVIDENCE, CHAT-RESPONSES, DIRECTIVES and command lines; mask them.
G2 Change no Cloudflare RESOURCE (Worker, Workers Builds trigger, repo connection, custom domain, DNS record) without an OWNER REQUEST or APPROVAL for that EXECUTION.
RATIONALE-BASIS: FEASIBLE, NECESSARY (OWNER GRN-IN-02 "use cloud flare admin mcp, same as you deployed gcm" grants Cloudflare access);
SWEBOK:software-security; ISO/IEC 27001:2022 A.5.17, A.8.2; AZ-DESPAT:gatekeeper.
