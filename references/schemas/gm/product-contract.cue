// Schema for references/templates/product-contract.txt
package gmdefinitions

// NEED: State the operational deficiency motivating this project.
// Owner: product-contract.txt NEED section or its uniquely bound source.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
#NEED: close({
  // [M] Stable identity across revisions.
  "need-id": #ID
  // [M] Actual controlled record revision.
  "revision": #Text
  // [M] Owning PROJECT.
  "project-id": #ID
  // [M] No requirement parent for this root.
  "parent-id": null
  // [M] Own objective ID when it has children; null for NEED or childless root.
  "root-goal-id": null
  // [M] One for roots; parent tier plus one for a requirement.
  "tier-level": 1
  // [M] Actual successor or null; required non-null in SUPERSEDED.
  "superseded-by": #Ref | null
  // [M] Baseline with qualifying verification evidence for this revision, or null.
  "verified-in-baseline": #Ref | null
  // [M] Baseline with qualifying intended-use acceptance after verification, or null.
  "validated-in-baseline": #Ref | null
  // [M] Recorded state of this normative statement revision under the four-value artifact applicability profile; not requirement execution progress.
  "lifecycle-state": #ArtifactLifecycleState
  // [M] Member of the actual project-defined closed ENUM_DEFINITION selected once by the governing manifest CRITICALITY_DOMAIN binding. The text type constrains lexical presence only; it does not permit undeclared classifications or supply a default.
  "criticality": #Text
  // [M] Classification of this record, independent of hierarchy depth.
  "root-type": "NEED"
  // [M] Component-local or cross-cutting responsibility.
  "scope-type": #ScopeType
  // [M] Actual deficiency, directional objective, or independently verifiable obligation in Planguage.
  "statement": #Text
  // [M] Environment, inputs, action, expected result and evidence needed to establish conformance.
  "verification-directive": #Text
  // [M] Key intended-use VALIDATION checks: conditions, cases, observable acceptance and evidence; full criteria live in product-acceptance; no invented quantitative target.
  "validation-directive": #Text
  // [M] Exact allocated root obligation, or null for NEED and childless roots; a scoped quotation, not a second editable obligation.
  "root-goal-part": null
  // [M] Causal contribution to NEED/OBJECTIVE and authority for derived obligations.
  "goal-rationale": #Text
  // [M] Responsibility allocation consistent with scope-type or req-type.
  "component-name": #Text
  // [M] Latest canonical LIFECYCLE_RECORD for this subject revision, including any actual refusal; its recorded-state agrees with lifecycle-state.
  "lifecycle-record-ref": #Ref
})
// Semantic rule: Use exactly one root NEED per PROJECT.
// Semantic rule: Set parent-id/root-goal-id/root-goal-part to null and tier-level to one.
// Semantic rule: Describe the deficiency without prescribing an accidental implementation.
// Semantic rule: Apply PROPOSED, APPROVED, SUPERSEDED and CANCELED as an explicit artifact-profile normalization. This applicability profile is not claimed as recovered historical approval of a draft proposal.
// Semantic rule: The lifecycle-state field is the current state owner; its linked immutable lifecycle history supplies the actual decision, authority and recording evidence.
// Semantic rule: Use the actor actually authorized for this normative subject; do not extend another record type or project authority policy without a governing source.
// Semantic rule: Require an actual non-null successor only in SUPERSEDED; keep superseded-by null in other states, including CANCELED.
// Semantic rule: Preserve approved statement meaning through file reorganization and retain prior revision evidence when the statement changes.
// Semantic rule: Resolve criticality against the actual project CRITICALITY_DOMAIN binding and its declared closed ENUM_DEFINITION before making a new classification. Preserve authorized classifications; infer no domain from isolated instances and invent no default.

// OBJECTIVE: State one directional project goal addressing the NEED.
// Owner: product-contract.txt OBJECTIVE index and uniquely bound objective record.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue

