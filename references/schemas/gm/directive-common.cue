// Schema for references/templates/directive-common.txt
package gmdefinitions
// Owner of each RECORD below: directive-common.txt
// Origin of each RECORD below: COMPLETION; source: CURRENT-INPUT:2026-11-29

// CorrectiveNo: BOUND 3 CORRECTIVE-DIRECTIVES per WORK (project-works.cue:31).
#CorrectiveNo: int & >=1 & <=3

// ReviewNo: BOUND 4 REVIEW-ROUNDS per WORK.
#ReviewNo: int & >=1 & <=4

// ReviewDecision: REVIEWER DECISIONS of review-and-recap.txt.
#ReviewDecision: "SIGN-OFF" | "REJECT"

// Sha256: lowercase hex SHA-256 of one FILE.
#Sha256: string & =~"^[0-9a-f]{64}$"

// PINNED_REF: Tie one FILE to its bytes.
#PINNED_REF: close({
  // [M] FILE PATH or URI.
  "locator": #Ref
  // [M] SHA-256 of the FILE.
  "sha256": #Sha256
})

// DIRECTIVE_IDENTITY_BASE: FIELDS of each IDENTITY.
#DIRECTIVE_IDENTITY_BASE: {
  // [M] Stable IDENTIFIER; the stem of the DIRECTIVE FILE name.
  "directive-id": #ID
  // [M] The WORK the DIRECTIVE dispatches.
  "work-id": #ID
  // [M] ROLE or ACTOR issuing the DIRECTIVE.
  "issuer-ref": #Ref
  // [M] Time of issue.
  "issued-at": #Time
}
// ORIGINAL_DIRECTIVE_IDENTITY: ORIGINAL-DIRECTIVE IDENTITY.
#ORIGINAL_DIRECTIVE_IDENTITY: close({
  #DIRECTIVE_IDENTITY_BASE
  // [M] DIRECTIVE TERM of change.txt.
  "kind": "ORIGINAL-DIRECTIVE"
  // [O] ORIGINAL-DIRECTIVES this WORK replaces after a SCOPE CHANGE.
  "supersedes-refs"?: [#PINNED_REF, ...#PINNED_REF]
})
// CORRECTIVE_DIRECTIVE_IDENTITY: CORRECTIVE-DIRECTIVE IDENTITY.
#CORRECTIVE_DIRECTIVE_IDENTITY: close({
  #DIRECTIVE_IDENTITY_BASE
  // [M] DIRECTIVE TERM of change.txt.
  "kind": "CORRECTIVE-DIRECTIVE"
  // [M] ORIGINAL-DIRECTIVE FILE of the same WORK.
  "original-ref": #PINNED_REF
  // [M] Number of this CORRECTIVE-DIRECTIVE within the WORK.
  "corrective-no": #CorrectiveNo
  // [M] FAIL-STATE-INFO of the ATTEMPT that ended in FAIL, or the REJECT REVIEW.
  "fail-state-info-refs": [#Ref, ...#Ref]
})
// DIRECTIVE_IDENTITY: Identify one DIRECTIVE, its WORK and correction lineage.
#DIRECTIVE_IDENTITY: #ORIGINAL_DIRECTIVE_IDENTITY | #CORRECTIVE_DIRECTIVE_IDENTITY

// RECEIVER_ROLE: Name one receiving ROLE and the CONTEXT it gets.
#RECEIVER_ROLE: close({
  // [M] ROLE TERM of roles.txt.
  "role": #Text
  // [O] AGENT or SUBAGENT assigned to the ROLE.
  "actor-ref"?: #Ref
  // [M] CONTEXT the ROLE gets and must not get.
  "context-rule": #Text
})

