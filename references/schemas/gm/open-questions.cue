// Schema for references/templates/open-questions.txt
package gmdefinitions

// QUESTION: Preserve one actual question, its answer and promoted decision references.
// Owner: open-questions.txt.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/open-question-entries.txt
#QUESTION: close({
  // [M] Stable question identity.
  "question-id": #ID
  // [M] Project boundary.
  "project-id": #ID
  // [M] Actual resolvable source locator, or null when no source is available.
  "source": #Ref | null
  // [M] Actual addressed owner, agent or role.
  "respondent": #Text
  // [M] Exact question or faithful self-contained restatement.
  "question": #Text
  // [M] Observed pending/answered/withdrawn/unresolved situation in prose; not TASK state.
  "disposition": #Text
  // [O] Actual answer, only when evidenced.
  "answer"?: #Text
  // [C] Actual sources supporting the answer and its authority; a locator may equal source when that same source contains the actual answer. Condition: answer is present; omit when no answer is evidenced
  "answer-evidence"?: [#Ref, ...#Ref]
  // [O] Existing related TASK; do not fabricate one.
  "linked-task"?: #Ref
  // [O] Canonical requirement, DESIGN, ADR or other record receiving normative content.
  "promoted-to"?: [...#Ref]
  // [M] Supported next step and responsible actor, or explicit none.
  "next-action": #Text
  // [C] Observed reason a source cannot be supplied; this is not a fabricated locator. Condition: source is null
  "source-unavailable-reason"?: #Text
})
// Semantic rule: Retain answered questions and their evidence.
// Semantic rule: Do not create a second TASK state store or an extra approval gate.
// Semantic rule: Do not impose a new closed question status enum where the latest source explicitly uses factual prose.
// Semantic rule: When source is null, record source-unavailable-reason and do not infer approval from the unsourced assertion.
// Semantic rule: When answer is present, retain at least one actual answer-evidence source. Otherwise omit answer and state no answer evidenced in factual disposition; never fabricate approval.
// Semantic rule: A promoted canonical record retains the actual answer/decision provenance through its own source binding; QUESTION disposition does not grant approval or a new authority.

// QUESTION_UPDATE: Append a sourced material correction without erasing the earlier answer.
// Owner: open-questions.txt UPDATE HISTORY.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// QUESTION_UPDATE: Append a sourced material correction without erasing the earlier answer.
// Owner: open-questions.txt UPDATE HISTORY.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#QUESTION_UPDATE: close({
  // [M] Existing question.
  "question-id": #Ref
  // [M] Actual update time.
  "updated-at": #Time
  // [M] New evidence or owner decision.
  "source-ref": #Ref
  // [M] Changed factual answer/disposition and reason.
  "change": #Text
  // [O] Affected normative records.
  "promoted-to"?: [...#Ref]
})

// Allowed decoded records for this file role.
#OPEN_QUESTIONS_RECORD: #FILE_METADATA | #SCOPE_DESCRIPTION | #QUESTION | #QUESTION_UPDATE | #RECORD_INDEX_ENTRY
