// Schema for references/templates/system-contract.txt
package gmdefinitions

// ADR: Preserve one architecturally significant decision, its context, rationale, consequences, canonical lifecycle and supersession history.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. ADR practice: https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions; Specification pattern: https://martinfowler.com/apsupp/spec.pdf; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26
#ADR: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] Short descriptive title identifying the single architectural decision.
  "title": #Text
  // [M] SYSTEM_DESIGN or other exact design scope affected by the decision.
  "scope-ref": #Ref
  // [M] Current canonical ADR state using the shared four-value artifact projection, independent of implementation, positive product acceptance and readiness.
  "lifecycle-state": #ArtifactLifecycleState
  // [M] Relevant facts, concerns, constraints and forces in tension at the time of the decision.
  "context": #Text
  // [M] One explicit design choice proposed or accepted in response to the context.
  "decision": #Text
  // [M] Why this choice addresses the context and applicable requirements; identify the basis for selecting it.
  "rationale": #Text
  // [O] Material alternative choices considered, with sufficient explanation to interpret the selected choice.
  "alternatives"?: [...#Text]
  // [M] Beneficial consequences; an empty list explicitly means none identified.
  "positive-consequences": [...#Text]
  // [M] Adverse consequences and costs; an empty list explicitly means none identified.
  "negative-consequences": [...#Text]
  // [M] Other material resulting conditions; an empty list explicitly means none identified.
  "neutral-consequences": [...#Text]
  // [M] Canonical requirements affected by this decision; an empty list requires the decision's contextual basis to be explicit.
  "requirement-refs": [...#Ref]
  // [O] Affected COMPONENT records.
  "component-refs"?: [...#Ref]
  // [O] Affected INTERFACE records.
  "interface-refs"?: [...#Ref]
  // [C] Actual original decision time when known; never substitute retrieval or report time. Condition: The original time of the state-establishing decision is evidenced; read-only projection from its lifecycle entry/source
  "decided-at"?: #Time
  // [C] Read-only reference to the actual state-establishing decision actor in lifecycle history; follow past unchanged/refused requests instead of treating the refuser as the original approver. Condition: lifecycle-state is APPROVED, SUPERSEDED or CANCELED; read-only projection of the actual state-establishing lifecycle entry
  "decided-by"?: #Ref
  // [C] Read-only reference to the actual source proving the state-establishing decision and its scope; resolve the canonical lifecycle entry. Condition: lifecycle-state is APPROVED, SUPERSEDED or CANCELED; read-only projection of the actual state-establishing lifecycle entry
  "decision-evidence-ref"?: #Ref
  // [O] Read-only reverse index of older ADR revisions whose canonical superseded-by resolves to this ADR revision in the applicable design scope.
  "supersedes-refs"?: [...#Ref]
  // [C] Canonical actual replacement ADR at its pinned revision; the prior record remains preserved, and lifecycle history snapshots this edge without becoming another editable owner. Condition: lifecycle-state is SUPERSEDED; omit otherwise
  "superseded-by"?: #Ref
  // [C] Read-only projection of the explicit authorized cancellation reason when the actual source describes deprecation; no automatic mapping from an old label. Condition: An actual CANCELED decision expressly identifies deprecation as its reason; omit otherwise
  "deprecation-reason"?: #Text
  // [O] Implementation artifacts influenced by the decision; absence or presence does not alter decision status.
  "implementation-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
  // [C] Read-only explanation from the lifecycle reason/source of unavailable original decision time; retain actual decision evidence. Condition: lifecycle-state is APPROVED, SUPERSEDED or CANCELED and the original state-establishing decision time is unavailable
  "decision-time-note"?: #Text
  // [M] Latest canonical LIFECYCLE_RECORD for this ADR revision; it supplies actual decision, authority and recording history, including refusals.
  "lifecycle-record-ref": #Ref
})
// Semantic rule: Use one decision per ADR; reuse the identity across revisions of that decision and issue a new ADR for a replacement decision.
// Semantic rule: Use the canonical artifact projection PROPOSED, APPROVED, SUPERSEDED and CANCELED. Nygard supplies context/decision/consequences practice, not an overriding project lifecycle.
// Semantic rule: APPROVED requires actual decision authority and evidence; it does not establish implemented or accepted product behaviour.
// Semantic rule: A refused approval leaves the prior lifecycle state unchanged and records the refusal; it does not imply cancellation.
// Semantic rule: SUPERSEDED names a different actual replacement, remains discoverable and has an acyclic successor chain.
// Semantic rule: Derive supersedes-refs only from actual canonical superseded-by edges with matching scope and exact subject/successor revisions; a proposed replacement is not an actual supersession.
// Semantic rule: CANCELED requires the actual governing cancellation authority and recorded evidence. An old deprecation label or a failed review does not automatically supply that decision.
// Semantic rule: Retain context, decision, rationale and consequences when lifecycle changes; preserve the earlier explanation and revision history.
// Semantic rule: ADR owns its current lifecycle-state; LIFECYCLE_RECORD preserves immutable history. decided-by, decided-at, decision-evidence-ref and explanatory reason fields are read-only projections of the state-establishing entry, following history past later refusals.
// Semantic rule: Preserve original decision time only when known; otherwise retain the source and missing-time reason without substituting retrieval time.
// Semantic rule: Resolve actual document decision and recording authority; another record type or an unconfirmed proposal does not automatically govern ADR.

// COMPONENT: Identify one component, its responsibility, composition boundary, specifications and interface relationships.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Separated Interface: https://martinfowler.com/eaaCatalog/separatedInterface.html

// DESIGN_ALLOCATION: Own one traceable allocation relation from a canonical REQUIREMENT to a design record or governed artifact.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt.
#DESIGN_ALLOCATION: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] The canonical REQUIREMENT being allocated; its statement and state remain owned by its requirement record.
  "requirement-ref": #Ref
  // [M] The exact design/component specification/interface/data contract/model/artifact receiving this allocation.
  "target-ref": #Ref
  // [C] Known document role of a document target; omit for implementation artifacts outside this role set. Condition: The target is a document with a declared DocumentType role
  "target-file-type"?: #DocumentType
  // [M] What the target is responsible for contributing toward the requirement and the boundary of that contribution.
  "contribution": #Text
  // [M] Why this allocation is appropriate under the selected design and applicable constraints.
  "rationale": #Text
  // [M] Canonical requirement/acceptance/check criteria relevant to the contribution, without duplicated criterion statements.
  "criterion-refs": [#Ref, ...#Ref]
  // [O] Declared checks verifying the allocation's intended contribution.
  "verification-case-refs"?: [...#Ref]
  // [O] Observed evidence for this allocation and target revision; a trace link itself is not satisfaction evidence.
  "evidence-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: One record owns one requirement-to-target edge; several edges may allocate one requirement to multiple collaborating targets.
// Semantic rule: Do not equate allocation with implementation, verification, validation or acceptance.
// Semantic rule: Reverse indexes in COMPONENT_SPEC and other files are derived from these canonical allocation edges.
// Semantic rule: Every allocated target and criterion reference resolves within the declared scope and revision.
// Semantic rule: Avoid duplicate allocation edges for the same requirement/target/revision unless the contribution is explicitly distinct and identified.

// ARCHETYPE_BINDING: Bind one system/design scope to its selected top-level DESIGN-PATTERN and make the selection and applicability explicit.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Parent-provided canonical definition: SYSTEM-ARCHETYPE = top-level selected DESIGN-PATTERN. Owner task permits normalized completion

// SYSTEM_DESIGN: Describe the controlled structural and behavioural design of one system/product scope and resolve its components, models, allocations and decisions.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt.
#SYSTEM_DESIGN: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] The PRODUCT or SYSTEM scope whose design is described; this is not a project-management scope.
  "scope-ref": #Ref
  // [M] The engineering purpose and intended design outcome addressed by this description.
  "purpose": #Text
  // [M] Concise introduction to how the design is organized; references carry detailed requirements, models and decisions.
  "design-summary": #Text
  // [M] Canonical product/model definitions expressing the applicable architecture views and behaviour.
  "model-refs": [#Ref, ...#Ref]
  // [C] The ARCHETYPE_BINDING for the selected top-level DESIGN-PATTERN. Condition: A top-level pattern has been selected for this scope and design revision.
  "archetype-ref"?: #Ref
  // [M] Read-only reverse index of COMPONENT records whose canonical design-ref selects this SYSTEM_DESIGN at the declared revision/baseline.
  "component-refs": [#Ref, ...#Ref]
  // [O] Read index of relevant INTERFACE records; interfaces own their own contracts.
  "interface-refs"?: [...#Ref]
  // [O] Read index of DATA_CONTRACT records material to whole-system interactions.
  "data-contract-refs"?: [...#Ref]
  // [M] DESIGN_ALLOCATION records linking authoritative requirements to the design and its parts.
  "allocation-refs": [#Ref, ...#Ref]
  // [O] Architecture decisions that establish, amend, deprecate or supersede design choices.
  "adr-refs"?: [...#Ref]
  // [O] Applicable canonical cross-cutting and model-local invariants.
  "invariant-refs"?: [...#Ref]
  // [O] Located implementation artifacts for this design; these references do not assert implementation completeness.
  "implementation-refs"?: [...#Ref]
  // [O] Design review or correspondence evidence for the stated record revision.
  "evidence-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: Preserve the agreed system-contract responsibility DESIGN + ADR; do not move canonical product requirements into this record.
// Semantic rule: Every component, interface, model and allocation reference resolves at the design's declared revision/baseline.
// Semantic rule: Keep one SYSTEM_DESIGN per defined design scope and revision; multiple views reference that design rather than creating competing design authority.
// Semantic rule: A declared design and an APPROVED requirement do not imply verified, validated or production-ready implementation.
// Semantic rule: If no top-level DESIGN-PATTERN has been selected, omit archetype-ref and identify the unresolved selection in the associated question/decision record; never invent an archetype category.
// Semantic rule: Derive component-refs from COMPONENT.design-ref for the selected design revision/baseline; do not edit the membership relation independently in both records.

// ADR: Preserve one architecturally significant decision, its context, rationale, consequences, canonical lifecycle and supersession history.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. ADR practice: https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions; Specification pattern: https://martinfowler.com/apsupp/spec.pdf; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#SYSTEM_CONTRACT_RECORD: #FILE_METADATA | #SCOPE_DESCRIPTION | #SYSTEM_DESIGN | #DESIGN_ALLOCATION | #ADR | #ARCHETYPE_BINDING | #RECORD_INDEX_ENTRY