// SOURCE_OBLIGATION: Map one SOURCE OBLIGATION in SCOPE to its DELIVERY CRITERION.
#SOURCE_OBLIGATION: close({
  // [M] Stable IDENTIFIER within the DIRECTIVE.
  "obligation-id": #ID
  // [M] source-id of the SOURCE stating the OBLIGATION.
  "source-ref": #Ref
  // [M] SOURCE text of the OBLIGATION, quoted.
  "statement": #Text
  // [M] DELIVERY CRITERION the REVIEWER checks.
  "delivery-criterion": #Text
  // [M] EVIDENCE showing the CRITERION is met.
  "evidence": #Text
  // [O] check-id of each CHECK of the CRITERION.
  "check-refs"?: [#Ref, ...#Ref]
})

// OUT_OF_SCOPE_ITEM: State one ACTION or UNIT outside the SCOPE.
#OUT_OF_SCOPE_ITEM: close({
  // [M] Stable IDENTIFIER within the DIRECTIVE.
  "exclusion-id": #ID
  // [M] Excluded ACTION or UNIT.
  "statement": #Text
  // [O] source-id of the SOURCE setting the exclusion.
  "source-ref"?: #Ref
})

// DIRECTIVE_SCOPE: Bound the WORK.
#DIRECTIVE_SCOPE: close({
  // [M] GOAL of the WORK.
  "goal": #Text
  // [M] DIRECT-SCOPE: OUTCOMES, FILES, RECORDS and ACTIONS.
  "in-scope": [#Text, ...#Text]
  // [M] OBLIGATION map: 1 entry per SOURCE OBLIGATION in SCOPE.
  "obligations": [#SOURCE_OBLIGATION, ...#SOURCE_OBLIGATION]
  // [M] OUT-OF-SCOPE.
  "out-of-scope": [#OUT_OF_SCOPE_ITEM, ...#OUT_OF_SCOPE_ITEM]
})

// DIRECTIVE_CONTEXT: Name the CONTEXT the RECEIVER reads.
#DIRECTIVE_CONTEXT: close({
  // [M] Each SOURCE in SCOPE.
  "sources": [#SOURCE_REF, ...#SOURCE_REF]
  // [M] NORMATIVES and SKILLS the RECEIVER follows.
  "governance-refs": [#Ref, ...#Ref]
  // [O] Working CONSTRAINTS, such as timeouts.
  "constraints"?: [#Text, ...#Text]
})

// AUTHORIZED_ACTIONS: Grant the ACTIONS of the RECEIVER.
#AUTHORIZED_ACTIONS: close({
  // [M] APPROVAL or AUTHORITY behind the grant.
  "authority-refs": [#Ref, ...#Ref]
  // [M] Each AUTHORIZED ACTION.
  "actions": [#Text, ...#Text]
  // [M] PATHS the RECEIVER may write.
  "write-boundary": [#Ref, ...#Ref]
})

// EXPECTED_DELIVERY: State the target OUTCOME and each OUTPUT.
#EXPECTED_DELIVERY: close({
  // [M] Target OUTCOME.
  "outcome": #Text
  // [M] Each OUTPUT.
  "outputs": [#DIRECTIVE_OUTPUT, ...#DIRECTIVE_OUTPUT]
})
// DIRECTIVE_OUTPUT: One OUTPUT.
#DIRECTIVE_OUTPUT: close({
  // [M] ROLE producing the OUTPUT.
  "producer-role": #Text
  // [M] PATH of the OUTPUT.
  "locator": #Ref
  // [M] Content of the OUTPUT.
  "content": #Text
})

// DIRECTIVE_CHECK: State one DETERMINISTIC CHECK.
#DIRECTIVE_CHECK: close({
  // [M] Stable IDENTIFIER within the DIRECTIVE.
  "check-id": #ID
  // [M] What the CHECK performs or inspects.
  "statement": #Text
  // [M] CONDITION for CHECK-RESULT PASS.
  "pass-condition": #Text
  // [M] ROLES that perform the CHECK.
  "performer-roles": [#Text, ...#Text]
})

// RETURN_ROUTE: Route one RESPONSE of a RECEIVER ROLE.
#RETURN_ROUTE: close({
  // [M] RECEIVER ROLE sending the RESPONSE.
  "sender-role": #Text
  // [M] ROLE or ACTOR receiving the RESPONSE.
  "receiver-ref": #Ref
  // [M] MESSAGE or FILE carrying the RESPONSE.
  "carrier": #Text
  // [M] Content; it names the directive-id.
  "content": [#Text, ...#Text]
})

