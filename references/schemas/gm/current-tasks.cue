// Schema for references/templates/current-tasks.txt
package gmdefinitions

// CURRENT_TASKS: Render the tasks selected for the current BUILD from canonical project records.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task-ledger.txt; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26
#CURRENT_TASKS: close({
  // [M] Fixed derived-view identity.
  "view-kind": "CURRENT-TASKS"
  // [M] Explicit selection condition identifying which TASKS belong to the current view.
  "scope": #Text
  // [M] Current BUILD or candidate selection context.
  "build-ref": #Ref
  // [M] Exact canonical source identities used to render the view.
  "sources": [#CURRENT_TASK_SOURCE, ...#CURRENT_TASK_SOURCE]
  // [M] Observed view generation time.
  "generated-at": #Time
  // [M] Selected current TASK snapshots; an empty view is valid when the selection is empty.
  "rows": [...#CURRENT_TASK_ROW]
})
// Semantic rule: Read ACTIVITY and TASK data from project-tasks.txt.
// Semantic rule: Use the admitted BUILD scope instead of an implicit global unfinished-task query.
// Semantic rule: Include or exclude terminal TASKS and work stopped by actual governing authority according to the stated selector.
// Semantic rule: Refresh after canonical publication and confirm row equality at the pinned source.
// Semantic rule: Do not treat a view refresh as TASK execution or acceptance.
// Semantic rule: Rows preserve both the canonical state and its FailStatusInfo. Null is a real absent result/state value, not the string "null" or an invented success.

// ACTION: Record an actual bounded operation within an ATTEMPT without a second execution-state machine.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt

// CURRENT_TASK_ROW: Render one canonical TASK's observed state within the selected BUILD scope.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26
#CURRENT_TASK_ROW: close({
  // [M] Identity of the canonical TASK in the selected source.
  "task-id": #ID
  // [M] Read-only current TASK state from the pinned canonical source, including actual null.
  "state": #TaskStatus
  // [M] Exact read-only TASK.FailStatusInfo at the pinned source revision; nonempty for failed and empty otherwise.
  "FailStatusInfo": string
})
// Semantic rule: Resolve each unique task-id to one canonical TASK at the selected source revision.
// Semantic rule: Copy state and FailStatusInfo exactly from that source; do not independently diagnose, repair or alter the TASK through this view.
// Semantic rule: Resolve dispatch authority separately from the actual governing source. A rendered row supplies no permission.
// Semantic rule: FailStatusInfo is required TEXT: when state is failed, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// CURRENT_TASKS: Render the tasks selected for the current BUILD from canonical project records.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task-ledger.txt; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26

// CURRENT_TASK_SOURCE: Pin one canonical source used to render a current-task view.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue
#CURRENT_TASK_SOURCE: close({
  // [M] Canonical source file locator.
  "path": #Ref
  // [C] Exact immutable source revision used for rendering. Condition: Require revision or sha256; retain both only when they identify the same source bytes.
  "revision"?: #Text
  // [C] Existing SHA-256 digest of the exact source bytes, written as 64 lowercase hexadecimal characters, when the view source is pinned by digest. Condition: Require revision or sha256; do not introduce or compute a hash merely to populate this optional alternative.
  "sha256"?: #Text
})
// Semantic rule: Bind the view to exact source content before claiming it current.
// Semantic rule: Require at least one immutable revision or existing exact digest.
// Semantic rule: Resolve conflicting source identifiers before rendering.
// Semantic rule: Keep source references read-only in the rendered view.
// Semantic rule: A supplied sha256 value has exactly 64 characters from 0-9 and a-f. This format requirement does not require calculating a digest when a valid immutable revision is already supplied.

// CURRENT_TASK_ROW: Render one canonical TASK's observed state within the selected BUILD scope.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26

// Allowed decoded records for this file role.
#CURRENT_TASKS_RECORD: #FILE_METADATA | #CURRENT_TASKS | #CURRENT_TASK_SOURCE | #CURRENT_TASK_ROW
