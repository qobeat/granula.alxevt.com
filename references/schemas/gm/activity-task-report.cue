// Schema for references/templates/activity-task-report.txt
package gmdefinitions

// ReportMode: The report mode; the TEMPLATE names the rows REGULAR omits.
#ReportMode: "REGULAR" | "FULL"

// ReportStatus: A TASK STATE in English, or waiting PO.
#ReportStatus: "not-started" | "in progress" | "done" | "failed" | "waiting PO"

// ReportSemver: The <id> of a "Release <id>" MILESTONE: <MAJOR>.<MINOR>.<PATCH> or gov-<N>; or "-".
#ReportSemver: =~"^(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)$" | =~"^gov-[1-9][0-9]*$" | "-"

// ReportBrief: At most 8 words.
#ReportBrief: #Text & =~"^[^ ]+( [^ ]+){0,7}$"

// ACTIVITY_TASK_REPORT: One rendered report MESSAGE of one PROJECT.
// Owner: activity-task-report.txt
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#ACTIVITY_TASK_REPORT: close({
  // [M] REGULAR or FULL.
  "mode": #ReportMode
  // [M] Observed render time in the header time-zone.
  "rendered-at": #Time
  // [M] Slug of the reported PROJECT.
  "project-slug": #ID
  // [M] PROJECT.current at the first SOURCE REVISION.
  "version": #Text
  // [M] Each REPOSITORY REVISION read; the first holds the PROJECT PLAN.
  "sources": [#CURRENT_TASK_SOURCE, ...#CURRENT_TASK_SOURCE]
  // [M] ACTIVITY rows in TEMPLATE order.
  "activities": [...#REPORT_ACTIVITY_ROW]
  // [M] TASK rows in TEMPLATE order.
  "tasks": [...#REPORT_TASK_ROW]
  // [M] Active THREAD rows read at render time.
  "threads": [...#REPORT_THREAD_ROW]
  // [M] One comment per TASK row, in TASKS order.
  "comments": [...#REPORT_COMMENT]
  // [M] Needs PO entries, each RTO IDENTIFIER once; empty renders as "none".
  "needs-po": [...#Text]
})
// Semantic rule: Derive every cell from its RECORD at the listed SOURCES.

// REPORT_ACTIVITY_ROW: One ACTIVITY in the report.
// Owner: activity-task-report.txt
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#REPORT_ACTIVITY_ROW: close({
  // [M] ACTIVITY.activity-id.
  "act-id": #ActivityID
  // [M] PROJECT.repo of the ACTIVITY's PROJECT, or "-".
  "repo": #Ref
  // [M] REQUIREMENT requirement-id, or UNRESOLVED.
  "req-id": #ID
  // [M] Distinct semver cells of its TASK rows in TEMPLATE order; empty renders as "-".
  "semver": [...#ReportSemver]
  // [M] At most 8 words naming the REQUIREMENT.
  "brief": #ReportBrief
  // [M] Derived from its TASK STATES; never waiting PO.
  "status": #ReportStatus & !="waiting PO"
})

// REPORT_TASK_ROW: One TASK in the report.
// Owner: activity-task-report.txt
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#REPORT_TASK_ROW: close({
  // [M] TASK.task-id.
  "task-id": #ID
  // [M] TASK.activity-id.
  "act-id": #ActivityID
  // [M] MESSAGE IDENTIFIER from message-source, pre-ledger, or "-".
  "msg-id": #ID
  // [M] The <id> of the "Release <id>" MILESTONE whose task-refs hold the TASK, or "-".
  "semver": #ReportSemver
  // [M] At most 8 words summarizing TASK.directive.
  "brief": #ReportBrief
  // [M] TASK.state 1:1, or waiting PO.
  "status": #ReportStatus
})

// REPORT_THREAD_ROW: One active THREAD in the report.
// Owner: activity-task-report.txt
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#REPORT_THREAD_ROW: close({
  // [M] Title part before the first " · ", or "-".
  "semver": #ReportSemver
  // [M] Title part after the first " · ", or the whole title.
  "thread-name": #Text
  // [M] Ascending task-ids; empty renders as "-".
  "tasks": [...#ID]
  // [M] "<ROLE> (<ref>)" entries, then unanswered RTO IDENTIFIERS; empty renders as "none".
  "blockers": [...#Text]
})

// REPORT_COMMENT: One comment paragraph of a TASK row.
// Owner: activity-task-report.txt
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#REPORT_COMMENT: close({
  // [M] task-id of its TASK row.
  "task-id": #ID
  // [M] At most 30 words from one RECORD.
  "text": #Text & =~"^[^ ]+( [^ ]+){0,29}$"
})

// ACTIVITY_TASK_REPORT_BINDING: The SOURCES of one consumer for the report.
// Owner: The one RECORD carrier that the consumer's PROJECT-CONTRACT names.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-29
#ACTIVITY_TASK_REPORT_BINDING: close({
  // [O] IANA time-zone of rendered-at.
  "time-zone"?: #Text
  // [M] Label written after the render time.
  "zone-label": #Text
  // [O] RULE giving a REQUIREMENT IDENTIFIER for a requirement-slug with no REQUIREMENT RECORD.
  "requirement-rule"?: #Ref
  // [M] SOURCE of the MESSAGE IDENTIFIER of a TASK INTENT.
  "message-source": #Ref
  // [M] SOURCE naming the ACTOR of each TASK, the BLOCKER it waits on and each withdrawal INSTRUCTION of a part of its directive.
  "assignment-source": #Ref
  // [M] PROJECT.repo VALUES whose semver cells are gov-<N>; every other repo takes <MAJOR>.<MINOR>.<PATCH>.
  "governance-repos": [...#Ref]
  // [M] THREAD list read at render time.
  "thread-source": #Ref
  // [M] The consumer RULE naming the TASKS that mode REGULAR omits.
  "regular-rule": #Ref
})

// Allowed decoded records for this file role.
#ACTIVITY_TASK_REPORT_RECORD: #ACTIVITY_TASK_REPORT | #ACTIVITY_TASK_REPORT_BINDING
