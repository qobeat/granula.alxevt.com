// Schema for references/templates/project-tasks.txt
package gmdefinitions

// ACTIVITY: Group the registered TASKS of one PROJECT under exactly one REQUIREMENT.
// Owner: project-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/schedule/logic.txt; OWNER request 2026-11-26
#ACTIVITY: close({
  // [M] Stable identity of the PROJECT/REQUIREMENT activity.
  "activity-id": #ActivityID
  // [M] PROJECT locator resolved through the canonical PROJECT record.
  "project-slug": #ID
  // [M] Slug of exactly one canonical REQUIREMENT.
  "requirement-slug": #ID
})
// Semantic rule: Keep exactly one ACTIVITY for each PROJECT and REQUIREMENT identity.
// Semantic rule: Keep each activity-id unique in the PROJECT ignoring letter case; reference it only in its own letter case.
// Semantic rule: Preserve the ACTIVITY and earlier TASKS when the REQUIREMENT revision changes.
// Semantic rule: Keep ACTIVITY free of independently writable execution state.
// Semantic rule: Resolve progress through its canonical TASKS.
// Semantic rule: Store this record in the consuming project's project-tasks.txt binding under this GM template profile.

// ActivityID: An activity-id matching #ActivityToken in full.
#ActivityID: #ID & =~"^\(#ActivityToken)$"

// TASK: Retain one admitted INTENT's planning unit, current observed execution state, result and source ancestry.
// Owner: project-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; OWNER request 2026-11-26; OWNER TASK-state decision 2026-11-21 as retrieved by Personal Context; CURRENT-STATUS-INPUT:2026-11-26

// TASK: Retain one admitted INTENT's planning unit, current observed execution state, result and source ancestry.
// Owner: project-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; OWNER request 2026-11-26; OWNER TASK-state decision 2026-11-21 as retrieved by Personal Context; CURRENT-STATUS-INPUT:2026-11-26
#TASK: close({
  // [M] Observed terminal time; use the established empty value until observed.
  "endtime": #Time | ""
  // [M] Stable TASK identity preserved across updates and reopening.
  "task-id": #ID
  // [M] Current TASK state: actual null, in progress, done or failed under the latest OWNER domain.
  "state": #TaskStatus
  // [M] Immutable original task instruction and source references; link exact criteria and governing REQUIREMENT revision.
  "directive": #Text
  // [M] Observed contribution of this TASK; keep empty before an outcome exists.
  "actual-outcome": string
  // [M] Current TASK failure explanation and required resolution; nonempty only for state failed, otherwise the empty string.
  "FailStatusInfo": string
  // [M] Exactly one parent ACTIVITY; mandatory for every new record.
  "activity-id": #ActivityID
  // [M] Exactly one original admitted INTENT; resolve its REQUEST to the PROJECT.
  "intent-id": #ID
  // [M] Current processing SESSION; retain earlier association through history.
  "session-id": #ID
  // [M] THREAD containing the canonical source INTENT.
  "thread-id": #ID
  // [O] Ordered preserved prior TASK snapshots and actual authority for each admitted resumption.
  "reopens"?: [...#TASK_REOPEN]
})
// Semantic rule: Resolve the TASK PROJECT through its original INTENT and REQUEST; preserve that original ancestry on replay.
// Semantic rule: Place the TASK in the ACTIVITY of its governing REQUIREMENT.
// Semantic rule: Move from null to in progress only after actual execution or assessment starts.
// Semantic rule: Move to done only after every applicable criterion has current PASS evidence.
// Semantic rule: Move to failed only from observed terminal failure. For a WORK-backed TASK, publish failed only with current-cycle terminal WORK FAIL under the governing recovery procedure; an intermediate ATTEMPT FAIL does not terminate the TASK.
// Semantic rule: Record the actual terminal outcome, FailStatusInfo and observed endtime together; do not derive completion time from later reporting.
// Semantic rule: An actual withdrawal or cancellation instruction stops covered dispatch through its original authority/source. Retain that source and factual progress without adding a state, disposition record or invented failure.
// Semantic rule: Before authorized reopening, append TASK_REOPEN and retain the previous state, result, time and FailStatusInfo.
// Semantic rule: Resolve prerequisite TASKS and reject dependency cycles; stopped work does not satisfy its promised outcome.
// Semantic rule: Reference INTENT AIM and ISC instead of copying them into TASK fields.
// Semantic rule: Before a CHANGE dispatch, resolve the exact governing REQUIREMENT revision, applicable APPROVED baseline and existing implementation/publication authority. A PROPOSED statement or allocation is not implementation authority.
// Semantic rule: Requirement lifecycle decisions resolve actual governing authority and LIFECYCLE_RECORD. TASK/WORK publication cannot impersonate approval or change the lifecycle.
// Semantic rule: FailStatusInfo is required TEXT: when state is failed, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// TASK_REOPEN: Preserve the preceding TASK result and authority before a terminal or withdrawn TASK resumes.
// Owner: project-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; OWNER request 2026-11-26; OWNER TASK-state decision 2026-11-21 as retrieved by Personal Context; CURRENT-STATUS-INPUT:2026-11-26

// TASK_REOPEN: Preserve the preceding TASK result and authority before a terminal or withdrawn TASK resumes.
// Owner: project-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; OWNER request 2026-11-26; OWNER TASK-state decision 2026-11-21 as retrieved by Personal Context; CURRENT-STATUS-INPUT:2026-11-26
#TASK_REOPEN: close({
  // [M] Exact actual TASK state before this resumption, including null when that was its recorded value.
  "prior-state": #TaskStatus
  // [M] Previously observed terminal time, or its original unset value.
  "prior-endtime": #Time | ""
  // [M] Previously recorded actual TASK outcome.
  "prior-outcome": string
  // [M] Existing OWNER request or delegated authority authorizing resumption.
  "approval": #Ref
  // [M] Exact preceding TASK FailStatusInfo snapshot: nonempty when prior-state is failed; empty for every other prior-state.
  "FailStatusInfo": string
  // [M] Admitted INPUT that authorizes this resumption.
  "source-input-ref": #Ref
  // [M] Observed time of the admitted resumption.
  "reopened-at": #Time
})
// Semantic rule: Append the preceding TASK state, endtime, outcome and FailStatusInfo before changing the current projection.
// Semantic rule: Resume terminal work, or work stopped by an actual governing source, only under the admitted resumption authority. Preserve both sources through their original references; no separate disposition record is introduced.
// Semantic rule: Use existing qualifying authority without requesting duplicate approval. Keep the actual resumption source-input-ref and approval reference.
// Semantic rule: Retain earlier WORK, ATTEMPT, CHECK_RESULT and structured failure versions; increase the derived WORK cycle after each recorded reopening.
// Semantic rule: After retaining the prior snapshot, set current TASK state to null and reset current-cycle endtime, actual-outcome and FailStatusInfo to their established empty values. An actual later start moves it to in progress.
// Semantic rule: Keep task-id, original intent-id, thread-id and original directive unchanged. Update session-id only from an actually known SESSION.
// Semantic rule: TASK.reopens is the single ordered inline history; a REOPEN HISTORY section is its projection, not another writable copy.
// Semantic rule: FailStatusInfo is required TEXT: when prior-state is failed, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// WORK: Prescribe one TASK cycle's original execution and verification directives, criteria reference and current result projection.
// Owner: project-works.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PROJECT_TASKS_RECORD: #FILE_METADATA | #ACTIVITY | #TASK | #TASK_REOPEN | #RECORD_INDEX_ENTRY
