// Schema for references/templates/project-contract.txt
package gmdefinitions

// BASELINE: Identify a governed revision and its composition without implying approval.
// Owner: The project manifest or one bound baseline/candidate manifest.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#BASELINE: close({
  // [M] Stable identity of this baseline.
  "baseline-id": #ID
  // [M] Exact immutable source commit or comparable revision.
  "source-revision": #Text
  // [M] Revision governing admission and assessment, independent of candidate claims.
  "governing-revision": #Text
  // [M] Pinned constituent files and dependencies.
  "composition": [#Ref, ...#Ref]
  // [M] Covered product, build and environment.
  "scope": #Text
  // [M] Actual decisions, empty if none.
  "acceptance-refs": [...#Ref]
  // [O] Optional actual candidate lifecycle claim under the shared artifact applicability profile; absence means no lifecycle claim.
  "lifecycle-state"?: #ArtifactLifecycleState
  // [C] Latest external canonical LIFECYCLE_RECORD proving the actual candidate state and source authority. Condition: lifecycle-state is present; omit when no lifecycle claim is made
  "lifecycle-record-ref"?: #Ref
})
// Semantic rule: Claim candidate lifecycle only from actual evidence using PROPOSED, APPROVED, SUPERSEDED or CANCELED; do not invent a state for an unassessed identity record.
// Semantic rule: A refused candidate remains in its prior state, commonly PROPOSED; retain the separate review decision and lifecycle refusal evidence.
// Semantic rule: The governing baseline/candidate manifest owns lifecycle-state; its linked history is an immutable snapshot, not a second status owner.
// Semantic rule: A candidate lifecycle claim does not establish positive ACCEPTANCE or derived READY.
// Semantic rule: Keep mutable lifecycle/acceptance references in the external manifest or envelope rather than mutating the frozen candidate bytes.

// CONFIGURATION_VALUE: Store one scope-specific operational value separately from universal rules.
// Owner: PROJECT CONTRACT / manifest.txt or its one bound configuration module.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#CONFIGURATION_VALUE: close({
  // [M] Unique configuration name.
  "key": #Text
  // [M] Canonical serialized text of the actual value or reference under value-type; preserve the declared decoding format and never embed secret material.
  "value": #Text
  // [M] Declared decoding format and scalar/structured/reference type for value; for example a named schema plus JSON representation, or a locator type.
  "value-type": #Text
  // [M] Scope and consumer for this value.
  "scope": #Text
  // [M] Source authorizing the value.
  "source": #Ref
  // [C] Invariant or schema that limits the value. Condition: value-type denotes structured data or a governing invariant/schema constrains this value
  "constraint-ref"?: #Ref
})

// RECORD_INDEX_ENTRY: Locate a canonical record without creating another definition or writable state.
// Owner: The owning contract, catalog or index section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// DEPENDENCY: Declare one external or shared dependency and its consumer.
// Owner: PROJECT CONTRACT / manifest.txt.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#DEPENDENCY: close({
  // [M] Unique identity in the project.
  "dependency-id": #ID
  // [M] Exact package, repository or service locator.
  "source-ref": #Ref
  // [M] Pinned revision or explicit live-version policy.
  "revision": #Text
  // [M] Why this dependency is needed.
  "purpose": #Text
  // [M] Each actual consuming file or operation.
  "consumer-refs": [#Ref, ...#Ref]
  // [M] Exact entrypoint or interface.
  "entry-ref": #Ref
  // [M] Version/interface constraints and failure behaviour.
  "compatibility": #Text
  // [M] When this dependency is required.
  "availability-condition": #Text
})

// SCOPE_DESCRIPTION: State the boundary, actors and applicability of a file or model.
// Owner: Owning file SCOPE/Purpose section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// FILE_BINDING: Resolve one logical file role to one canonical file or bounded module set.
// Owner: PROJECT CONTRACT / manifest.txt.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#FILE_BINDING: close({
  // [M] Unique logical role within this manifest.
  "binding-key": #Text
  // [O] Requested file role when the binding resolves one.
  "document-type"?: #DocumentType
  // [M] Repository-relative path or explicit external locator.
  "path": #Ref
  // [C] Actual selected revision, or the explicitly permitted live-version policy of a live dependency; frozen content always uses its exact immutable pin. Condition: Required for versioned external or frozen candidate content. An internal binding may also state its inherited pin explicitly; otherwise it inherits the governing manifest revision. A permitted live dependency states its live-version policy instead of inventing an immutable revision.
  "revision"?: #Text
  // [M] Logical area of the file.
  "area": #Area
  // [M] Role of the bound file.
  "purpose": #Text
  // [M] Condition requiring the file; always for unconditional bindings.
  "activation-condition": #Text
  // [M] Actual model, protocol, reader or external callers.
  "consumers": [...#Ref]
  // [M] INBOUND, OUTBOUND or BOTH relative to the owning project; counterpart identities resolve through consumers and canonical DEPENDENCY entry/consumer references, not a list inside this scalar field.
  "direction": #ReferenceDirection
  // [O] Applicable file or record schema.
  "schema-ref"?: #Ref
  // [O] Applicable authoring template.
  "template-ref"?: #Ref
})
// Semantic rule: Reject duplicate binding keys and ambiguous resolution.
// Semantic rule: A binding is a locator, not approval, acceptance or readiness.
// Semantic rule: Resolve modules at the same governing revision.
// Semantic rule: Author each binding once in manifest FILES AND DEFINITIONS; topology, authority and reverse lookup are reference-only views.
// Semantic rule: Reverse lookup derives the existing consumer/entry relations at their cited revisions; no second editable counterpart relation is introduced.

// CONFIGURATION_VALUE: Store one scope-specific operational value separately from universal rules.
// Owner: PROJECT CONTRACT / manifest.txt or its one bound configuration module.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PROJECT_CONTRACT_RECORD: #FILE_METADATA | #RECORD_INDEX_ENTRY | #FILE_BINDING | #CONFIGURATION_VALUE | #DEPENDENCY | #BASELINE
