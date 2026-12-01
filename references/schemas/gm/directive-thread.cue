// Schema for references/templates/directive-thread.txt
package gmdefinitions
// Owner of each RECORD below: directive-thread.txt
// Origin of each RECORD below: COMPLETION; source: CURRENT-INPUT:2026-11-29

// ThreadPairTemplate: TEMPLATE stems the RECEIVER uses for its SUBAGENT-PAIRS.
#ThreadPairTemplate: "directive-dev-subpair" | "directive-architect-subpair"

// THREAD_ASSIGNMENT: Bind one WORK to a peer ROLE AGENT of a THREAD through an RTA.
#THREAD_ASSIGNMENT: close({
  // [M] THREAD-ID of the receiving THREAD, or "new" when the RTA starts the THREAD.
  "thread-ref": #Ref
  // [M] THREAD-ID of the issuing THREAD.
  "issuer-thread-ref": #Ref
  // [M] RTA MESSAGE that carries this DIRECTIVE.
  "rta-ref": #Ref
  // [M] How the RECEIVER reports to the OWNER or PO, including the LANGUAGE.
  "owner-route": #Text
  // [M] OWNER APPROVAL before each ACTION that cannot be undone; "none" when there is no such ACTION.
  "approval-gates": [#Text, ...#Text]
  // [O] TEMPLATE stems the RECEIVER uses for each SUBAGENT-PAIR it dispatches.
  "subagent-pairs"?: [#ThreadPairTemplate, ...#ThreadPairTemplate]
  // [O] Order CONSTRAINTS against other THREADS or WORK.
  "dependencies"?: [#Text, ...#Text]
})

// THREAD_DIRECTIVE: DIRECTIVE dispatching one WORK to a peer ROLE AGENT of a THREAD.
#THREAD_DIRECTIVE: close({
  #DIRECTIVE_COMMON
  // [M] RECEIVER: the 1 peer ROLE AGENT of the receiving THREAD.
  "receiver": [#RECEIVER_ROLE]
  // [M] THREAD binding.
  "thread": #THREAD_ASSIGNMENT
})

// Allowed decoded records for this file role.
#DIRECTIVE_THREAD_RECORD: #THREAD_DIRECTIVE
