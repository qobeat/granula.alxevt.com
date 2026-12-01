// Schema of the STANDARD_USE, PRACTICE_USE and PATTERN_USE records of a template BASIS section, as SECTION 10 of protocol-instance.txt.
package gmdefinitions
// Owner of each RECORD below: The BASIS section of the using template, or a registry it binds.

// STANDARD_USE: Map a STANDARD edition to concrete obligations in 1 template.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#STANDARD_USE: close({
  // [M] Identifier resolving 1 standard and edition.
  "standard-id": #ID
  // [M] VERIFIED official title.
  "title": #Text
  // [M] VERIFIED edition or publication year.
  "edition": #Text
  // [M] REGISTRY text or other SOURCE the citing ACTOR observed.
  "locator": #Ref
  // [M] Specific aspect adopted in this local profile.
  "applicable-content": #Text
  // [M] Template sections or rules implementing that aspect.
  "local-rule-refs": [#Ref, ...#Ref]
  // [M] Why the aspect applies to this file.
  "rationale": #Text
  // [M] Scope of review actually possible from the inspected source.
  "assessment-scope": #Text
  // [M] Uninspected clauses, excluded obligations and absence of certification.
  "limits": #Text
})
// Semantic rule: Do not attribute local filenames, fields or enum values to ISO unless the inspected standard actually mandates them.

// PRACTICE_USE: Map a selected SWEBOK knowledge area or MF-PRACTICE entry to concrete obligations in 1 template.
// Origin: COMPLETION; source: references/invariants.txt:11
#PRACTICE_USE: close({
  // [M] Identifier resolving 1 SWEBOK knowledge area or MF-PRACTICE entry.
  "practice-id": #ID
  // [M] Opened source with page or URL.
  "locator": #Ref
  // [M] Specific practice adopted in this local profile.
  "applicable-content": #Text
  // [M] Template sections or rules implementing that practice.
  "local-rule-refs": [#Ref, ...#Ref]
})

// PATTERN_USE: Explain the established mechanism selected for a file or record family.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#PATTERN_USE: close({
  // [M] Identifier resolving 1 established design pattern.
  "pattern-id": #ID
  // [M] Primary-source pattern name.
  "name": #Text
  // [M] Primary author or CANONICAL pattern catalogue.
  "locator": #Ref
  // [M] Recurring problem that this file encounters.
  "problem": #Text
  // [M] Specific implemented information structure or behaviour.
  "mechanism": #Text
  // [M] Whole pattern, or a part with an EXPLICIT BOUNDARY that applies on its own.
  "allocation": #Text
  // [M] Benefits, cost and limits in this use.
  "consequences": #Text
  // [M] Relevant alternative and reason for rejecting it here.
  "alternative": #Text
  // [M] Review predicates demonstrating use of the mechanism.
  "check-refs": [#Ref, ...#Ref]
})
// Semantic rule: A title or citation alone is not pattern conformance.
// Semantic rule: Do not claim Event Sourcing for an attempt journal that cannot reconstruct all state.