// DIRECTIVE_COMMON: Hold the FIELDS every DIRECTIVE states.
#DIRECTIVE_COMMON: close({
  // [M] IDENTITY.
  "identity": #DIRECTIVE_IDENTITY
  // [M] RECEIVER.
  R="receiver": [#RECEIVER_ROLE, ...#RECEIVER_ROLE]
  // [M] SCOPE.
  "scope": #DIRECTIVE_SCOPE
  // [M] CONTEXT.
  "context": #DIRECTIVE_CONTEXT
  // [M] AUTHORIZED ACTIONS.
  "authority": #AUTHORIZED_ACTIONS
  // [M] Expected result.
  "expected-delivery": #EXPECTED_DELIVERY
  // [M] DETERMINISTIC CHECKS.
  "checks": [#DIRECTIVE_CHECK, ...#DIRECTIVE_CHECK]
  // [M] 1 RESPONSE route per RECEIVER ROLE, in RECEIVER order.
  "return-route": [for r in R {#RETURN_ROUTE & {"sender-role": r.role}}]
})
// Semantic rule: Each check-refs entry names a check-id of the same DIRECTIVE.

// SUBAGENT_PAIR_BINDING: Bind the SUBAGENT-PAIR-PROTOCOL of one WORK.
#SUBAGENT_PAIR_BINDING: close({
  // [M] REVIEW-ROUND BOUND of the WORK.
  "review-bound": #ReviewNo
  // [M] BASE-REVISION of each REPOSITORY or FILE in SCOPE.
  "base-refs": [#Ref, ...#Ref]
  // [M] CANDIDATE PATH per REVIEW-ROUND number.
  "candidate-locator": #Ref
  // [M] How the AUTHOR pins the CANDIDATE.
  "pin-rule": #Text
  // [M] REVIEW PATH per REVIEW-ROUND number.
  "review-locator": #Ref
  // [M] PATH of the REVIEW_ROUND log.
  "review-log-ref": #Ref
})

// REVIEW_ROUND: Log one REVIEW-ROUND of a SUBAGENT-PAIR.
#REVIEW_ROUND: {
  // [M] IDENTIFIER of the WORK.
  "work-id": #ID
  // [M] REVIEW-ROUND number in the WORK; REVIEW-ROUND N follows CORRECTIVE-DIRECTIVE N - 1.
  "review-no": #ReviewNo
  // [M] DIRECTIVE FILE of this REVIEW-ROUND.
  "directive-ref": #PINNED_REF
  // [M] ACTOR of the AUTHOR.
  A="author-ref": #Ref
  // [M] ACTOR of the REVIEWER, distinct from the AUTHOR.
  "reviewer-ref": #Ref & !=A
  // [M] PINNED CANDIDATE the REVIEWER read.
  "candidate-ref": #PINNED_REF
  // [M] DECISION of the REVIEWER.
  D="decision": #ReviewDecision
  // [M] REVIEW FILE.
  "review-ref": #PINNED_REF
  // [M] FINDINGS on the CANDIDATE, never the AUDIT FINDINGS it holds: none for SIGN-OFF, at least 1 for REJECT.
  "finding-refs": [...#Ref]
  if D == "SIGN-OFF" {"finding-refs": []}
  if D == "REJECT" {"finding-refs": [#Ref, ...#Ref]}
  // [M] EVIDENCE.
  "evidence-refs": [#Ref, ...#Ref]
  // [O] worklog.cue#ATTEMPT RECORDS of this REVIEW-ROUND.
  "attempt-refs"?: [#Ref, ...#Ref]
  // [M] ROLE or ACTOR logging this RECORD.
  "logger-ref": #Ref
  // [M] Time of logging.
  "recorded-at": #Time
}

// Allowed decoded records for this file role.
#DIRECTIVE_COMMON_RECORD: #DIRECTIVE_COMMON
