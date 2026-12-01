// Schema for references/templates/worklog.txt
package gmdefinitions

// ACTION: Record an actual bounded operation within an ATTEMPT without a second execution-state machine.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt
#ACTION: close({
  // [M] Stable identity of the observed operation.
  "action-id": #ID
  // [M] Parent WORK identity.
  "work-id": #ID
  // [M] Reserved ATTEMPT association.
  "attempt-no": #Positive
  // [M] Observed ordering within the ATTEMPT.
  "sequence": #Positive
  // [M] Primary intended outcome class using the existing ACTION/INTENT AIM set.
  "aim": #IntentAim
  // [M] Actual performer or runtime actor.
  "actor-ref": #Ref
  // [M] Concrete operation actually attempted.
  "operation": #Text
  // [M] Exact target of the operation.
  "target-ref": #Ref
  // [M] Observed operation start.
  "started-at": #Time
  // [O] Observed operation end, only when available.
  "ended-at"?: #Time
  // [M] Actual input artifacts and records.
  "input-refs": [...#Ref]
  // [M] Actual outputs; empty when none was produced.
  "output-refs": [...#Ref]
  // [M] Observed result or interruption condition.
  "result": #Text
  // [M] Attributable observation evidence.
  "evidence-refs": [#Ref, ...#Ref]
  // [C] Result record for an operation that performs a CHECK. Condition: Required when this ACTION claims a CHECK verdict.
  "check-result-ref"?: #Ref
})
// Semantic rule: Record observed operations instead of planned steps.
// Semantic rule: Retain partial effects when an operation is interrupted.
// Semantic rule: Use absent ended-at only when completion time is not observed.
// Semantic rule: Keep ACTION result separate from the TASK's overall outcome.
// Semantic rule: Do not add a separate writable ACTION status when times, observations and CHECK_RESULT suffice.
// Semantic rule: Persist this as an independently identified entry in its manifest-bound canonical carrier. When worklog.txt owns it, append it as a separate supporting entry referenced from ATTEMPT or other records; do not inject undeclared nested fields into ATTEMPT.

// EVIDENCE: Locate an attributable observation supporting a check or recorded outcome.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt

// ADD_DECISION: Preserve one actual independent bounded approval, refusal or revocation for an exact ADD and CHANGE_PACK revision tuple, separately from checks, requirement lifecycle and product acceptance.
// Owner: One project-manifest-bound immutable decision carrier outside both the temporary candidate plan and frozen product content. An existing worklog or supporting record carrier may own independently identified entries; plan fields and indexes hold references only.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/models/project-model-process.txt; CURRENT-STATUS-INPUT:2026-11-26
#ADD_DECISION: close({
  // [M] Stable identity of this actual immutable decision event; a pre-reserved locator is not yet an event or decision record.
  "decision-id": #ID
  // [M] Canonical locator and identity of the specific CHANGE-PLAN being assessed.
  "add-ref": #Ref
  // [M] Exact immutable ADD revision, including its unchanged reserved approval-ref, to which this decision applies.
  "add-revision": #Text
  // [M] Canonical CHANGE_PACK locator used for this decision.
  "change-pack-ref": #Ref
  // [M] Exact immutable CHANGE_PACK revision, binding its one TASK, complete normative revision set, governing manifest, scope and execution directive.
  "change-pack-revision": #Text
  // [M] Exact decision boundary and material exclusions, contained within the referenced ADD, CHANGE_PACK, TASK and actual delegated authority.
  "scope": #Text
  // [M] Actual approval, refusal or revocation event on this decision axis; no lifecycle, check-result or product-acceptance claim is implied.
  "outcome": #AddDecisionOutcome
  // [M] Actual actor identities responsible for authoring the assessed ADD revision, resolved from attributable authorship evidence rather than role labels alone.
  "author-refs": [#Ref, ...#Ref]
  // [M] Actual deciding actor. A qualifying APPROVE must be made by the governing PO or an authorized bounded SUBAGENT distinct from every ADD author.
  "decider-ref": #Ref
  // [M] Pinned or otherwise immutable source of the actual deciding actor's applicable bounded decision authority and role assignment; this record grants no authority by itself.
  "authority-ref": #Ref
  // [M] Attributable original decision communication or signed decision artifact that establishes this event, its actor and exact reviewed scope.
  "decision-source-ref": #Ref
  // [M] Actual time this immutable decision entry was recorded; it is not a substitute for an unknown historical decision time.
  "recorded-at": #Time
  // [O] Original decision time when evidenced by its source; omit rather than infer or backdate it.
  "decided-at"?: #Time
  // [M] Actual evidence supporting the scoped decision, exact revisions, author independence, authority and rationale; preserve original carriers and reference them.
  "evidence-refs": [#Ref, ...#Ref]
  // [O] Actual canonical CHECK_RESULT entries considered by the decider, when any exist. These remain check evidence and do not themselves constitute approval.
  "check-result-refs"?: [#Ref, ...#Ref]
  // [M] Attributable rationale for approval, refusal or revocation, including applicable limitations and any unavailable original timing evidence.
  "reason": #Text
  // [M] Previous immutable decision in this exact ADD/CHANGE_PACK revision-and-scope chain, or null for its first actual decision. For REVOKE this must identify the actual APPROVE being withdrawn.
  "previous-decision-ref": #Ref | null
})
// Semantic rule: All field names and the AddDecisionOutcome serialization are explicit COMPLETION choices. The source agreement supplies independent bounded approval, author distinction, exact ADD/pack revisions, scope and invalidation; it does not supply this field schema.
// Semantic rule: Create an ADD_DECISION only for an actual sourced event. Preparing a draft, reserving a locator, selecting a role, passing a check or writing approval language inside ADD does not create approval.
// Semantic rule: An early ADD draft may omit approval-ref. Before freezing a submission for review, reserve its external decision locator and write that reference into the ADD. Reservation creates no record, outcome or evidence.
// Semantic rule: Write the later actual independent decision at that reserved locator while leaving the reviewed ADD bytes unchanged. Do not add the locator after approval and then claim that the changed ADD has the approved revision.
// Semantic rule: Resolve the tuple through add-ref/add-revision, change-pack-ref/change-pack-revision and scope. The pinned CHANGE_PACK supplies the exact task, directive, governing manifest and normative revisions; do not maintain a second independently editable normative list in this decision.
// Semantic rule: Require the actual ADD change-pack-ref to resolve to the same pack revision evaluated by the decision. Decision scope must be compatible with, and no broader than, ADD scope, pack scope, TASK authority and the decider's bounded authority.
// Semantic rule: For APPROVE, resolve the actual deciding PO or authorized SUBAGENT from governing authority. Compare actual actor identities, including aliases, against all author-refs; a different label for the same actor is not independence.
// Semantic rule: Use source and evidence to establish authorship and the independent review of this exact ADD against its complete CHANGE_PACK. Neither the author's self-assessment nor a role declaration substitutes for the independent decision.
// Semantic rule: Existing qualifying approval may be reused within its evidenced exact scope and revisions. This schema adds no mandatory new permission request when an actual applicable decision already exists.
// Semantic rule: REFUSE grants no implementation authority and preserves the submitted plan, source and decision evidence. Do not coerce refusal into a REQUIREMENT lifecycle state or overwrite it later as APPROVE.
// Semantic rule: A resubmission after refusal uses a new frozen ADD revision with its own reserved decision locator and actual review. Preserve the earlier decision and its tuple; reference that history through actual sources without mutating it.
// Semantic rule: Append decision events immutably. previous-decision-ref forms an acyclic chain for the same exact ADD revision, CHANGE_PACK revision and decision scope; null means no earlier event in that tuple's chain.
// Semantic rule: For REVOKE, previous-decision-ref must resolve to the actual APPROVE being withdrawn, with the same ADD identity/revision, pack identity/revision and complete recorded scope. Require actual applicable withdrawal authority and its source; do not manufacture revocation merely because a revision changed.
// Semantic rule: Resolve the reserved decision locator and any later applicable revocation chain before dependent execution. An earlier APPROVE with a later effective REVOKE is historical evidence, not current authorization. Ambiguous concurrent successors cannot be resolved by silently choosing a timestamp.
// Semantic rule: A REFUSE or REVOKE record cannot serve as a qualifying approval. A later authorization requires a new actual independent decision and, when changing the frozen plan or its approval locator, a new reviewed ADD revision.
// Semantic rule: Evaluate current applicability before implementation and publication. A changed ADD, CHANGE_PACK, affected governing normative revision, execution directive, scope or decision-authority condition requires review and a new applicable decision for the changed tuple.
// Semantic rule: Derive staleness from the mismatched current inputs; preserve the historical decision unchanged. Unrelated work or an unrelated normative change does not automatically revoke decisions outside its affected scope.
// Semantic rule: Approval is only one prerequisite. Recheck actual TASK/WORK eligibility, current work cycle, actual withdrawal authority/source, governing requirement approval and the caller protocol's applicable gates before dispatch; do not restore stale authority by replaying an old decision.
// Semantic rule: This decision grants neither PRODUCT ACCEPTANCE nor GUARDED-AREA authority. Product acceptance, lifecycle recording and publication retain their own actual authority sources; no universal PO-only lifecycle writer or right to refuse OWNER is imported from an unapplied proposal.
// Semantic rule: A CHECK_RESULT supplies an actual check verdict or a null absent-result record with reason/source, not permission. Reference actual checks without duplicating their results or inventing an ATTEMPT merely to host this decision.
// Semantic rule: Keep the decision, its source, authority and evidence recoverable outside the temporary plan. Retain the final plan and pack revisions so closure or removal from active use cannot erase the decision's meaning.
// Semantic rule: For historical recording, keep recorded-at separate from decided-at. When the original event time is unavailable, omit decided-at and explain the limitation instead of treating the later recording time as the approval time.
// Semantic rule: Do not infer that authoring these definitions creates any real ADD, CHANGE_PACK, TASK, WORK, decision, execution, repository migration or deployment.

// ATTEMPT: Append one actual execution or verification of one WORK under its issued directive.
// Owner: worklog.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26
#ATTEMPT: close({
  // [M] Parent WORK identity.
  "work-id": #ID
  // [M] Ascending sequence reserved within the WORK.
  "attempt-no": #Positive
  // [M] Actual execution or verification classification.
  "kind": #AttemptKind
  // [M] Actual issued directive text or immutable reference; retain a corrective variant as issued.
  "directive": #Text
  // [M] Earlier failed ATTEMPT number in this WORK, or none.
  "corrects": "none" | #Positive
  // [M] Actual attempt verdict PASS or FAIL, or null when this observed attempt has no established verdict; an unexecuted planned check is not an ATTEMPT.
  "execution-status": #AttemptResult | null
  // [M] Inspectable actual result and provenance; links detailed ACTION and CHECK_RESULT records where applicable.
  "evidence": #Ref
  // [M] Observed ATTEMPT failure explanation and required resolution; nonempty for execution-status FAIL, empty for PASS or null.
  "FailStatusInfo": string
  // [C] Exact immutable structured FAIL_STATE_INFO version when this actual failed attempt has such detail; never a substitute for FailStatusInfo TEXT. Condition: Required when an actual FAIL_STATE_INFO detail record is bound to this FAIL; otherwise omitted. The governing recovery procedure determines any required detailed failure recording.
  "fail-state-info-ref"?: #Ref
  // [M] Observed finish time with time zone.
  "endtime": #Time
})
// Semantic rule: Use (work-id, attempt-no) as the unique ATTEMPT key; reserve its number and retain the actual receipt before dispatch. Only the confirmed holder dispatches.
// Semantic rule: Append at most one observed completed ATTEMPT per reserved key; reject conflicting content and preserve earlier journal bytes.
// Semantic rule: No ATTEMPT is fabricated for a planned, unavailable, prohibited or otherwise unexecuted check. Its CHECK_RESULT may instead record null directly in the bound carrier.
// Semantic rule: A null verdict is allowed only where this actual observed completed attempt has no established verdict. Preserve actual execution evidence and known endtime; if execution has not finished, retain its real reservation/ACTION/checkpoint instead of inventing a completed ATTEMPT.
// Semantic rule: Keep corrects equal to none for VERIFICATION; corrective EXECUTION references an earlier failed ATTEMPT in the same WORK.
// Semantic rule: Keep original scope, outcome and criteria across corrective directives; the inherited GM WORK form contract permits at most three corrective directives per WORK.
// Semantic rule: Rich failure detail, when present, pins its immutable version. Later RCA, correction and resolution append new FAIL_STATE_INFO versions without rewriting this ATTEMPT or its original evidence.
// Semantic rule: An absent verdict does not establish success or failure and cannot discharge an applicable criterion.
// Semantic rule: Keep WORKLOG free of an aggregate closing marker requiring prefix rewrites.
// Semantic rule: FailStatusInfo is required TEXT: when execution-status is FAIL, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// PROJECT_PLAN: Define the durable project plan through phase, milestone, task-allocation and dependency references.
// Owner: project-plan.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; OWNER request 2026-11-26

