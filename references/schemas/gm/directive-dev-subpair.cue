// Schema for references/templates/directive-dev-subpair.txt
package gmdefinitions
// Owner of each RECORD below: directive-dev-subpair.txt
// Origin of each RECORD below: COMPLETION; source: CURRENT-INPUT:2026-11-29

// ChangeClass: CHANGE-CLASS VALUES of change.txt.
#ChangeClass: "CONTRACT-CHANGE" | "BEHAVIOUR-CHANGE" | "AUX-CHANGE" | "OPERATIONAL-CHANGE"

// DevPairAim: INTENT-AIM VALUES of this SUBAGENT-PAIR: CHANGE for an IMPLEMENTATION, AUDIT for an AUDIT.
#DevPairAim: #IntentAim & ("CHANGE" | "AUDIT")

// DevPairRoles: AUTHOR ROLE, then REVIEWER ROLE, per INTENT-AIM (roles.txt:12, :13, :16, :24).
#DevPairRoles: {"CHANGE": ["DEVELOPER", "REVIEWER"], "AUDIT": ["AUTHOR", "AUDITOR"]}

// DEV_SUBPAIR_DIRECTIVE: DIRECTIVE dispatching one IMPLEMENTATION or AUDIT WORK to an AUTHOR and REVIEWER SUBAGENT-PAIR.
// Body without close(): close() refuses the FIELDS of if-clauses; the definition already refuses unknown FIELDS.
#DEV_SUBPAIR_DIRECTIVE: {
  #DIRECTIVE_COMMON
  // [M] INTENT-AIM of the TASK of the WORK.
  I="intent-aim": #DevPairAim
  // [M] RECEIVER: the AUTHOR ROLE, then the REVIEWER ROLE, as #DevPairRoles gives them for intent-aim.
  "receiver": [#RECEIVER_ROLE & {"role": #DevPairRoles[I][0]}, #RECEIVER_ROLE & {"role": #DevPairRoles[I][1]}]
  // [C] CHANGE-CLASS of each CHANGE in SCOPE. Condition: intent-aim is CHANGE.
  "change-classes"?: [#ChangeClass, ...#ChangeClass]
  if I == "CHANGE" {"change-classes": [#ChangeClass, ...#ChangeClass]}
  // [M] NORMATIVES, SPECS or DESIGN the IMPLEMENTATION meets, or the AUDIT CRITERIA.
  "spec-refs": [#Ref, ...#Ref]
  // [M] SUBAGENT-PAIR-PROTOCOL binding.
  "subagent-pair": #SUBAGENT_PAIR_BINDING
}

// Allowed decoded records for this file role.
#DIRECTIVE_DEV_SUBPAIR_RECORD: #DEV_SUBPAIR_DIRECTIVE | #REVIEW_ROUND
