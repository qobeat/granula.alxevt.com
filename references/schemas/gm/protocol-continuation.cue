// Schema for references/templates/protocol-continuation.txt.
package gmdefinitions
// Origin of each RECORD below: as in protocol-instance.cue.

// RESTORATION_POINT: Define when a run may append a restoration checkpoint, which identity/state bindings it keeps and how continuation is
// permitted. It is authorable before the first run; its references resolve definitions or bindings, not invented execution instances.
// Owner: PROTOCOL.RESTORATION POINT
#RESTORATION_POINT: close({
  // [M] Provision identity.
  "restoration-point-id": #ID
  // [M] CANONICAL FILE_BINDING or record/carrier definition where an actual run stores its progress checkpoint.
  "progress-carrier-ref": #Ref
  // [M] Static PROTOCOL_STEP or MODEL_STEP definition after whose evidenced finish a run may create this checkpoint.
  "checkpoint-after-step-ref": #Ref
  // [M] CANONICAL identity-field definitions or declared bindings the run checkpoint retains, such as task-id, work-id and attempt-no.
  "identity-binding-refs": [#Ref, ...#Ref]
  // [M] Predicate on the state and evidence an actual checkpoint must contain before continuation; not a claim of observation.
  "required-state": #Text
  // [M] Static continuation or reconciliation step definition, eligible once required-state and GOVERNING authority hold.
  "resume-step-ref": #Ref
  // [M] How confirmed and uncertain effects are reconciled before repetition.
  "reconciliation-rule": #Text
  // [M] GOVERNING protocol/source permitting continuation.
  "authority-ref": #Ref
})
// Semantic rule: A checkpoint is not permission to replay already confirmed external effects.
// Semantic rule: Resume preserves identity and prior facts.
// Semantic rule: An actual checkpoint records the observed finished step, preserved identity values, state, evidence and time in the
// CANONICAL progress carrier, not in a copied mutable ledger. Resolve those facts before continuation.

// PROTOCOL_TRACE: Define required observable execution events and their CANONICAL trace carrier.
// Owner: PROTOCOL.TRACE
#PROTOCOL_TRACE: close({
  // [M] Provision identity.
  "trace-provision-id": #ID
  // [M] Own or parent CANONICAL TRACE/WORKLOG binding.
  "carrier-ref": #Ref
  // [M] Observable events/checks/results that must be recorded.
  "event-definitions": [#Text, ...#Text]
  // [M] CANONICAL trace record schema.
  "record-schema-ref": #Ref
  // [M] When each event is appended and which actual clock evidence is required.
  "timing-rule": #Text
  // [M] AUTHORIZED trace writer role.
  "writer-ref": #Ref
  // [M] Required criterion/input/output/result/version associations for substantive result claims.
  "evidence-rule": #Text
})
// Semantic rule: Do not require duplicate event copies.
// Semantic rule: Trace records observable actions/results, not private reasoning.
// Semantic rule: Unavailable timing or identity is stated; never fabricate measurements.

// PROTOCOL_RESUME: Define 1 resumption action tied to its restoration checkpoint.
// Owner: PROTOCOL.RESUME
#PROTOCOL_RESUME: close({
  // [M] Provision identity.
  "resume-id": #ID
  // [M] Required checkpoint definition.
  "restoration-point-ref": #Ref
  // [M] AUTHORIZED resuming actor/role.
  "actor-ref": #Ref
  // [M] Evidence and state condition allowing continuation.
  "condition": #Text
  // [M] Reconciliation or continuation action.
  "action": #Text
  // [M] Next unfinished execution step.
  "next-step-ref": #Ref
})
// Semantic rule: Re-enter required entry checks after interruption.
// Semantic rule: Do not treat a saved path as proof of valid writer assignment.

// Allowed decoded records for this file role.
#PROTOCOL_CONTINUATION_RECORD: #RESTORATION_POINT | #MODEL_RECORD_BINDING | #PROTOCOL_TRACE | #PROTOCOL_RESUME