// EVIDENCE: Locate an attributable observation supporting a check or recorded outcome.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt
#EVIDENCE: close({
  // [M] Stable identity of this observation reference.
  "evidence-id": #ID
  // [M] Immutable raw output, artifact, receipt or source record.
  "source-ref": #Ref
  // [M] Exact field, record, fragment or complete-artifact locator within the source.
  "locator": #Text
  // [M] Observed target or candidate.
  "target-ref": #Ref
  // [M] Exact observed target revision or immutable snapshot identity.
  "target-revision": #Text
  // [M] Canonical criterion this observation supports.
  "criterion-ref": #Ref
  // [M] INSPECTION, ANALYSIS, DEMONSTRATION or TEST classification.
  "method": #CheckMethod
  // [M] Exact procedure, command or check definition that produced or interpreted the observation.
  "method-ref": #Ref
  // [M] Locator of the actual measured or observed result; keep raw data in its original source.
  "observation-ref": #Ref
  // [M] Actual actor, tool or service producing the source.
  "producer-ref": #Ref
  // [M] Observed time this evidence reference was captured.
  "captured-at": #Time
  // [O] Source event time when independently available.
  "observed-at"?: #Time
})
// Semantic rule: Preserve raw evidence once and reference it from claims.
// Semantic rule: Distinguish source event time from later capture time.
// Semantic rule: Bind the evidence to the exact target revision and criterion.
// Semantic rule: Do not treat the evidence index as a CHECK verdict or acceptance decision.
// Semantic rule: Record an unavailable event time as absent instead of inventing one.
// Semantic rule: Persist this as an independently identified entry in its manifest-bound canonical carrier. When worklog.txt owns it, append it as a separate supporting entry referenced from ATTEMPT or other records; do not inject undeclared nested fields into ATTEMPT.