// OBJECTIVE: State one directional project goal addressing the NEED.
// Owner: product-contract.txt OBJECTIVE index and uniquely bound objective record.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
#OBJECTIVE: close({
  // [M] Stable identity across revisions.
  "objective-id": #ID
  // [M] Actual controlled record revision.
  "revision": #Text
  // [M] Owning PROJECT.
  "project-id": #ID
  // [M] No requirement parent for this root.
  "parent-id": null
  // [M] Own objective ID when it has children; null for NEED or childless root.
  "root-goal-id": #Ref | null
  // [M] One for roots; parent tier plus one for a requirement.
  "tier-level": 1
  // [M] Actual successor or null; required non-null in SUPERSEDED.
  "superseded-by": #Ref | null
  // [M] Baseline with qualifying verification evidence for this revision, or null.
  "verified-in-baseline": #Ref | null
  // [M] Baseline with qualifying intended-use acceptance after verification, or null.
  "validated-in-baseline": #Ref | null
  // [M] Recorded state of this normative statement revision under the four-value artifact applicability profile; not requirement execution progress.
  "lifecycle-state": #ArtifactLifecycleState
  // [M] Member of the actual project-defined closed ENUM_DEFINITION selected once by the governing manifest CRITICALITY_DOMAIN binding. The text type constrains lexical presence only; it does not permit undeclared classifications or supply a default.
  "criticality": #Text
  // [M] Classification of this record, independent of hierarchy depth.
  "root-type": "OBJECTIVE"
  // [M] Component-local or cross-cutting responsibility.
  "scope-type": #ScopeType
  // [M] Actual deficiency, directional objective, or independently verifiable obligation in Planguage.
  "statement": #Text
  // [M] Environment, inputs, action, expected result and evidence needed to establish conformance.
  "verification-directive": #Text
  // [M] Key intended-use VALIDATION checks: conditions, cases, observable acceptance and evidence; full criteria live in product-acceptance; no invented quantitative target.
  "validation-directive": #Text
  // [M] Exact allocated root obligation, or null for NEED and childless roots; a scoped quotation, not a second editable obligation.
  "root-goal-part": #Text | null
  // [M] Causal contribution to NEED/OBJECTIVE and authority for derived obligations.
  "goal-rationale": #Text
  // [M] Responsibility allocation consistent with scope-type or req-type.
  "component-name": #Text
  // [M] Latest canonical LIFECYCLE_RECORD for this subject revision, including any actual refusal; its recorded-state agrees with lifecycle-state.
  "lifecycle-record-ref": #Ref
})
// Semantic rule: Trace the objective to NEED in goal-rationale.
// Semantic rule: Keep key measurable success and intended-use checks in the validation-directive; keep full criteria in product-acceptance.
// Semantic rule: Set root-goal-id to self only when children exist; require complete allocation of the root obligations.
// Semantic rule: Apply PROPOSED, APPROVED, SUPERSEDED and CANCELED as an explicit artifact-profile normalization. This applicability profile is not claimed as recovered historical approval of a draft proposal.
// Semantic rule: The lifecycle-state field is the current state owner; its linked immutable lifecycle history supplies the actual decision, authority and recording evidence.
// Semantic rule: Use the actor actually authorized for this normative subject; do not extend another record type or project authority policy without a governing source.
// Semantic rule: Require an actual non-null successor only in SUPERSEDED; keep superseded-by null in other states, including CANCELED.
// Semantic rule: Preserve approved statement meaning through file reorganization and retain prior revision evidence when the statement changes.
// Semantic rule: Resolve criticality against the actual project CRITICALITY_DOMAIN binding and its declared closed ENUM_DEFINITION before making a new classification. Preserve authorized classifications; infer no domain from isolated instances and invent no default.

// REQUIREMENT: State one necessary, independently verifiable product or system obligation.
// Owner: product-contract.txt REQUIREMENT index and exactly one bound requirement file.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26

// PRODUCT_CAPABILITY: Identify a product capability exposed through its surface to target actors for a specified outcome under conditions.
// Owner: product-contract.txt capability index and one canonical capability record.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/capability-acceptance.cue
#PRODUCT_CAPABILITY: close({
  // [M] Canonical capability identity: lowercase ASCII alphanumeric segments separated by one hyphen, without leading, trailing or adjacent hyphens.
  "capability-id": #ID
  // [M] Owning project.
  "project-id": #ID
  // [M] Primary contributing objective.
  "objective-id": #Ref
  // [M] Actors who receive the outcome.
  "target-actors": [#Text, ...#Text]
  // [M] Caller-facing interface through which the capability is exposed.
  "surface": #Text
  // [M] Specific actor outcome.
  "intended-outcome": #Text
  // [M] Conditions under which that outcome is promised.
  "conditions": #Text
  // [M] Requirements realizing the capability.
  "requirement-refs": [#Ref, ...#Ref]
  // [M] Design/spec/implementation references; may be empty only before realization exists, with the gap visible.
  "realization-refs": [...#Ref]
})
// Semantic rule: Do not infer capability acceptance from a listed implementation link.
// Semantic rule: Normalize an empty planned realization to an explicit empty list, not a fabricated reference.
// Semantic rule: Preserve the source lowercase alphanumeric single-hyphen segment convention for capability-id; do not silently broaden it to arbitrary nonempty text.

// ACCEPTANCE: Record a positive authorized decision for one identified candidate and scope.
// Owner: A manifest-bound canonical decision record outside the frozen candidate; product-acceptance.txt indexes its reference.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/capability-acceptance.cue

// PROJECT: Bind one project identity and current/stable/target product versions.
// Owner: product-contract.txt PROJECT section; manifest references it.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
#PROJECT: close({
  // [M] Canonical PROJECT identifier.
  "project-id": #ID
  // [M] Current declared product version; a pre-release marker is not released evidence.
  "current": #Text
  // [M] Last accepted stable version; empty if none exists.
  "stable": string
  // [M] Intended next product version.
  "target": #Text
  // [M] Owning repository.
  "repo": #Ref
  // [M] Canonical normative project path.
  "path": #Ref
  // [M] Readable project name.
  "name": #Text
})
// Semantic rule: Resolve operational binding paths through manifest.txt; do not create a second authoritative PROJECT record.

