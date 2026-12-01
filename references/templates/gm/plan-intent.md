PURPOSE
Represent the candidate-local prospective context of one already admitted transcript INTENT without creating another intake or task record.

SCOPE
One admitted INTENT within the selected candidate planning scope.

FILE MODEL
One PLAN_INTENT projection contains the eight inherited fields and points to original OWNER INPUT, canonical INTENT/requirements, durable WORK registry and WORKLOG. Repeated goal/criterion text is a read-only derivation at an exact source revision. Header metadata identifies this temporary planning file independently from immutable source INPUT bytes.

BASIS REFERENCES
STD-59193 — ГОСТ Р 59193—2020 (no adoption degree stated)
Управление конфигурацией. Основные положения
Application: Configuration identity, baselines, change control, status accounting and authority.
Source: GOST-R-59193-2020-ISO-10007.txt (STANDARD REGISTRY)
Quote: "Комплект утвержденной установленным порядком документации конфигурации".
Scope limit: REGISTRY text observed; publication/approval does not imply implementation ACCEPTANCE.

File-specific rationale: Preserve source identity and planning context while keeping durable meaning and actual history at their established owners.

PAT-CORRELATION — Correlation Identifier
Mechanism: Bind replies/results to their request and preserve stable parent IDs across distinct attempts.
Source: https://www.enterpriseintegrationpatterns.com/patterns/messaging/CorrelationIdentifier.html
Quote: "a unique identifier that indicates which request message this reply is for".
Limit: Identity scopes must be explicit. Correlation is not authorization, delivery proof or acceptance.

PAT-MATERIALIZED-VIEW — Materialized View
Mechanism: Build read-oriented views from canonical records with source revisions, selection and refresh rules.
Source: https://learn.microsoft.com/en-us/azure/architecture/patterns/materialized-view
Quote: "Generate prepopulated views over data in one or more data stores".
Limit: Views cannot become independent authorities or mutable copies of canonical status.

Observable fit:
- intent-id and source resolve the admitted INTENT and original INPUT.
- The projection names exact source revisions and preserves the original singular intended outcome/ISC.
- Closing temporary PLAN preserves canonical work, decisions and evidence.

SECTION DEFINITIONS
Section structure is defined by this template.
Fields below are canonical-field locators, not copied field meanings.

SECTION DEFAULTS
Required: MANDATORY
Canonical owner: One canonical field owner at the containing file/revision; prose sections reference the DATA and governing records without copying their authority.
Rules:
- Resolve the canonical record and exact source revision; do not invent a missing fact.
Check: Every applicable field and reference matches the canonical owner, actual scope and declared preparation/execution boundary.
Basis references: STD-59193, PAT-CORRELATION, PAT-MATERIALIZED-VIEW
Omit a default field in a section when that section uses the default. Keep Applies when only for OPTIONAL sections.

SECTION 01: FILE METADATA
Purpose: Identify the temporary planning file and its selected revision.
Schema: references/schemas/common.cue#FILE_METADATA
Cardinality: exactly 1

SECTION 02: PLAN INTENT
Purpose: Carry the original source, intended outcome, boundary, requirement/criterion and durable-work references.
Schema: references/schemas/plan-intent.cue#PLAN_INTENT
Cardinality: exactly 1
Rules:
- A candidate-local PLAN_INTENT is distinct from transcript INTENT; do not issue another REQUEST or INTENT to create this projection.
- When several admitted intents share a candidate, bind separate noncolliding projection paths. Never overwrite another active intent context at the fixed single-intent path.
- Reference existing durable WORK and WORKLOG carriers; actual execution belongs there.
FILE RULES
- Keep every source field and its original owner.
- Use the fixed INTENT.md path only where it identifies one selected admitted INTENT unambiguously.
- Resolve changed source revisions before reuse; preserve the prior planning projection at its recorded revision.
- Return new normative meaning to the original requirement/governance owner instead of changing the projection as if it were authority.
EXTERNAL RECORDS
PLAN_INTENT uses the eight source fields in one candidate-local INTENT.md projection. Its intent-id is the admitted transcript INTENT identity and its source resolves original OWNER INPUT. The original AIM/OUTCOME/ISC and normative criteria keep their canonical owners. For several admitted intents in one candidate, use explicitly bound noncolliding projection paths.
CHANGE_PACK and ADD_DECISION needed after a temporary plan closes remain recoverable outside that plan.
SOURCE BASIS
- CURRENT-EXTENSION-INPUT:2026-11-26
- https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/INTENT.md
- https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue
DEFINITION STATUS
This reusable template records its inherited source provenance. OWNER, SOURCE, NORMALIZATION and COMPLETION identify origins in the source pack; they do not issue instructions to the consumer. Instantiation requires the consumer's actual scope, sources and bindings.