// FAIL_STATE_INFO: Preserve one observed criterion failure through immutable, ordered information versions and references to corrective work and later resolution.
// Owner: One manifest-bound canonical journal or record-carrier location per (failure-id, revision); worklog.txt is the default. Consumers pin the exact immutable version without duplicating it.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26

// FAIL_STATE_INFO: Preserve one observed criterion failure through immutable, ordered information versions and references to corrective work and later resolution.
// Owner: One manifest-bound canonical journal or record-carrier location per (failure-id, revision); worklog.txt is the default. Consumers pin the exact immutable version without duplicating it.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/change-and-work.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; CURRENT-STATUS-INPUT:2026-11-26
#FAIL_STATE_INFO: close({
  // [M] Stable identity of one observed failure across its immutable information versions.
  "failure-id": #ID
  // [M] One-based immutable information-version number for this failure identity.
  "revision": #Positive
  // [M] Exact immediately preceding version of the same failure, or null for revision one.
  "prior-ref": #Ref | null
  // [C] WORK in whose scope the failure was observed. Condition: Required when the failure belongs to admitted WORK; omit for a prerequisite failure before WORK admission.
  "work-ref"?: #Ref
  // [M] CHECK_RESULT or prerequisite observation establishing this failure.
  "source-check-ref": #Ref
  // [C] Observed ATTEMPT number when an actual ATTEMPT failed. Condition: Required for ATTEMPT FAIL; omit for a held prerequisite without an actual attempt.
  "attempt-no"?: #Positive
  // [M] Criteria or governing conditions that were not met.
  "criterion-refs": [#Ref, ...#Ref]
  // [M] Actual failing state or condition.
  "observed-state": #Text
  // [M] Evidence of the original observed condition, plus any later evidence supporting this version's cause, corrective links or resolution; preserve all preceding evidence references.
  "evidence-refs": [#Ref, ...#Ref]
  // [O] Established cause when RCA has evidence; omit unconfirmed guesses.
  "cause"?: #Text
  // [M] Canonical TASKS prescribing corrective actions and owning their current state; empty until corrective work is admitted.
  "corrective-task-refs": [...#Ref]
  // [O] Exact later CHECK_RESULT establishing resolution after correction, when such an executed passing check exists.
  "resolution-check-ref"?: #Ref
})
// Semantic rule: State the observed condition separately from its established cause.
// Semantic rule: Resolve each corrective action and its state through canonical TASK references.
// Semantic rule: Do not create duplicate corrective execution states inside this record.
// Semantic rule: Preserve the failed observation after a successful correction.
// Semantic rule: Do not interpret an empty corrective-task list as resolved.
// Semantic rule: Use a current resolution check before claiming closure.
// Semantic rule: Use (failure-id, revision) as the immutable version key. Revision one has prior-ref null; each later version increments by one and pins the immediately preceding version of that same failure. Reject conflicting content under one key and competing successors.
// Semantic rule: Append later cause findings, corrective-task links or resolution-check references in a new complete version. Preserve the original work/attempt association, source-check-ref, criterion-refs and observed-state, and retain all preceding evidence references.
// Semantic rule: The failed ATTEMPT and original CHECK_RESULT keep their pinned failure-version references. The current resolution view follows the latest valid version chain without rewriting historical entries.
// Semantic rule: Persist every failure version as a separate identified journal entry or externally bound canonical record, including prerequisite failures without an ATTEMPT. Never fabricate an ATTEMPT to obtain a carrier.
// Semantic rule: This rich structured evidence record is distinct from required FailStatusInfo TEXT. A linked result must still state its failure cause/explanation and required resolution; null or missing evidence alone is not an observed product failure.

// CHECK_RESULT: Record an actual PASS/FAIL verdict, or null with the actual reason and source for an absent or unexecuted result.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26

// LIFECYCLE_RECORD: Preserve one actual lifecycle decision request and its recorded effect or refusal for one exact subject revision.
// Owner: One project-manifest-bound external lifecycle evidence carrier, typically a worklog or record-carrier section; contract and acceptance indexes contain references only. Keep history outside any frozen candidate whose state is being assessed.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26
#LIFECYCLE_RECORD: close({
  // [M] Stable identity of this immutable lifecycle history entry.
  "lifecycle-record-id": #ID
  // [M] Project governing the subject and actual actor assignments.
  "project-id": #ID
  // [M] Canonical REQUIREMENT, normative statement, ADR, document or candidate whose lifecycle is recorded.
  "subject-ref": #Ref
  // [M] Exact controlled revision affected by the actual decision.
  "subject-revision": #Text
  // [M] Preceding lifecycle entry for this subject identity, or null for first retained registration/import.
  "previous-record-ref": #Ref | null
  // [M] State immediately before this recorded action; null only when no local predecessor state is retained.
  "previous-state": #LifecycleState | null
  // [M] State requested by the actual deciding actor; subject applicability still constrains this shared domain.
  "requested-state": #LifecycleState
  // [M] Actual resulting state mirrored from the canonical subject after recording; refusal preserves previous-state.
  "recorded-state": #LifecycleState
  // [C] Actual distinct successor at a pinned revision. This immutable entry snapshots the subject revision's canonical superseded-by when that field exists; otherwise the actual lifecycle decision entry owns the successor edge. Condition: recorded-state is SUPERSEDED; omit otherwise, including a refused request whose resulting state is not SUPERSEDED
  "subject-successor-ref"?: #Ref
  // [M] Actual actor or joint actors responsible for the requested state decision, each resolved through the project authority.
  "deciding-actor-refs": [#Ref, ...#Ref]
  // [M] Actual request/decision message sources; include the recording actor refusal source when the request was refused.
  "decision-source-refs": [#Ref, ...#Ref]
  // [M] Governing authority and actual role assignment for the deciding and recording actors; no authority is created by this record.
  "authority-refs": [#Ref, ...#Ref]
  // [M] Actor actually authorized to record the lifecycle result under the governing project source; identify PO only where that actual role assignment applies.
  "recording-actor-ref": #Ref
  // [M] Observed time when this history entry and its result were actually recorded.
  "recorded-at": #Time
  // [O] Original decision time only when evidenced; never substitute retrieval, report or record-creation time.
  "decided-at"?: #Time
  // [M] Actual evidence establishing the requested/resulting state, refusal or historical import for this subject revision.
  "evidence-refs": [#Ref, ...#Ref]
  // [M] Actual reason for registration, transition, refusal or import, including relevant unavailable-history or timing limits.
  "reason": #Text
})
// Semantic rule: Append an entry only for an actual sourced lifecycle request, registration, transition or refusal; never turn a planned decision into an observed record.
// Semantic rule: The subject record owns its current lifecycle-state. recorded-state snapshots the actual result and is not an independently mutable status.
// Semantic rule: For recorded-state SUPERSEDED, subject-successor-ref identifies the actual distinct successor at its pinned revision and preserves an acyclic successor chain. CANCELED has no successor edge.
// Semantic rule: When the subject has canonical superseded-by, subject-successor-ref is an immutable snapshot matching that exact subject revision and decision; it is not another editable relationship owner. When the subject has no such field, the actual state-establishing lifecycle entry owns the successor edge and later unchanged-state entries only snapshot it.
// Semantic rule: A refused request to become SUPERSEDED does not establish a successor edge. If a later refusal leaves an already-SUPERSEDED state unchanged, retain its actual established successor rather than inventing a new one.
// Semantic rule: Link previous-record-ref to the preceding entry for the same subject identity; reject self-links and history cycles. previous-state agrees with that entry when it is available.
// Semantic rule: Use null previous-state/previous-record-ref only when there is no locally retained predecessor; explain registration or historical import in reason without inventing unseen transitions.
// Semantic rule: For an accepted request, recorded-state equals requested-state. For a refusal, recorded-state equals previous-state, differs from requested-state, and decision-source-refs includes the actual refusal message and reason.
// Semantic rule: Resolve recording-actor-ref and deciding-actor-refs through the actual governing authority and role assignments in authority-refs; an actor title or an unconfirmed proposal is not authority.
// Semantic rule: Record a refusal only when the actual governing authorized actor issues it; preserve its source and unchanged state without inferring a universal power to override another actor.
// Semantic rule: For every subject, resolve its actual authorized deciding and recording actors and state applicability; do not copy another record type or project authority policy without a governing source.
// Semantic rule: Require the current subject revision, decision/evidence scope and actual authority to agree. A role label, successful check, candidate publication or TASK done does not constitute lifecycle approval.
// Semantic rule: Preserve the actual recording time and known original decision time separately. Omit decided-at when unavailable; reason records this limitation if material to the claim.
// Semantic rule: An initial historical import can retain an evidenced current state without synthetic prerequisite entries; retain evidence that establishes its actual stage obligations.
// Semantic rule: Do not place a second criterion, acceptance decision or readiness state here. Refer to their canonical evidence and decisions.
// Semantic rule: Keep one canonical carrier per lifecycle-record-id. Indexes and convenience decision fields are references or read-only projections of this history.

// CRITERION: Define an observable predicate before inspecting the candidate.
// Owner: The owning REQUIREMENT/OBJECTIVE/INTENT or explicitly bound criteria section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// Allowed decoded records for this file role.
#WORKLOG_RECORD: #FILE_METADATA | #ATTEMPT | #ACTION | #CHECK_RESULT | #EVIDENCE | #FAIL_STATE_INFO | #LIFECYCLE_RECORD | #ADD_DECISION
