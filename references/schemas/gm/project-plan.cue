// Schema for references/templates/project-plan.txt
package gmdefinitions

// MILESTONE: Specify a planned observable outcome or decision checkpoint.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26
#MILESTONE: close({
  // [M] Stable checkpoint identity.
  "milestone-id": #ID
  // [M] Parent PROJECT_PLAN.
  "plan-ref": #Ref
  // [O] Canonical owning-phase relationship when applicable; the phase must belong to the same plan and PROJECT.
  "phase-ref"?: #Ref
  // [M] Readable checkpoint name.
  "name": #Text
  // [M] Single observable intended checkpoint result.
  "expected-outcome": #Text
  // [M] Canonical criteria deciding checkpoint attainment.
  "criteria-refs": [#Ref, ...#Ref]
  // [M] TASK contributions required by this checkpoint.
  "task-refs": [...#Ref]
  // [O] Explicitly planned deadline, only when supplied or authorized.
  "target-time"?: #Time
  // [O] Actual recorded checkpoint decision, when it exists.
  "decision-ref"?: #Ref
})
// Semantic rule: Do not infer attainment from a date, task count or commit alone.
// Semantic rule: Resolve the actual checkpoint decision and supporting CHECK_RESULT evidence.
// Semantic rule: Keep planned target-time distinct from observed completion time.
// Semantic rule: Do not add an independently editable milestone execution status.
// Semantic rule: PLAN_PHASE.milestone-refs is a derived index of this relationship. Updating that index does not move a milestone.

// PLAN_ALLOCATION: Assign an existing TASK to a planned actor, resources and optional schedule.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26

// PLAN_ALLOCATION: Assign an existing TASK to a planned actor, resources and optional schedule.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26
#PLAN_ALLOCATION: close({
  // [M] Stable allocation identity.
  "allocation-id": #ID
  // [M] Parent PROJECT_PLAN.
  "plan-ref": #Ref
  // [M] Canonical TASK being planned.
  "task-ref": #Ref
  // [O] Canonical TASK-to-phase assignment for this allocation; the phase must belong to the same plan and PROJECT.
  "phase-ref"?: #Ref
  // [O] Assigned ACTOR or ROLE, only when actually allocated.
  "actor-ref"?: #Ref
  // [M] Available or planned resources; empty when no additional allocation applies.
  "resource-refs": [...#Ref]
  // [O] Explicit prospective starting time.
  "planned-start"?: #Time
  // [O] Explicit prospective ending time.
  "planned-end"?: #Time
  // [M] Request or planning decision authorizing the allocation.
  "source-ref": #Ref
})
// Semantic rule: Resolve task-ref to exactly one registered TASK.
// Semantic rule: Keep planned times separate from TASK endtime and ACTION observations.
// Semantic rule: Do not infer execution authority merely from an assignment.
// Semantic rule: Use existing delegated authority within its scope.
// Semantic rule: Require planned-end to follow planned-start when both are present.
// Semantic rule: PLAN_PHASE.task-refs is derived from these CANONICAL allocations. ACTIVITY grouping is resolved through the allocated TASK's activity-id rather than an invented ACTIVITY allocation field.

// PLAN_DEPENDENCY: State the prerequisite result required before a dependent TASK may execute.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/schedule/logic.txt

// PLAN_DEPENDENCY: State the prerequisite result required before a dependent TASK may execute.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/task.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/schedule/logic.txt
#PLAN_DEPENDENCY: close({
  // [M] Stable prerequisite-edge identity.
  "dependency-id": #ID
  // [M] Parent PROJECT_PLAN.
  "plan-ref": #Ref
  // [M] TASK expected to supply the prerequisite result.
  "predecessor-task-ref": #Ref
  // [M] TASK whose dependent dispatch is constrained.
  "successor-task-ref": #Ref
  // [M] Canonical required contribution or result.
  "required-outcome-ref": #Ref
  // [M] Canonical condition deciding whether the prerequisite is met.
  "condition-ref": #Ref
})
// Semantic rule: Reject a dependency from a TASK to itself.
// Semantic rule: Reject cycles in the admitted prerequisite graph.
// Semantic rule: Dispatch dependent work only after current evidence satisfies condition-ref.
// Semantic rule: Do not infer prerequisite satisfaction from cancelled or merely closed work.
// Semantic rule: Continue unrelated authorized TASKS while one dependency is unmet.

// CURRENT_TASK_SOURCE: Pin one canonical source used to render a current-task view.
// Owner: current-tasks.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/area-management.cue

