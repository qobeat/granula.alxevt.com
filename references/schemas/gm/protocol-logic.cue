// Schema for references/templates/protocol-logic.txt.
package gmdefinitions
// Origin of each RECORD below: as in protocol-instance.cue.

// PROTOCOL_MODE: Define a protocol run mode and the input predicates selecting it.
// Owner: PROTOCOL.INPUT-MODES
#PROTOCOL_MODE: close({
  // [M] Provision identity.
  "mode-id": #ID
  // [M] Unique mode value within this protocol.
  "name": #Text
  // [M] Predicate on declared INPUT parameters that selects this mode.
  "selection-condition": #Text
  // [M] Input definitions used by the selector.
  "input-refs": [#Ref, ...#Ref]
  // [M] Ordered execution sequence for this mode.
  "execution-step-refs": [#Ref, ...#Ref]
  // [M] APPLICABLE terminal gate.
  "exit-gate-ref": #Ref
})
// Semantic rule: Mode names form a closed set for this protocol version.
// Semantic rule: Selectors must be UNAMBIGUOUS or define precedence.
// Semantic rule: Add no undeclared runtime mode for an unknown caller string.

// GATE: Define a protocol decision boundary, its deciding criteria and bounded control effects.
// Owner: PROTOCOL ENTRY-GATE/HALT-GATE/EXIT-GATE
#GATE: close({
  // [M] Provision identity.
  "gate-id": #ID
  // [M] Entry, halt or exit gate.
  "kind": #GateKind
  // [M] CANONICAL #CRITERION references deciding the gate.
  "criterion-refs": [#Ref, ...#Ref]
  // [M] Deciding check definitions.
  "check-refs": [#Ref, ...#Ref]
  // [M] Step, caller return or terminal outcome after satisfied gate.
  "pass-successor-ref": #Ref
  // [M] Required action and held dependent scope when criteria are not met.
  "fail-action": #Text
  // [M] Maximum retries permitted by this gate; 0 means no retry.
  "retry-bound": #Natural
  // [O] Checkpoint needed before retry/resume.
  "restoration-point-ref"?: #Ref
  // [O] Existing escalation/RTO mechanism when its actual entry conditions apply.
  "escalation-ref"?: #Ref
  // [M] CANONICAL #CHECK_RESULT records providing actual deciding evidence.
  "result-refs": [...#Ref]
})
// Semantic rule: GateKind does not itself establish PASS/FAIL or execution.
// Semantic rule: A missing prerequisite halts only dependent work; independent AUTHORIZED work can continue.
// Semantic rule: Retries preserve scope/outcome/criteria and require causal correction where prescribed.
// Semantic rule: An exit loop ends at satisfied criteria, its bound or a GOVERNING halt.
// Semantic rule: Escalation needs existing authority and need; it is no blanket APPROVAL gate.

// PROTOCOL_LOGIC: Define 1 internal check, branch or bounded loop.
// Owner: PROTOCOL.LOGIC
#PROTOCOL_LOGIC: close({
  // [M] Provision identity.
  "logic-id": #ID
  // [M] Internal rule/check/branch logic.
  "description": #Text
  // [C] D or S. Condition: This provision performs a deciding check, including one a PROTOCOL_REQUIREMENT.Meter or a GATE names.
  "evaluation-mode"?: #EvaluationMode
  // [C] CANONICAL criterion of that check. Condition: as for evaluation-mode.
  "criterion-ref"?: #Ref
  // [M] Required data/state definitions.
  "input-refs": [...#Ref]
  // [M] Result/state definitions supplied by this logic.
  "output-refs": [...#Ref]
  // [M] Possible successors, each named.
  "successor-refs": [...#Ref]
  // [C] Maximum loop repetitions. Condition: Required when this provision defines a loop.
  "loop-bound"?: #Natural
  // [C] Gate guarding the loop/branch. Condition: Required for an internal loop or a branch with a GOVERNING halt condition.
  "halt-gate-ref"?: #Ref
})
// Semantic rule: Conditions identify which successor applies.
// Semantic rule: No unbounded corrective loop is introduced.

// PROTOCOL_STEP: Define 1 actor-performed step in the prescribed execution order.
// Owner: PROTOCOL.EXECUTION
#PROTOCOL_STEP: close({
  // [M] Provision identity.
  "execution-step-id": #ID
  // [M] Actor/role performing this step.
  "actor-ref": #Ref
  // [M] Bounded operation in imperative form.
  "action": #Text
  // [M] Required input definitions.
  "input-refs": [...#Ref]
  // [M] Produced output definitions.
  "output-refs": [...#Ref]
  // [M] Applied PL/GATE provisions.
  "logic-refs": [#Ref, ...#Ref]
  // [M] Next execution step or exit gate.
  "next-step-ref": #Ref
})
// Semantic rule: Execution order is stated, including per-mode sequences where used.
// Semantic rule: Each actual run records its evidence in the designated trace.

// Allowed decoded records for this file role.
#PROTOCOL_LOGIC_RECORD: #PROTOCOL_MODE | #GATE | #PROTOCOL_LOGIC | #CRITERION | #PROTOCOL_STEP
