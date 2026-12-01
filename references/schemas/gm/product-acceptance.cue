// Schema for references/templates/product-acceptance.txt
package gmdefinitions

// ACCEPTANCE_INDEX: Present full VERIFICATION and VALIDATION criteria, evidence, acceptance and readiness for one capability.
// Owner: product-acceptance.txt index.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#ACCEPTANCE_INDEX: close({
  // [M] Canonical capability.
  "capability-ref": #Ref
  // [M] Candidate revision being assessed.
  "candidate-ref": #Ref
  // [M] Governing contract revision.
  "contract-ref": #Ref
  // [M] Full CRITERION records bound in this file, each with its check-scope.
  "criteria-refs": [#ScopedCriterionRef, ...#ScopedCriterionRef]
  // [M] Observed check results.
  "check-refs": [...#Ref]
  // [M] Positive decisions actually recorded.
  "acceptance-refs": [...#Ref]
  // [M] Derived readiness for this exact scope.
  "readiness": #ReadinessState
  // [M] Evidence-backed reason and unresolved unmet criteria.
  "readiness-basis": #Text
  // [M] Remaining or satisfied conditions for target-environment use.
  "activation-conditions": [...#Text]
  // [O] Actual assessment time when assessed.
  "assessed-at"?: #Time
  // [M] Canonical SCOPE_DESCRIPTION for the exact capability, target actors, environment and applicability boundary assessed by this row.
  "scope-ref": #Ref
})
// Semantic rule: READY requires all applicable criteria; criticality does not erase a requirement.
// Semantic rule: Keep the readiness index outside the frozen candidate whose bytes are being accepted.
// Semantic rule: READY requires a current qualifying PRODUCT ACCEPTANCE reference plus its applicable VERIFICATION and VALIDATION decisions and actual PASS evidence for every required criterion.
// Semantic rule: An empty acceptance-refs array cannot yield READY.
// Semantic rule: Match all evidence and decisions to the same project, candidate revision, contract revision and declared scope; retain narrower historical decisions without expanding their claims.
// Semantic rule: Identify a row by capability-ref, candidate-ref, contract-ref and scope-ref, with exact candidate and contract revisions.
// Semantic rule: Resolve scope-ref to the canonical scope including actors and target environment; every counted check and acceptance must cover that scope without expanding a narrower decision.
// Semantic rule: A VERIFICATION criterion counts only for VERIFICATION; a VERIFICATION-AND-VALIDATION criterion counts for both decisions.

// CHECK_SCOPE: Flag one criterion as VERIFICATION only or as VERIFICATION and VALIDATION.
#CheckScope: "VERIFICATION" | "VERIFICATION-AND-VALIDATION"
#ScopedCriterionRef: close({"criterion-ref": #Ref, "check-scope": #CheckScope})

// BASELINE: Identify a governed revision and its composition without implying approval.
// Owner: The project manifest or one bound baseline/candidate manifest.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PRODUCT_ACCEPTANCE_RECORD: #FILE_METADATA | #SCOPE_DESCRIPTION | #ACCEPTANCE_INDEX | #RECORD_INDEX_ENTRY | #CRITERION
