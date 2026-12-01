// Schema for references/templates/system-components.txt
package gmdefinitions

// COMPONENT: Identify one component, its responsibility, composition boundary, specifications and interface relationships.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Separated Interface: https://martinfowler.com/eaaCatalog/separatedInterface.html
#COMPONENT: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] Canonical human-readable component name.
  "name": #Text
  // [M] Canonical ownership edge to the single owning SYSTEM_DESIGN for this component revision; the design component list is its derived reverse index.
  "design-ref": #Ref
  // [M] Why the component is part of the selected design.
  "purpose": #Text
  // [M] The component's cohesive responsibility and responsibility boundary.
  "responsibility": #Text
  // [O] Containing COMPONENT when this component is a proper part of another component.
  "parent-component-ref"?: #Ref
  // [M] Read-only reverse index of COMPONENT_SPEC.component-ref relationships; exactly one referenced specification applies to the selected component/design baseline, while other identified revisions are historical.
  "spec-refs": [#Ref, ...#Ref]
  // [M] Interfaces supplied by the component; empty means none declared.
  "provided-interface-refs": [...#Ref]
  // [M] Interfaces consumed by the component; empty means no declared external dependency.
  "required-interface-refs": [...#Ref]
  // [O] Contracts for data owned or exchanged directly by the component; a read index of DATA_CONTRACT records.
  "data-contract-refs"?: [...#Ref]
  // [O] Other explicit engineering dependencies such as external packages/services or governed artifacts.
  "dependency-refs"?: [...#Ref]
  // [O] Versioned implementation locations resolved directly or through FILE_BINDING records.
  "implementation-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: Preserve the agreed system-components responsibility COMPONENTS + SPECS.
// Semantic rule: Composition has at most one parent per component in a declared decomposition view and must be acyclic.
// Semantic rule: A component may provide and consume different interfaces; do not encode component membership through an interface list alone.
// Semantic rule: Requirements remain canonical in their requirement owner. This record resolves specifications and allocations rather than copying requirement statements.
// Semantic rule: Referenced implementation locations are evidence of location only.
// Semantic rule: Treat design-ref and each COMPONENT_SPEC.component-ref as the canonical ownership edges; derive their reverse lists rather than maintain competing writable mappings.
// Semantic rule: Select exactly one current COMPONENT_SPEC for the component at the declared design baseline; retain other listed revisions only as explicitly historical, never competing current specifications.

// COMPONENT_SPEC: Specify one component's design-level obligations, interfaces, behaviour and checks by references to canonical requirements and contracts.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt.

// COMPONENT_SPEC: Specify one component's design-level obligations, interfaces, behaviour and checks by references to canonical requirements and contracts.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt.
#COMPONENT_SPEC: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] Canonical ownership edge to the single COMPONENT specified by this record revision; COMPONENT.spec-refs is the derived reverse index.
  "component-ref": #Ref
  // [M] Purpose and boundary of this component specification.
  "purpose": #Text
  // [M] Read-only index of authoritative REQUIREMENT records reached through allocation-refs; no duplicated normative statements.
  "requirement-refs": [#Ref, ...#Ref]
  // [M] Canonical DESIGN_ALLOCATION records establishing the requirement-to-specification mapping.
  "allocation-refs": [#Ref, ...#Ref]
  // [M] The contribution this component is designed to make to the referenced requirements, including limitations of its responsibility.
  "satisfaction-boundary": #Text
  // [M] Canonical model/protocol descriptions of component behaviour; empty is explicit when no separate model is needed.
  "behaviour-model-refs": [...#Ref]
  // [M] Canonical conditions under which the specification applies; empty means no additional component-local conditions.
  "operating-condition-refs": [...#Ref]
  // [O] Relevant interface definitions without duplicating their payload/operation semantics.
  "interface-refs"?: [...#Ref]
  // [O] Relevant canonical DATA_CONTRACT records and their schemas.
  "data-contract-refs"?: [...#Ref]
  // [O] Bound configuration definitions and values applicable to the specification.
  "configuration-refs"?: [...#Ref]
  // [C] Canonical measurable budgets allocated to the component. Condition: Referenced requirements allocate resource or quality budgets.
  "resource-budget-refs"?: [...#Ref]
  // [O] Canonical component-local or cross-cutting constraints.
  "invariant-refs"?: [...#Ref]
  // [M] Declared verification cases or checks for the specification; empty means none yet defined and does not imply PASS.
  "verification-case-refs": [...#Ref]
  // [O] Versioned implementation locations realizing the specification.
  "implementation-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: The requirement-refs index equals the requirement references of allocation-refs and is not an independently editable requirement mapping.
// Semantic rule: Do not redefine a REQUIREMENT's statement, criterion, authority or approval state in a COMPONENT_SPEC.
// Semantic rule: Component-specific design detail may refine implementation choices only within the referenced requirements and approved design decisions.
// Semantic rule: A check reference records a declared verification method; runtime execution and evidence belong to their canonical execution records.
// Semantic rule: Resolve exactly one current specification per component and selected design baseline; a historical specification revision does not become a second current specification.

// INTERFACE: Define the boundary contract of one component interaction independently of its implementation.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Separated Interface: https://martinfowler.com/eaaCatalog/separatedInterface.html

// DATA_CONTRACT: Identify a governed data/schema contract, its canonical structure/semantics and its producers, consumers and compatibility obligations.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Canonical Data Model: https://www.enterpriseintegrationpatterns.com/patterns/messaging/CanonicalDataModel.html
#DATA_CONTRACT: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] Canonical contract name.
  "name": #Text
  // [M] The data meaning and exchange/storage purpose covered by this contract.
  "purpose": #Text
  // [M] Domain/system/component scope in which this contract has authority.
  "scope-ref": #Ref
  // [M] Actor or governed component responsible for the contract definition.
  "owner-ref": #Ref
  // [M] Exact schema location, definition and revision that owns structural field/type constraints.
  "schema-ref": #Ref
  // [M] The declared schema language, for example CUE; this declaration does not claim successful validation.
  "schema-language": #Text
  // [M] Named record semantic definitions used by this schema; empty is valid for an explicitly scalar, array or enum-only contract.
  "record-type-refs": [...#Ref]
  // [M] Canonical rules not fully expressed by structural schema; empty is explicit.
  "semantic-rule-refs": [...#Ref]
  // [O] Additional canonical invariants applicable to the represented data.
  "invariant-refs"?: [...#Ref]
  // [C] Encoding/serialization used on the actual boundary or storage representation. Condition: The contract covers serialized data.
  "encoding"?: #Text
  // [C] Canonical units and quantity definitions needed to interpret numeric fields. Condition: Any governed field represents a physical or other unit-bearing quantity.
  "unit-refs"?: [...#Ref]
  // [C] Canonical enum definitions constraining fields; do not restate their value lists here. Condition: Any governed field uses a closed set.
  "closed-set-refs"?: [...#Ref]
  // [M] Known producing components/actors; empty means no producer binding established yet.
  "producer-refs": [...#Ref]
  // [M] Known consuming components/actors; empty means no consumer binding established yet.
  "consumer-refs": [...#Ref]
  // [M] Canonical compatibility/versioning rules for schema evolution.
  "compatibility-policy-ref": #Ref
  // [O] Labeled example instances or boundary cases; examples are illustrative until execution evidence exists.
  "example-refs"?: [...#Ref]
  // [O] Actual evidence associated with the precise schema/data revision; absence cannot be interpreted as PASS.
  "verification-evidence-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: This record owns contract metadata and bindings. The referenced schema owns structural fields/types; the canonical record catalogue owns field meanings.
// Semantic rule: Every structural field resolves to one canonical meaning; prose, examples and schemas may not introduce conflicting definitions.
// Semantic rule: Closed sets and units are referenced, not independently duplicated.
// Semantic rule: A schema-language or example reference does not assert syntax validation, instance validation or runtime interoperability.
// Source delivery observation: r3 authoring ran no CUE or Planguage validator; future checks follow actual caller authority and CHECK_RESULT.

// DESIGN_ALLOCATION: Own one traceable allocation relation from a canonical REQUIREMENT to a design record or governed artifact.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt.

// INTERFACE: Define the boundary contract of one component interaction independently of its implementation.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Separated Interface: https://martinfowler.com/eaaCatalog/separatedInterface.html
#INTERFACE: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] Canonical interface name.
  "name": #Text
  // [M] Component whose boundary gives direction and meaning to this interface.
  "owner-component-ref": #Ref
  // [M] The interaction purpose exposed through this boundary.
  "purpose": #Text
  // [M] Flow direction relative to owner-component-ref.
  "direction": #InterfaceDirection
  // [O] Known peer components or external actors participating in the interaction.
  "peer-refs"?: [...#Ref]
  // [M] The operation or interaction semantics supplied by this interface, without copying its underlying requirements.
  "operation": #Text
  // [C] The protocol definition governing invocation, exchange or interaction; use the exact scoped version. Condition: A separately governed interaction protocol exists
  "protocol-ref"?: #Ref
  // [M] DATA_CONTRACT records for inputs; empty explicitly means no input payload.
  "input-contract-refs": [...#Ref]
  // [M] DATA_CONTRACT records for outputs; empty explicitly means no output payload.
  "output-contract-refs": [...#Ref]
  // [M] Declared error/outcome payload contracts; empty explicitly means none are part of this boundary contract.
  "error-contract-refs": [...#Ref]
  // [O] Canonical entry conditions applicable before invocation/exchange.
  "precondition-refs"?: [...#Ref]
  // [O] Canonical outcomes or guarantees after a completed invocation/exchange.
  "postcondition-refs"?: [...#Ref]
  // [C] State/transition model governing interaction continuity. Condition: The interface is stateful.
  "state-model-ref"?: #Ref
  // [C] Ordering and concurrency semantics material to correct interface use. Condition: Order or concurrent interaction can change the observable contract.
  "ordering-and-concurrency"?: #Text
  // [M] Canonical rules for compatible versus breaking interface change.
  "compatibility-policy-ref": #Ref
  // [O] FILE_BINDING records or equivalent versioned locators for concrete implementations.
  "implementation-binding-refs"?: [...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: Direction is evaluated relative to the named owner, not relative to the current reader or caller.
// Semantic rule: Separate payload structure in DATA_CONTRACT from interaction semantics here and sequencing in the referenced protocol.
// Semantic rule: Consumers depend on the interface identity/revision, not only a source file path.
// Semantic rule: A stateful interface must bind its state model; ordering/concurrency claims must be explicit when they affect correctness.
// Semantic rule: Implementation binding changes alone do not silently change the interface contract.
// Semantic rule: Without a separate protocol, specify the interaction through operation, preconditions, postconditions, errors and data contracts; do not fabricate a protocol reference.

// DATA_CONTRACT: Identify a governed data/schema contract, its canonical structure/semantics and its producers, consumers and compatibility obligations.
// Owner: system-components.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Canonical Data Model: https://www.enterpriseintegrationpatterns.com/patterns/messaging/CanonicalDataModel.html

// Allowed decoded records for this file role.
#SYSTEM_COMPONENTS_RECORD: #FILE_METADATA | #SCOPE_DESCRIPTION | #COMPONENT | #COMPONENT_SPEC | #INTERFACE | #DATA_CONTRACT | #RECORD_INDEX_ENTRY