// NEED: State the operational deficiency motivating this project.
// Owner: product-contract.txt NEED section or its uniquely bound source.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue

// REQUIREMENT: State one necessary, independently verifiable product or system obligation.
// Owner: product-contract.txt REQUIREMENT index and exactly one bound requirement file.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26
#REQUIREMENT: close({
  // [M] Stable identity across revisions.
  "requirement-id": #ID
  // [M] Stable readable requirement slug unique in the project: lowercase ASCII alphanumeric segments separated by one hyphen, without leading, trailing or adjacent hyphens.
  "slug": #ID
  // [M] Actual controlled record revision.
  "revision": #Text
  // [M] Owning PROJECT.
  "project-id": #ID
  // [M] Exactly one immediate primary parent; no cycles.
  "parent-id": #Ref
  // [M] Root OBJECTIVE resolved through the complete parent chain.
  "root-goal-id": #Ref
  // [M] One for roots; parent tier plus one for a requirement.
  "tier-level": int & >=2
  // [M] Canonical actual successor at a pinned revision, non-null only in SUPERSEDED; null otherwise, including CANCELED.
  "superseded-by": #Ref | null
  // [C] Baseline with qualifying verification evidence for this revision, or null. Condition: VERIFIED or VALIDATED, requiring a non-null qualifying baseline; retain established evidence on SUPERSEDED/CANCELED. May appear earlier as null or with actual qualifying current-revision evidence awaiting a lifecycle decision.
  "verified-in-baseline"?: #Ref | null
  // [C] Baseline with qualifying intended-use acceptance after verification, or null. Condition: VALIDATED, requiring a non-null qualifying baseline; retain established evidence on SUPERSEDED/CANCELED. May appear earlier as null or with actual qualifying current-revision evidence awaiting a lifecycle decision.
  "validated-in-baseline"?: #Ref | null
  // [M] Current canonical REQUIREMENT state written by its actually authorized lifecycle writer; it agrees with the linked lifecycle entry and is never inferred from work status.
  "lifecycle-state": #LifecycleState
  // [M] Member of the actual project-defined closed ENUM_DEFINITION selected once by the governing manifest CRITICALITY_DOMAIN binding. The text type constrains lexical presence only; it does not permit undeclared classifications or supply a default.
  "criticality": #Text
  // [M] Classification of this record, independent of hierarchy depth.
  "root-type": #RequirementRoot
  // [M] Component-local or cross-cutting responsibility.
  "req-type": #ScopeType
  // [M] Canonical independently verifiable Planguage obligation of the formal REQUIREMENT. Preserve actual source meaning and approved wording across representations; earlier unformalized intake stays in INPUT, REQUEST and INTENT.
  "statement": #Text
  // [M] Environment, inputs, action, expected result and evidence needed to establish conformance.
  "verification-directive": #Text
  // [M] Key intended-use VALIDATION checks: conditions, cases, observable acceptance and evidence; full criteria live in product-acceptance; no invented quantitative target.
  "validation-directive": #Text
  // [M] Exact nonempty allocated root obligation for this requirement; preserve source qualifications, ordering and authorized targets.
  "root-goal-part": #Text
  // [M] Causal contribution to NEED/OBJECTIVE and authority for derived obligations.
  "goal-rationale": #Text
  // [M] Responsibility allocation consistent with scope-type or req-type.
  "component-name": #Text
  // [M] Applicable STANDARD_USE reference or explicit list resolving such records.
  "iso": #Ref
  // [M] Concrete applicable obligation and rationale; no unsupported conformity claim.
  "iso-rationale": #Text
  // [C] Applicable PATTERN_USE reference. Condition: root-type is SYSTEM; may also be present for PRODUCT when a concrete applicable pattern is adopted
  "design-pattern"?: #Ref
  // [C] Mechanism, trade-offs, allocation and relevant alternative. Condition: design-pattern is present; omit when design-pattern is absent
  "design-pattern-rationale"?: #Text
  // [M] Latest canonical LIFECYCLE_RECORD for this requirement identity/revision; preserve the actual authorized write, requested decision and any recorded refusal.
  "lifecycle-record-ref": #Ref
  // [C] Read-only reverse index of canonical DESIGN_ALLOCATION edges assigning this requirement to the bound design, component specification or governed artifact at the declared revision. Condition: At least one actual canonical DESIGN_ALLOCATION edge applies to this requirement revision; omit when no such edge exists
  "allocation-refs"?: [#Ref, ...#Ref]
})
// Semantic rule: Resolve exactly one primary parent and root objective for every formal REQUIREMENT. Allow additional contribution references without adding a second primary parent.
// Semantic rule: Keep PRODUCT/SYSTEM and COMPONENT/CROSSCUTTING independent.
// Semantic rule: Do not put new obligations only in rationale, implementation directives or ADD.
// Semantic rule: Keep canonical statement once; references and exact allocation quotations cannot be edited as competing requirements.
// Semantic rule: Begin formal REQUIREMENT records at PROPOSED with the complete mandatory inherited field contract. Preserve earlier source intake in INPUT, REQUEST and INTENT instead of inventing unknown hierarchy, types, targets or directives.
// Semantic rule: Retain mandatory specification fields and actual established evidence on SUPERSEDED or CANCELED. Do not fabricate verification, validation or implementation to populate an exit state.
// Semantic rule: Only the writer actually authorized by the governing project source records lifecycle-state. Resolve the actual deciding actor and authority for every decision; PO is used only where actually bound by that source.
// Semantic rule: For PROPOSED retain the actual proposal source and governed revision. For APPROVED retain actual authorized approval and any independent reviewer sign-off required by the governing workflow.
// Semantic rule: Record implementation through the actual ADD, published changes, WORK and pinned-candidate evidence; it is a fact, not an extra lifecycle value or a universal DEVELOPER role grant.
// Semantic rule: For VERIFIED retain the authorized verification decision, actual conformance PASS evidence and verified-in-baseline for this revision. For VALIDATED retain the authorized intended-use decision, actual validation acceptance and validated-in-baseline after verification.
// Semantic rule: For SUPERSEDED retain the actual authorized decision and different pinned successor; require an acyclic successor chain. For CANCELED retain the actual authorized cancellation decision and recording evidence; superseded-by remains null.
// Semantic rule: The mutable lifecycle-state remains owned by REQUIREMENT. LIFECYCLE_RECORD is immutable history, not a second independently editable state store; current state agrees with its latest linked entry.
// Semantic rule: A recorded refusal preserves the previous state and its actual decision provenance. Do not infer cancellation, approval or authority to override the governing writer from the request alone.
// Semantic rule: Imported actual lifecycle evidence may establish the current recorded state without fabricating intermediate historical transitions or times.
// Semantic rule: Changing file paths or rendering the unchanged statement in Planguage/CUE does not revoke its approval. Semantic change creates a controlled revision and retains prior evidence without transferring its applicability automatically.
// Semantic rule: Keep root-goal-part an exact read-only allocation quotation. DESIGN_ALLOCATION owns allocation edges and allocation-refs is derived only from actual applicable edges.
// Semantic rule: Use lowercase ASCII alphanumeric segments separated by single hyphens for slug; requirement-id remains the distinct stable opaque identity.
// Semantic rule: Omit design-pattern-rationale when no design-pattern is present.
// Semantic rule: Resolve criticality against the actual project CRITICALITY_DOMAIN binding and its declared closed ENUM_DEFINITION before making a new classification. Preserve authorized classifications; infer no domain from isolated instances and invent no default.

// LIFECYCLE_RECORD: Preserve one actual lifecycle decision request and its recorded effect or refusal for one exact subject revision.
// Owner: One project-manifest-bound external lifecycle evidence carrier, typically a worklog or record-carrier section; contract and acceptance indexes contain references only. Keep history outside any frozen candidate whose state is being assessed.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PRODUCT_CONTRACT_RECORD: #FILE_METADATA | #PROJECT | #NEED | #OBJECTIVE | #RECORD_INDEX_ENTRY | #REQUIREMENT | #PRODUCT_CAPABILITY
