// Schema for references/templates/terminology.txt
package gmdefinitions

// ABBREVIATION: Resolve an abbreviation to its one canonical term.
// Owner: ABBREVIATIONS in the consuming project's bound terminology file.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#ABBREVIATION: close({
  // [M] Accepted abbreviation.
  "abbreviation": #Text
  // [M] Canonical full term.
  "term-ref": #Ref
  // [M] Applicable language and domain.
  "scope": #Text
  // [M] Authority for the abbreviation.
  "source-ref": #Ref
})

// GUARDED_WORD: Map a non-canonical input spelling to the existing canonical concept.
// Owner: GUARDED-WORD in the consuming project's bound terminology file.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// ENUM_DEFINITION: Own one closed set without mixing unrelated state axes.
// Owner: references/schemas/common.cue owns the shared enums in this definition pack. A project-specific enum has exactly one manifest-bound project registry or explicitly owned terminology section; consumers reference that owner and revision.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#ENUM_DEFINITION: close({
  // [M] Identity used by field types.
  "enum-id": #ID
  // [M] Question answered by this value axis.
  "purpose": #Text
  // [M] Complete ordered distinct accepted values.
  "values": [#Text, ...#Text]
  // [M] Meaning for every value.
  "meanings": [string]: #Text
  // [M] Allowed transition predicates or not a state machine.
  "transition-rules": [...#Text]
  // [M] Provenance classification.
  "origin": #DefinitionOrigin
  // [M] Definition source or authorized completion.
  "source": #Ref
  // [M] Change the governing enum revision and all affected consumers before admitting another value.
  "extension-rule": #Text
})
// Semantic rule: Every listed value has exactly one semantic meaning; filtered applicability projections reference their parent set.
// Semantic rule: A project-specific domain such as CRITICALITY_DOMAIN resolves to a nonempty distinct value list with exactly one meaning per value, its actual authority/source and governing revision. A shared domain is referenced without a local competing copy; no invented default or member is inferred from example records.

// FILE_BINDING: Resolve one logical file role to one canonical file or bounded module set.
// Owner: PROJECT CONTRACT / manifest.txt.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// GUARDED_WORD: Map a non-canonical input spelling to the existing canonical concept.
// Owner: GUARDED-WORD in the consuming project's bound terminology file.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#GUARDED_WORD: close({
  // [M] Observed typo, legacy spelling or prohibited competing wording.
  "input-form": #Text
  // [M] Existing intended term.
  "canonical-term-ref": #Ref
  // [M] Context in which this mapping preserves meaning.
  "condition": #Text
  // [M] Typo, supersession or ambiguity resolution supported by source.
  "reason": #Text
})

// INVARIANT: State one condition preserved throughout its applicability scope.
// Owner: invariants.txt or one uniquely owned local INVARIANTS section in the scoped model, protocol or terminology document; inherited sections contain references only.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#TERMINOLOGY_RECORD: #FILE_METADATA | #INVARIANT | #ABBREVIATION | #TERM | #RECORD_INDEX_ENTRY | #ENUM_DEFINITION | #GUARDED_WORD
