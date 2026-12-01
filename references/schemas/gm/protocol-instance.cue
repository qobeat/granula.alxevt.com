// Schema for references/templates/protocol-instance.txt; protocol-logic.cue and protocol-continuation.cue hold the records of its SECTIONS 12 to 21, basis.cue those of SECTION 10.
package gmdefinitions
// Origin of each RECORD below without its own Origin line: COMPLETION; source:
//   https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt

// PROTOCOL_PURPOSE: Describe the protocol service and trace it to the CANONICAL NEED, objectives and requirements when a project-specific
// application supplies those bindings.
// Owner: PROTOCOL.PURPOSE
#PROTOCOL_PURPOSE: close({
  // [M] Provision identity.
  "purpose-id": #ID
  // [M] What the protocol does and which deficiency or recurring need it addresses; use the bound CANONICAL NEED, else state the
  // reusable service without inventing a project record.
  "solution": #Text
  // [C] The CANONICAL NEED served in the declared scope. Condition: This protocol serves an identified CANONICAL PRODUCT-CONTRACT NEED.
  "need-ref"?: #Ref
  // [O] CANONICAL GOAL/OBJECTIVE reference when separately set.
  "goal-ref"?: #Ref
  // [M] CANONICAL project requirements served; empty for a reusable definition until a project-specific application is bound.
  "requirement-refs": [...#Ref]
})
// Semantic rule: Do not create a new competing NEED statement when the product contract already defines it.
// Semantic rule: Purpose is operational; actual ACCEPTANCE is evidence-scoped elsewhere.
// Semantic rule: Never invent a NEED or REQUIREMENT solely to fill these fields.

// PROTOCOL_APPLICATION: Define when a protocol is triggered and applies.
// Owner: PROTOCOL.APPLICATION
#PROTOCOL_APPLICATION: close({
  // [M] Provision identity.
  "application-id": #ID
  // [M] Event or calling operation that initiates evaluation of this application.
  "trigger": #Text
  // [M] Guard deciding whether the protocol is APPLICABLE and ready.
  "condition": #Text
  // [O] Selected PROTOCOL_MODE when the protocol has modes.
  "mode-ref"?: #Ref
  // [M] AUTHORIZED calling role/protocol.
  "caller-ref": #Ref
  // [M] Scope permitted for this application.
  "scope-ref": #Ref
})
// Semantic rule: A trigger is not authority; entry conditions still apply.
// Semantic rule: Readiness conditions retain the distinction between preparation, local validation and production application.

// PROTOCOL_REQUIREMENT: Express 1 local protocol obligation in the inherited Planguage Tag/Must/Meter profile.
// Owner: PROTOCOL.REQUIREMENTS
// Origin: SOURCE; same source.
#PROTOCOL_REQUIREMENT: close({
  // [M] Provision identifier and stable reference.
  "Tag": #ID
  // [M] 1 independently VERIFIABLE required condition.
  "Must": #Text
  // [M] Named D or S check(s) in LOGIC, each an actual deciding check definition.
  "Meter": #Text
})
// Semantic rule: When a project-specific application is bound, trace the local obligation to project REQUIREMENTS through PURPOSE;
// never duplicate the local statement as another CANONICAL project REQUIREMENT.
// Source delivery observation: r3 authoring ran no Planguage validator; future checks follow actual caller authority and CHECK_RESULT.

// PROTOCOL_ROLE: Define a role's obligations, permissions and authority inside 1 protocol.
// Owner: PROTOCOL.ROLES
#PROTOCOL_ROLE: close({
  // [M] Provision identity.
  "role-provision-id": #ID
  // [M] CANONICAL ROLE reference.
  "role-ref": #Ref
  // [M] APPLICABLE role obligations.
  "obligations": [#Text, ...#Text]
  // [M] Permitted actions within already established authority.
  "permissions": [...#Text]
  // [M] Assignment/delegation or normative authority source.
  "authority-ref": #Ref
  // [M] Boundary of this role's protocol authority.
  "scope-ref": #Ref
})
// Semantic rule: Roles are optional as a section only when the GOVERNING context already supplies UNAMBIGUOUS roles.
// Semantic rule: Do not infer assignment from tool access or record presence.

// PROTOCOL_IO: Define 1 input or output item, including any message it emits.
// Owner: PROTOCOL.INPUT/OUTPUT
#PROTOCOL_IO: close({
  // [M] Provision identity.
  "io-id": #ID
  // [M] INPUT or OUTPUT.
  "direction": #ProtocolIODirection
  // [M] Meaningful item name.
  "name": #Text
  // [M] Required content and purpose of the item.
  "description": #Text
  // [O] CANONICAL schema or record type GOVERNING structured content.
  "schema-ref"?: #Ref
  // [M] Producer of an input or intended consumer of an output.
  "producer-or-consumer-ref": #Ref
  // [M] Condition requiring the item; "unconditional" when always required.
  "presence-condition": #Text
  // [O] Ordered content lines of a message on OUTPUT that the protocol contract emits.
  "message-lines"?: [...#Text]
})
// Semantic rule: Keep data schemas CANONICAL and reference them.

// PROTOCOL_COST: State the reason and expected resource cost of applying a protocol.
// Owner: PROTOCOL.COST
#PROTOCOL_COST: close({
  // [M] Provision identity.
  "cost-id": #ID
  // [M] Why this protocol's overhead is justified.
  "reason": #Text
  // [M] Resource category, such as reviewer time, runtime calls or storage.
  "resource": #Text
  // [M] Measured value, or an estimate labelled as such, with units and scope.
  "measure": #Text
  // [M] Evidence or basis for the value/estimate.
  "source-ref": #Ref
})
// Semantic rule: Use only when cost bears on choosing/applying the protocol.
// Semantic rule: Do not invent usage/cost observations.

// Allowed decoded records for this file role.
#PROTOCOL_DEFINITION_RECORD: #FILE_METADATA | #PROTOCOL_PURPOSE | #PROTOCOL_APPLICATION | #TERM | #INVARIANT | #PROTOCOL_REQUIREMENT | #PROTOCOL_ROLE | #PROTOCOL_IO |
  #STANDARD_USE | #PRACTICE_USE | #PATTERN_USE | #PROTOCOL_COST | #PROTOCOL_LOGIC_RECORD | #PROTOCOL_CONTINUATION_RECORD | #RECORD_INDEX_ENTRY
