// Schema for references/templates/README.md
package gmdefinitions

// ACCEPTANCE_GUIDE: Explain how the reader assesses completion and intended use.
// Owner: README How To Change subsection ACCEPTANCE Criteria; CANONICAL criteria stay in their owners.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#ACCEPTANCE_GUIDE: close({
  // [M] Product/capability and candidate boundary.
  "scope": #Text
  // [M] Canonical criteria.
  "criteria-refs": [#Ref, ...#Ref]
  // [M] Current evidence and check results.
  "evidence-index-ref": #Ref
  // [M] Acceptance procedure and authorized decision maker.
  "decision-ref": #Ref
  // [M] Dated summary with source; no duplicate writable acceptance state.
  "status-summary": #Text
})

// ARCHITECTURE_SUMMARY: Orient readers to the system before detailed design.
// Owner: README Architecture; DESIGN and MODEL own detailed facts. Archetype, Principles, System Components, Data Contracts / Schemas, System Contract and Project Contract are Architecture subsections.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#ARCHITECTURE_SUMMARY: close({
  // [M] High-level product structure and boundaries.
  "overview": #Text
  // [M] Whole-product model.
  "model-ref": #Ref
  // [C] The applicable canonical detailed design; do not manufacture a system-contract solely to populate the README. Condition: A canonical detailed system design exists for the described scope.
  "design-ref"?: #Ref
  // [M] Actual component specifications.
  "component-refs": [...#Ref]
  // [M] Concrete source entrypoints corresponding to the described architecture.
  "implementation-refs": [...#Ref]
  // [O] Maintained diagram with the same canonical source.
  "diagram-ref"?: #Ref
  // [C] Sourced explanation distinguishing a design that is not applicable from a required design that has not yet been defined; the latter remains an explicit unfinished obligation. Condition: No canonical detailed system design exists for the described scope.
  "design-absence-explanation"?: #Text
  // [C] Exact scope, applicability, governing instruction or existing work record supporting the stated design absence. Condition: No canonical detailed system design exists for the described scope.
  "design-absence-source-ref"?: #Ref
})
// Semantic rule: Retain the Architecture heading and a truthful overview even when no detailed system design is instantiated.
// Semantic rule: When design-ref is absent, provide the sourced applicability explanation; absence of a required design does not establish completion, conformance or readiness.
// Semantic rule: Do not introduce a competing design owner in README; resolve any defined detail through its canonical design reference.
// Semantic rule: Architecture subsections keep their own record types; they do not duplicate Architecture overview ownership.

// PRINCIPLE: Explain an adopted design or governance principle and its actual consequence.
// Owner: README Architecture subsection Principles as references; invariant or DESIGN owns normative force.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26

// CHANGE_GUIDE: Explain how a scoped change reaches an accepted delivery.
// Owner: README How To Change.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#CHANGE_GUIDE: close({
  // [M] Canonical editable source and governing revision.
  "starting-source": #Ref
  // [M] Where the changed obligation belongs.
  "requirement-location": #Ref
  // [M] Relevant DESIGN/COMPONENT SPEC sources.
  "design-and-spec-refs": [...#Ref]
  // [M] Canonical project-tasks registry.
  "task-registry-ref": #Ref
  // [M] Durable plan and candidate work location.
  "build-plan-ref": #Ref
  // [M] Required checks appropriate to this product.
  "verification-ref": #Ref
  // [M] Actual acceptance criteria and decision authority.
  "acceptance-ref": #Ref
  // [M] Publication/release procedure already authorized for this scope.
  "delivery-ref": #Ref
})

// ACCEPTANCE_GUIDE: Explain how the reader assesses completion and intended use.
// Owner: README How To Change subsection ACCEPTANCE Criteria; CANONICAL criteria stay in their owners.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26

