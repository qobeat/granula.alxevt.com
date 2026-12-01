// Schema for references/templates/plan-intent.md
package gmdefinitions

// PLAN_INTENT: Describe the existing candidate-local INTENT.md planning projection of one admitted transcript INTENT without establishing another intent, criterion or execution-result authority.
// Owner: One manifest-bound candidate-local PLAN_INTENT projection; normally BUILD/<candidate-id>/plan/INTENT.md for a single admitted INTENT, with distinct bound per-INTENT paths when several share a candidate.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/INTENT.md; CURRENT-EXTENSION-INPUT:2026-11-26
#PLAN_INTENT: close({
  // [M] Identity of the original admitted transcript INTENT represented by this temporary planning view; not a newly allocated plan-intent identity.
  "intent-id": #ID
  // [M] Exact original OWNER INPUT reference, resolved to its immutable source text and source metadata.
  "source": #Ref
  // [M] Planning expression of the required singular outcome derived from that admitted INTENT.
  "goal": #Text
  // [M] Authorized implementation targets and boundaries derived from the original request, admitted INTENT and applicable canonical task authority.
  "scope": #Text
  // [M] Nonempty references to canonical governing REQUIREMENT revisions; their actual approval and applicability are resolved before implementation.
  "requirement-refs": [#Ref, ...#Ref]
  // [M] Nonempty observable criteria projected from the original INTENT ISC and referenced canonical requirement criteria, with their source identities made explicit.
  "success-criteria": [#Text, ...#Text]
  // [M] Locator of canonical PROJECT-WORKS containing the actual WORK records; this file carries no competing work state.
  "work-records": #Ref
  // [M] Locator of canonical WORKLOG and its bound evidence carriers; actual attempts and results are read there.
  "worklog": #Ref
})
// Semantic rule: Preserve the eight source fields and their declared order. This is the PLAN_INTENT serialization profile from plan.cue, distinct from the transcript INTENT record and from the CHAT-INPUT wire framing.
// Semantic rule: Resolve intent-id through its original REQUEST and PROJECT. A temporary plan does not allocate a second canonical INTENT or alter its AIM, singular OUTCOME or ISC.
// Semantic rule: Keep the original source text unchanged in its governed INPUT carrier. source is a reference, not a rewritten substitute for that text.
// Semantic rule: Derive goal from the original singular INTENT outcome; derive scope from actual admitted authority. A projected statement cannot expand the governing scope.
// Semantic rule: Keep requirement-refs pinned and resolve applicable approved governing revisions before implementation. A preparation view or a PROPOSED requirement is not implementation authority.
// Semantic rule: Treat success-criteria as source-attributed planning projections. Identify the original ISC or canonical CRITERION for each item and preserve its meaning; do not author a second editable criterion or acceptance decision here.
// Semantic rule: Read actual results only through work-records and worklog. Do not write TASK state, WORK status, ATTEMPT results or CHECK_RESULT verdicts into this prospective view.
// Semantic rule: A missing actual decision remains missing. Drafting this projection grants no approval, acceptance, readiness or publication authority.
// Semantic rule: Close or remove this plan from active use only after required approval, canonical WORK and evidence references remain recoverable outside the temporary plan; retain its final exact revision for historical resolution.
// Semantic rule: The source placement statement preserves the durable project plan separately. This GM template profile keeps canonical ACTIVITY and TASK ownership in the bound project-tasks.txt; this temporary projection changes neither owner.
// Semantic rule: Use one noncolliding PLAN_INTENT projection per admitted INTENT in the selected plan scope. The single INTENT.md filename is a single-intent convention; never overwrite another active intent projection when several TASKS/INTENTS share a candidate.

// CHANGE_PACK: Give a bounded structural profile for the established CHANGE-PACK output: the complete pinned governing normatives and actual execution directive for one TASK scope.
// Owner: One project-manifest-bound canonical CHANGE-PACK section or existing record carrier per change-pack-id and revision. The manifest selects its location; this pack does not require a second task ledger or a universal change-pack filename. Preserve every referenced revision beyond temporary plan closure.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/assembly.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/models/project-model-process.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt; CURRENT-STATUS-INPUT:2026-11-26

// Allowed decoded records for this file role.
#PLAN_INTENT_RECORD: #FILE_METADATA | #PLAN_INTENT
