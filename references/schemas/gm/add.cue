// Schema for references/templates/add.txt
package gmdefinitions

// ADD_DOCUMENT: Decode one ADD file as one CHANGE-PLAN DATA block plus its eight mandatory prose sections, without introducing another fundamental record kind.
// Owner: Exactly one decoded structural aggregate per canonical ADD file revision; the physical header has its separately bound FILE_METADATA owner.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue#FilePlanAdd.document; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt
#ADD_DOCUMENT: close({
  // [M] The single canonical ADD DATA block containing the twelve CHANGE-PLAN fields and nested prospective PLAN_CHANGE entries.
  "data": #CHANGE_PLAN
  // [M] The eight mandatory prose sections of this same ADD file revision, decoded independently of physical layout.
  "sections": #ADD_SECTIONS
})
// Semantic rule: Decode one DATA block and one set of the eight named sections for the same ADD file revision; do not create multiple aggregates for the same canonical file.
// Semantic rule: Bind the physical file header separately to FILE_METADATA. This aggregate does not repeat metadata, file identity, lifecycle state or authority fields.
// Semantic rule: Require data and sections to agree on references, scope, prospective effects and evidence boundaries; explanatory prose cannot silently change a DATA value or governing obligation.
// Semantic rule: Treat this as the source structural file profile, not a new work unit, journal, decision or lifecycle record.

// ADD_SECTIONS: Declare the eight mandatory prose sections of one ADD file in their source order, complementing the canonical DATA block.
// Owner: The sections member of the one decoded ADD_DOCUMENT for its canonical ADD file revision.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue#PLAN_ADD.sections; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt
#ADD_SECTIONS: close({
  // [M] Required implementation outcome and delivery within the canonical TASK and its governing REQUIREMENTS; refer to their actual statements without creating another objective or obligation owner.
  "Purpose": #Text
  // [M] Resolve the TASK, PLAN_INTENT, pinned CHANGE_PACK, governing normatives, execution directive and bounded authority through DATA references. Explain the reserved external decision locator and actual independent decision binding to exact revisions and scope without copying the decision record.
  "Governance": #Text
  // [M] Explain the DATA literals Conform and None: implementation conforms to pinned governing obligations and creates no new REQUIREMENT. Refer new or changed durable meaning to its canonical normative owner.
  "Governed effect": #Text
  // [M] Describe the observed deficiency and supported cause with canonical finding/source references. Mark inference or missing diagnostic evidence explicitly; for a planned enhancement without an incident, state that context instead of inventing failure history.
  "Problem and RCA": #Text
  // [M] Reference the applicable authorized DESIGN and SPEC and explain this ADD implementation allocation, changed boundaries, interfaces and ownership without maintaining competing design or requirement statements.
  "Architecture": #Text
  // [M] Present canonical WORK references in execution order and refer to the per-file APPLY/VERIFY entries in DATA. Keep original directive text in one owner, current WORK status in project-works.txt and actual execution facts in the canonical journal.
  "Works": #Text
  // [M] Reference original canonical CRITERIA and CHECK definitions, applicable positive/negative cases, target and baseline scope, and evidence carriers. Describe prospective coverage; actual results and reruns remain at their canonical journal/carrier references.
  "Tests": #Text
  // [M] Explain how the actual independent bounded ADD decision is resolved before implementation and how actual evidence is assessed against original criteria afterwards. Reference canonical decision/result records for each declared check without authoring another acceptance ledger or granting product acceptance or guarded-area authority.
  "Acceptance": #Text
})
// Semantic rule: Include each of the eight source headings exactly once in source order: Purpose, Governance, Governed effect, Problem and RCA, Architecture, Works, Tests, Acceptance.
// Semantic rule: Use the prose sections to introduce and explain their canonical DATA, normative and evidence references; do not create duplicate editable statements, criteria, decisions, WORK status or observed results.
// Semantic rule: Preserve the distinction between prospective preparation and actual execution. A section heading or explanatory paragraph supplies no approval or observed evidence.
// Semantic rule: Keep section fields in this single decoded file profile; ADD_SECTIONS introduces no additional fundamental work or lifecycle record kind.

