// Schema for references/templates/project-works.txt
package gmdefinitions

// WORK: Prescribe one TASK cycle's original execution and verification directives, criteria reference and current result projection.
// Owner: project-works.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26
#WORK: close({
  // [M] TASK identity followed by /work- and its one-based reopen-cycle number.
  "work-id": #ID
  // [M] Exactly one parent TASK.
  "task-id": #ID
  // [M] Immutable original execution directive or exact reference to its canonical text.
  "execution-directive": #Text
  // [M] Immutable original verification directive or exact reference to its canonical text.
  "verification-directive": #Text
  // [M] Exact source TASK criteria at the governed revision.
  "criteria": #Ref
  // [M] Terminal WORK result PASS or FAIL, or actual null while no terminal result is established; WorkStatus is an exact STATUS alias.
  "status": #WorkStatus | null
  // [M] Terminal WORK failure explanation and required resolution; nonempty for status FAIL, empty for PASS or null.
  "FailStatusInfo": string
})
// Semantic rule: Register real WORK before dispatch; registration does not authorize implementation.
// Semantic rule: At registration derive work-id from task-id and one plus the then-recorded reopen count. Keep that WORK identity when later reopenings increase the count; work-id is DATA, not a path.
// Semantic rule: Preserve original execution and verification directives after corrective attempts.
// Semantic rule: Use null until this WORK has a terminal result. Actual authority withdrawal stops dependent dispatch but does not invent FAIL.
// Semantic rule: Publish terminal WORK result with its TASK projection atomically only for the current derived cycle; recheck the TASK revision and reopen count immediately before publication.
// Semantic rule: For that current cycle, map WORK PASS to TASK done and WORK FAIL to TASK failed. Historical WORK outcomes never overwrite the current TASK projection.
// Semantic rule: Read back canonical projections before refreshing current-tasks.txt.
// Semantic rule: An ATTEMPT FAIL within the permitted correction loop leaves WORK status null and the started TASK in progress; keep their FailStatusInfo empty while the failed ATTEMPT retains its own explanation/evidence.
// Semantic rule: In the inherited GM WORK form contract, EXECUTION or VERIFICATION failure under the third corrective directive ends the correction loop with WORK FAIL and the last actual failure evidence. An unexecuted check or unmet authority alone does not establish terminal WORK failure.
// Semantic rule: Before CHANGE dispatch resolve exact governing approval, current authority and directive scope through TASK and contract.
// Semantic rule: Current WORK is TASK.task-id followed by /work- and 1 + count(TASK.reopens), with absent reopens treated as empty. Reconcile a stale cycle before changing TASK state or result fields.
// Semantic rule: FailStatusInfo is required TEXT: when status is FAIL, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// ATTEMPT: Append one actual execution or verification of one WORK under its issued directive.
// Owner: worklog.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PROJECT_WORKS_RECORD: #FILE_METADATA | #WORK | #RECORD_INDEX_ENTRY
