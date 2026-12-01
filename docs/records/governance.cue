package gmdefinitions

// GRN additions to the gm work model (@gm/references/schemas/), copied from qobeat/gpt-cursor-mcp docs/records/governance.cue without its MESSAGE LEDGER record TASK_LINKS (OWNER GRN-IN-03).
// Origin in GCM: OWNER GCM-IN-56 (current-tasks columns Who:Work, blocker, QUESTION, WAIT-TIME; the work-thread report fields); GCM-IN-57 (gm is the model).
// gm #CURRENT_TASK_ROW, #WORK and #ATTEMPT stay unchanged; nothing here adds a TASK, WORK or ATTEMPT field.

// CURRENT_TASK_ASSIGNMENT: Show who holds one current TASK, what it waits on and for how long.
// Owner: current-tasks.txt section 5 ASSIGNMENTS; writer: the PM.
#CURRENT_TASK_ASSIGNMENT: close({
	// [M] task-id of the gm #CURRENT_TASK_ROW in the same file that this row extends.
	"task-id": #ID
	// [M] Pull request number of the TASK's current WORK, or "-" when there is none.
	"pr": #Text
	// [M] The EngineeringProcess the TASK serves.
	"type": #EngineeringProcess
	// [M] "<ROLE>: <work-id>" of the current WORK, or "<ROLE>: not handed off" while project-works.txt has no WORK for the TASK.
	"who-work": #Text
	// [O] Title of the project THREAD that holds the TASK's current WORK; the activity-task report reads its tasks column from it (OWNER GRN-IN-22).
	"thread"?: #Text
	// [M] Time since the holder started waiting, HH:MM:SS, or UNKNOWN when no start time is recorded.
	"wait-time": =~"^([0-9]{2}:[0-9]{2}:[0-9]{2}|UNKNOWN)$"
	// [C] ROLE, and its TASK, that the holder waits on. Condition: the TASK waits on another ROLE.
	B="blocked-by"?: #Text
	// [C] The one question whose answer ends the wait. Condition: blocked-by is present.
	"question"?: #Text
	if B != _|_ {"question": #Text}
})
// Semantic rule: The task-id resolves to one #CURRENT_TASK_ROW of the same view; the state stays in that gm row only.
// Semantic rule: Derive who-work from the TASK directive's ROLE and project-works.txt; write UNKNOWN or "not handed off", never a guess.
// Semantic rule: An assignment grants no dispatch authority.

// DEV_LEAD_REPORT: Report the DEV-LEAD's actual work state in its work THREAD.
// Owner: the DEV-LEAD's work THREAD (AGENTS.md Roles); not a repository file.
#DEV_LEAD_REPORT: close({
	// [M] Observed report time with offset.
	"report-at": #Time
	// [M] The build the report is about.
	"build-ref": close({
		// [M] Repository and commit, as <owner>/<repo>@<sha>.
		"repo-sha": =~"^[^@ ]+/[^@ ]+@[0-9a-f]{7,40}$"
		// [M] Product version of that commit, as in product-contract.txt PROJECT current.
		"version": #Text
	})
	// [M] What runs now: work-id and the step, or "nothing".
	"running-now": #Text
	// [M] work-ids whose WORK record changed since the last report.
	"changed-work": [...#ID]
	// [M] "<work-id>#<attempt-no>" of ATTEMPTs appended to the WORKLOG FILES (project-contract.txt WORK FILES) since the last report.
	"new-attempts": [...#Text]
	// [M] Current blockers, each with the ROLE that can remove it.
	"blockers": [...#Text]
	// [M] The next step.
	"next": #Text
	// [M] Observed deviations, gaps or contradictions found since the last report, each with its evidence; empty when none.
	"findings": [...#Text]
})
// Semantic rule: Post one every 5 minutes while a WORK of the DEV-LEAD has status null, and at once when a WORK or ATTEMPT changes.
// Semantic rule: With no change in 5 minutes, post the line "no change, <current step>, <build-ref>" in place of a record.
// Semantic rule: Report observed facts only; an unexecuted check is null, never PASS.