// ENVIRONMENT_PROFILE: Describe the actual target operating environment and binding.
// Owner: README How To Run subsection Production environment; README How To Change subsection Change Environment; or one canonical environment record.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#ENVIRONMENT_PROFILE: close({
  // [M] Environment identity.
  "environment-id": #ID
  // [M] Who uses it and for what outcome.
  "purpose": #Text
  // [M] Actual service, app, published document or package locations.
  "entrypoints": [...#Ref]
  // [M] Known runtimes and relevant versions; empty for a non-executable product with explanation.
  "runtime-versions": [...#Text]
  // [M] Canonical configuration and access reference.
  "configuration-ref": #Ref
  // [M] Canonical operational data ownership and location.
  "data-and-state": #Text
  // [O] Actual active accepted revision, when one exists.
  "release-ref"?: #Ref
  // [M] Read-only display of the canonical ACCEPTANCE_INDEX for the matched candidate/contract/scope, or NOT-ASSESSED when no assessment exists.
  "readiness": #ReadinessState
  // [M] Relevant constraints, recovery and support ownership.
  "operating-notes": #Text
  // [C] Canonical acceptance/readiness index row supplying this display. Condition: readiness is not NOT-ASSESSED
  "readiness-ref"?: #Ref
  // [C] Exact candidate revision matching the readiness index. Condition: readiness is not NOT-ASSESSED
  "candidate-ref"?: #Ref
  // [C] Exact governing contract revision matching the readiness index. Condition: readiness is not NOT-ASSESSED
  "contract-ref"?: #Ref
})
// Semantic rule: Readiness and deployment are distinct: a qualifying candidate may be READY before release, but that value does not establish an active production deployment or an observed release. Display an active release only from actual release evidence.
// Semantic rule: Populate READY only by a current matching canonical readiness row satisfying all acceptance rules.
// Semantic rule: With no matching assessment, display NOT-ASSESSED and explain the target environment without inventing current production readiness.
// Semantic rule: Production environment profiles operating hosts; Change Environment profiles the edit/verify workspace and must not claim production readiness from change work alone.

// CHANGE_GUIDE: Explain how a scoped change reaches an accepted delivery.
// Owner: README How To Change.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// FAST_START: Provide the shortest complete path to the first meaningful product outcome.
// Owner: README How To Run subsection Fast Start.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#FAST_START: close({
  // [M] Reader and environment prerequisites.
  "starting-condition": #Text
  // [M] Minimal ordered steps, referencing How To Run where detail is needed.
  "steps": [#Text, ...#Text]
  // [M] A capability outcome the reader can observe.
  "expected-outcome": #Text
  // [M] One visible way to recognize success.
  "verification": #Text
  // [M] Complete run instructions and limitations.
  "detail-ref": #Ref
})

// ENVIRONMENT_PROFILE: Describe the actual target operating environment and binding.
// Owner: README How To Run subsection Production environment; README How To Change subsection Change Environment; or one canonical environment record.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26

// PRINCIPLE: Explain an adopted design or governance principle and its actual consequence.
// Owner: README Architecture subsection Principles as references; invariant or DESIGN owns normative force.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#PRINCIPLE: close({
  // [M] Stable designation.
  "principle-id": #ID
  // [M] Plain-language principle.
  "statement": #Text
  // [M] Why it matters in this scope.
  "rationale": #Text
  // [M] Canonical invariant, requirement or decision.
  "governing-ref": #Ref
  // [M] Concrete effect on a reader or implementer.
  "application": #Text
})

// SCHEMA_INDEX_ENTRY: Map a reader-visible data contract to its owner and consumers.
// Owner: README Architecture subsection Data Contracts / Schemas.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26