// CHANGE-PLAN: Prescribe the prospective implementation of one bounded CHANGE_PACK through exact TASK, requirement, WORK and per-file APPLY/VERIFY references.
// Owner: One ADD file revision for references/templates/add.txt in the temporary plan area. Actual decisions, WORK state, ATTEMPTS and evidence have external CANONICAL owners.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/models/project-model-process.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/assembly.txt; CURRENT-EXTENSION-INPUT:2026-11-26; CURRENT-STATUS-INPUT:2026-11-26
#CHANGE_PLAN: close({
  // [M] Stable identity: add- and the activity-id of the task-ref TASK; append --<N>, N from 2, for each further ADD of that ACTIVITY; OWNER request 2026-11-29.
  "add-id": #ID & =~"^add-\(#ActivityToken)(--([2-9]|[1-9][0-9]+))?$"
  // [M] Canonical PLAN_INTENT preparation context at its recorded revision; it resolves the original admitted INTENT and must agree with the TASK intent association.
  "intent-ref": #Ref
  // [M] Exactly one canonical TASK in project-tasks.txt; resolve its ACTIVITY, governing REQUIREMENT and current work cycle.
  "task-ref": #Ref
  // [M] Canonical CHANGE_PACK binding for the TASK scope, complete applicable pinned normatives and execution directive; retain its exact reviewed revision.
  "change-pack-ref": #Ref
  // [M] Actual governing bounded authority for preparation, implementation and applicable independent decisions; this locator creates no authority by itself.
  "authority-ref": #Ref
  // [C] Reserved external canonical ADD_DECISION locator. Before the actual decision exists it is explicitly pending and is not approval or evidence. The later decision binds this unchanged ADD revision, CHANGE_PACK revision, governing normative revisions and exact scope. Condition: Required before freezing for execution-ready review and during governed execution; permitted earlier after reservation, absent only in an early draft before a locator is reserved
  "approval-ref"?: #Ref
  // [M] Nonempty governing REQUIREMENT references at their exact applicable revisions; include necessary cross-cutting obligations without copying their statements.
  "requirement-refs": [#Ref, ...#Ref]
  // [M] Authorized implementation boundary matching the TASK, CHANGE_PACK, governing authority and actual decision scope.
  "scope": #Text
  // [M] Fixed implementation effect: conform to existing governing obligations; a new or changed durable obligation first returns to its normative owner.
  "governed-effect": "Conform"
  // [M] Fixed declaration that this ADD creates no new durable requirement.
  "new-requirements": "None"
  // [M] Nonempty ordered per-file prospective effects, each with concrete APPLY and VERIFY; these entries are instructions, not observed CHANGES or execution results.
  "changes": [#PLAN_CHANGE, ...#PLAN_CHANGE]
  // [M] Ordered canonical WORK references. An early preparation draft may use an empty list before registration; actual registered WORK must be present before the ADD is frozen for execution-ready review.
  "work-refs": [...#Ref]
})
// Semantic rule: Use ADD as the established plan-format label without an expanded acronym. This serialization profile introduces no new fundamental work unit.
// Semantic rule: Carry the twelve DATA fields and preserve the eight mandatory sections in source order: Purpose, Governance, Governed effect, Problem and RCA, Architecture, Works, Tests and Acceptance.
// Semantic rule: Keep the ADD inside the BUILD candidate temporary plan area. Retain durable ACTIVITY, TASK, WORK and factual history outside the temporary plan and outside IMMUTABLE product content.
// Semantic rule: Name the ADD file <add-id>.txt in the MANIFEST-bound plan FOLDER.
// Semantic rule: Resolve the ADD revision and candidate/build context through its file metadata and binding. Do not equate a temporary plan revision with frozen product content identity.
// Semantic rule: Resolve exactly one TASK and its original admitted INTENT. The PLAN_INTENT context references the canonical AIM, OUTCOME and singular ISC instead of becoming another editable owner.
// Semantic rule: Construct and review the draft before any claim of approval. Do not invent decision records or WORK identities to fill the draft.
// Semantic rule: Reserve the external ADD_DECISION locator and include approval-ref before freezing the ADD for execution-ready review. A reserved unresolved locator is explicitly pending and supplies no decision, approval, evidence or execution permission.
// Semantic rule: Record the later independent decision externally at the reserved locator, bound to the unchanged ADD and CHANGE_PACK revisions, applicable normative revisions, TASK, scope and actual authority. Do not edit the signed ADD to insert its approval reference.
// Semantic rule: Before the ADD governs execution, resolve the actual qualifying independent decision and any applicable later refusal or revocation. The deciding actor is distinct from the ADD author and has actual bounded authority; reuse an already qualifying decision within its unchanged scope.
// Semantic rule: A decision about the ADD preparation contract grants no product acceptance or guarded-area authority. Use the actual governing project authority rather than importing another project runtime role policy.
// Semantic rule: Before freezing for execution-ready review, work-refs is nonempty and every referenced current WORK is actually registered for the selected TASK and current reopen cycle. A delayed historical cycle does not become current work.
// Semantic rule: A single coherent WORK may cover multiple affected files. Preserve any prior-cycle references as explicitly historical; do not infer several concurrent current cycles from the plural work-refs field.
// Semantic rule: Give every affected file one independently checkable APPLY/VERIFY pair and keep prerequisite ordering explicit and acyclic through canonical TASK/WORK and directive references.
// Semantic rule: Keep original instruction text in one canonical owner. WORK may reference the exact immutable ADD instruction revision, or ADD may reference canonical WORK directives; do not keep independently editable copies.
// Semantic rule: Reference original canonical CRITERIA and CHECK definitions in Tests and Acceptance. Declare target coverage before implementation and keep mechanical file VERIFY distinct from semantic or behavioral acceptance.
// Semantic rule: Keep actual WORK status in project-works.txt and actual ATTEMPTS, CHECK_RESULT and EVIDENCE in their bound journal/carriers. ADD sections may reference those facts but do not author a second execution ledger.
// Semantic rule: For an unavailable or owner-deferred check, retain a null CHECK_RESULT with the actual reason and governing source. An actually performed prerequisite assessment may separately FAIL with FailStatusInfo; create no successful result or fabricated ATTEMPT.
// Semantic rule: Preserve the frozen meaning of criteria, inputs, boundary and expected result across applicable baseline and changed-state observations. Keep genuine chronology and invalidate affected decisions/results when the relevant ADD, CHANGE_PACK, normative revision or check meaning changes.
// Semantic rule: Conform to the pinned obligations. Return any new durable obligation or changed normative meaning to the canonical requirement/design/governance owner before dependent implementation.
// Semantic rule: After canonical TASK/WORK publication, regenerate current-tasks.txt from the actual selected source revision; a view refresh is neither execution nor acceptance.
// Semantic rule: Close the temporary plan only after durable decisions, remaining work and factual evidence resolve outside it. Preserve the final ADD/plan revision and original references without inventing an archive or erasing execution history.

// PLAN_CHANGE: Define one prospective file effect and its independently checkable APPLY/VERIFY pair within an ADD.
// Owner: The changes list of exactly one canonical CHANGE-PLAN revision.
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt
#PLAN_CHANGE: close({
  // [M] Repository-relative target file path within the authorized ADD scope; resolve it at the governed repository/base revision.
  "path": #Text
  // [M] One declared prospective operation on the target file: ADD, UPDATE, MOVE or REMOVE.
  "operation": #PathOperation
  // [C] Repository-relative source file of a MOVE; resolve its original bytes and references at the recorded source revision. Condition: operation is MOVE; omit for ADD, UPDATE and REMOVE
  "source-path"?: #Text
  // [M] Exact instruction for this authorized file effect, or a precise locator to its single canonical immutable directive text.
  "apply": #Text
  // [M] Concrete mechanical check and expected file-effect condition, or a precise locator to its canonical check; this is a prescription, not an observed result.
  "verify": #Text
})
// Semantic rule: Resolve path and source-path inside the declared repository and authorized scope; reject path traversal and ambiguous mappings.
// Semantic rule: For MOVE require source-path distinct from path, preserve the specified source content and migrate affected references; omit source-path for other operations.
// Semantic rule: For ADD verify the expected new target content; for UPDATE verify the expected changed content; for REMOVE verify authorized absence and the corresponding deletion; for MOVE verify destination content, old-path absence and migrated references.
// Semantic rule: Use the smallest independent check that establishes the declared file effect. A successful write, existence check or diff does not prove product behavior or acceptance.
// Semantic rule: Keep the declared effect order stable through execution; revise affected planning and decisions before changing a material dependency.
// Semantic rule: Do not add COPY to this four-value adopted source domain without an explicit governed domain revision.
// Semantic rule: Record actual operation, check time, result and evidence through canonical ACTION, ATTEMPT and CHECK_RESULT records, not by replacing these instructions with journal facts.

// Allowed decoded records for this file role.
#CHANGE_PLAN_RECORD: #FILE_METADATA | #ADD_DOCUMENT | #CHANGE_PLAN | #PLAN_CHANGE | #ADD_SECTIONS