// PLAN_PHASE: Define a bounded temporal part of the project plan and its entry and exit conditions.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26
#PLAN_PHASE: close({
  // [M] Stable phase identity within its project plan.
  "phase-id": #ID
  // [M] Parent PROJECT_PLAN.
  "plan-ref": #Ref
  // [M] Human-readable phase name.
  "name": #Text
  // [M] Presentation order; dependencies determine admissible execution.
  "sequence": #Positive
  // [M] One planned outcome of this phase.
  "purpose": #Text
  // [O] Mapped local lifecycle phase when the phase serves one of the defined five values.
  "lifecycle-phase"?: #LifecyclePhase
  // [O] Technical process served by this phase when a single value applies.
  "engineering-process"?: #EngineeringProcess
  // [M] Conditions checked before the dependent work begins.
  "entry-criteria-refs": [#Ref, ...#Ref]
  // [M] Conditions used to decide the phase's completed contribution.
  "exit-criteria-refs": [#Ref, ...#Ref]
  // [M] Derived unique TASK index from this plan's PLAN_ALLOCATION records whose phase-ref resolves to this phase; not an independently writable membership list.
  "task-refs": [...#Ref]
  // [M] Derived unique MILESTONE index from records whose phase-ref resolves to this phase; not an independently writable membership list.
  "milestone-refs": [...#Ref]
})
// Semantic rule: Keep local plan phases distinct from lifecycle stages and TASK states.
// Semantic rule: Derive phase progress from TASK and CHECK_RESULT evidence.
// Semantic rule: Do not create an independently editable phase completion status.
// Semantic rule: Require each referenced TASK to resolve in the governed PROJECT.
// Semantic rule: Permit a phase to refer to several engineering processes through its TASKS instead of fabricating one inaccurate value.
// Semantic rule: PLAN_ALLOCATION owns each task-to-phase assignment; MILESTONE.phase-ref owns each milestone-to-phase assignment. Rebuild these phase indexes from those relations and reject conflicting independently edited membership.
// Semantic rule: Resolve each contributing allocation and milestone to this same plan and PROJECT; de-duplicate index references without deleting canonical relationship records.

// MILESTONE: Specify a planned observable outcome or decision checkpoint.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26

// PROJECT_PLAN: Define the durable project plan through phase, milestone, task-allocation and dependency references.
// Owner: project-plan.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26
#PROJECT_PLAN: close({
  // [M] Stable identity of the durable project plan.
  "plan-id": #ID
  // [M] Exactly one governed PROJECT.
  "project-id": #ID
  // [M] Bounded planned outcome and planning horizon.
  "scope": #Text
  // [M] Source baseline from which planned work proceeds.
  "baseline-ref": #Ref
  // [M] Canonical desired project or product target.
  "target-ref": #Ref
  // [M] Ordered PLAN_PHASE records; empty only when no phase decomposition is useful.
  "phase-refs": [...#Ref]
  // [M] Planned decision or outcome checkpoints.
  "milestone-refs": [...#Ref]
  // [M] PLAN_ALLOCATION records assigning canonical TASK references.
  "allocation-refs": [...#Ref]
  // [M] PLAN_DEPENDENCY records connecting prerequisites to dependent TASKS.
  "dependency-refs": [...#Ref]
  // [M] OWNER requests and governed records establishing this plan.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: Keep TASK identity and observed state canonical in project-tasks.txt.
// Semantic rule: Keep WORK and ATTEMPT outcomes canonical in project-works.txt and worklog.txt.
// Semantic rule: Reference REQUIREMENTS, INTENTS and criteria instead of restating their obligations.
// Semantic rule: Retain this durable plan outside disposable candidate PLAN and ADD files.
// Semantic rule: Version prospective plan changes without rewriting actual execution history.
// Semantic rule: These planning-only fields retain their r3 COMPLETION provenance; the definitions do not establish actual plans, allocations or permissions.
// Semantic rule: When phase-refs is empty, retain the logical PHASES section with an explicit no-decomposition explanation in the plan scope; do not fabricate a phase merely to fill a template.
// Semantic rule: Each referenced phase, milestone, allocation and dependency belongs to this plan and resolves to its governed PROJECT. The parent reference lists are indexes of those canonical records.

// PLAN_PHASE: Define a bounded temporal part of the project plan and its entry and exit conditions.
// Owner: project-plan.txt
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26

// Allowed decoded records for this file role.
#PROJECT_PLAN_RECORD: #FILE_METADATA | #PROJECT_PLAN | #PLAN_PHASE | #PLAN_ALLOCATION | #PLAN_DEPENDENCY | #MILESTONE | #RECORD_INDEX_ENTRY