// PURPOSE_SUMMARY: Introduce the scope product for an educated reader.
// Owner: README Purpose; governing facts remain in PRODUCT CONTRACT.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER Purpose fields 2026-11-26
#PURPOSE_SUMMARY: close({
  // [M] Plain-language product introduction.
  "intro": #Text
  // [M] Nonempty list of World Of Taxonomy domains (categories and/or system nodes) that classify this product.
  "domain": [#Text, ...#Text]
  // [M] Top best-known competitors or substitute offerings for this product.
  "competitors": [#Text, ...#Text]
  // [M] User count and who the users are, including OWNER and AGENTS when they are users of this product.
  "users": #Text
  // [M] Market niche this product occupies.
  "market-niche": #Text
  // [M] Canonical NEED with a faithful reader summary.
  "need-ref": #Ref
  // [M] Canonical OBJECTIVES.
  "objective-refs": [#Ref, ...#Ref]
  // [M] Target-actor capabilities and their surfaces (PRODUCT-CAPABILITIES).
  "capability-refs": [#Ref, ...#Ref]
  // [M] Concrete difference from relevant alternatives; state when comparison has not been established.
  "differentiation": #Text
  // [M] Dated primary evidence for comparative claims; empty if no comparison is claimed.
  "comparison-sources": [...#Ref]
})
// Semantic rule: DOMAIN, COMPETITORS, USERS and PRODUCT-CAPABILITIES (capability-refs) are mandatory Purpose fields.
// Semantic rule: Each domain entry must resolve to a World Of Taxonomy category or system node (https://worldoftaxonomy.com/); do not use free-form advertising taxonomies here.
// Semantic rule: List competitors by known name without inventing superiority; keep comparison-sources empty unless dated primary evidence exists.
// Semantic rule: Do not copy complete requirement records into README.

// RUN_INSTRUCTION: Let the reader run or consume the actual scoped product.
// Owner: README How To Run; executable instructions remain in one bound source.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// RUN_INSTRUCTION: Let the reader run or consume the actual scoped product.
// Owner: README How To Run; executable instructions remain in one bound source.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#RUN_INSTRUCTION: close({
  // [M] Intended operator or consumer.
  "audience": #Text
  // [M] Actual tools, versions, permissions and required inputs.
  "prerequisites": [...#Text]
  // [M] Exact starting directory or non-filesystem entrypoint.
  "working-directory": #Text
  // [M] Ordered commands or interactions with literal parameters explained.
  "steps": [#Text, ...#Text]
  // [M] Canonical configuration instructions; never secret values.
  "configuration-refs": [...#Ref]
  // [M] Visible successful result.
  "expected-result": #Text
  // [M] How to stop or recover when the operation is stateful; state document-consumption behaviour when not executable.
  "stop-or-recovery": #Text
  // [M] Actual maintained run instructions or tested entrypoint.
  "source-refs": [#Ref, ...#Ref]
})

// FAST_START: Provide the shortest complete path to the first meaningful product outcome.
// Owner: README How To Run subsection Fast Start.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26

// SCHEMA_INDEX_ENTRY: Map a reader-visible data contract to its owner and consumers.
// Owner: README Architecture subsection Data Contracts / Schemas.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26; OWNER hierarchy 2026-11-26
#SCHEMA_INDEX_ENTRY: close({
  // [M] Canonical DATA_CONTRACT or record definition.
  "contract-ref": #Ref
  // [M] Actual schema file and definition.
  "schema-ref": #Ref
  // [M] Read-only references to known producers from the canonical contract or its authoritative binding at the cited revision; empty when no producer binding is established.
  "producer-refs": [...#Ref]
  // [M] Read-only references to known consumers and their compatibility boundary from the canonical contract or authoritative binding; empty when no consumer binding is established.
  "consumer-refs": [...#Ref]
  // [O] Clearly marked non-production example.
  "example-ref"?: #Ref
  // [M] Dated, sourced structural authoring/assessment note, including any currently unbound producer/consumer role; do not imply execution, validated syntax or release from an index entry.
  "status-note": #Text
})
// Semantic rule: contract-ref, schema-ref and displayed producer/consumer bindings resolve the same canonical contract and applicable revision. README cannot independently assign producers, consumers or writer authority.
// Semantic rule: An empty producer or consumer list is allowed when its canonical binding is not yet established; explain that absence in status-note instead of inventing an actor or omitting the declared schema.
// Semantic rule: Producer/consumer identity alone does not establish authorized writer assignment, execution, validation, acceptance or activation.
// Semantic rule: Change Protocol uses #DEFINITION_USE (PROTOCOL_USE alias) under How To Change; do not invent a second protocol owner in README.

// Allowed decoded records for this file role.
#README_RECORD: #FILE_METADATA | #PURPOSE_SUMMARY | #RUN_INSTRUCTION | #FAST_START | #ENVIRONMENT_PROFILE | #CHANGE_GUIDE | #PROTOCOL_USE | #ACCEPTANCE_GUIDE | #ARCHITECTURE_SUMMARY | #ARCHETYPE_BINDING | #PRINCIPLE | #RECORD_INDEX_ENTRY | #SCHEMA_INDEX_ENTRY
