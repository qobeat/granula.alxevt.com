// Schema for references/templates/transcript.txt
package gmdefinitions

// CHAT: Declare one bounded CHAT and its first-input boundary.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue
#CHAT: close({
  // [M] Time of the first admitted CHAT input; null requires evidence-unavailable framing.
  "sent-time": #Time | null
  // [M] Identity formed as <thread-id>-<three-digit-chat-number>.
  "chat-id": #ID
  // [M] Actual actor sending the first admitted input.
  "sender-id": #ID
  // [O] CHAT location in the caller's declared repository when known.
  "location"?: #Ref
  // [O] Actual bootstrap result, pinned source versions/revisions and runtime when known.
  "bootstrap"?: #Text
  // [O] Repository context as owner/name; does not replace per-REQUEST project-id.
  "project"?: #Text
  // [M] Goal set by the first admitted input.
  "chat-goals": #Text
})
// Semantic rule: Serialize the declaration as CHAT-INPUT, not as an additional CHAT business record.
// Semantic rule: The template names this payload CHAT; older schema CHAT_INPUT refers instead to the INPUT payload.
// Semantic rule: Allocate the three-digit chat number according to the governing scheduling or session readiness rule.
// Semantic rule: A closed CHAT has exactly one final CHAT-OUTPUT boundary; only the last CHAT may remain unclosed.
// Semantic rule: Nullable time normalizes the inherited template's explicit unavailable-time rule; do not claim a fabricated timestamp.

// INPUT: Index one admitted input and its meaning-preserving normalization while retaining its original source text.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue

// CHAT_OUTPUT: Use the shared nine-field response payload for the single final emitted CHAT-OUTPUT and its closure rules.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/chat-output.txt
#CHAT_OUTPUT: #CHAT_RESPONSE

// CHAT_OUTPUT_SECTION: Describe one ordered section in the CHAT_OUTPUT result content profile.
// Owner: CHAT_RESPONSE.result
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript/wire.txt

// CHAT_RESPONSE: Record one pre-closure emitted CHAT-RESPONSE per answered INTENT using the shared nine-field response payload.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/response.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript/wire.txt
#CHAT_RESPONSE: close({
  // [M] Observed time with timezone and observation kind; explicit unavailable reason if no observation exists; preparation is not emission.
  "time": #Text
  // [M] Reference to the unchanged actually emitted RESPONSE source.
  "original-text": #Ref
  // [M] Measured duration with units, scope, start/end, timezone and evidence, or explicit unavailable bounds/reason.
  "elapsed-time": #Text
  // [M] Actual actors and roles performing work; reporting author identified separately when different.
  "performed-by": [...#Text]
  // [M] References to involved project IDs/names/current versions, including evidenced before/after changes.
  "projects": [...#Text]
  // [M] Pinned inspected evidence references; supported facts are stated in result/associated evidence records.
  "evidence": [...#Ref]
  // [M] Actually applied protocol identities, versions and executed provisions.
  "protocol-used": [...#Text]
  // [M] Self-contained actual results, existing REQUEST/INTENT associations, ISC result, evidence and delivery facts.
  "result": #Text
  // [M] Actual unfinished work, unavailable facts and unperformed checks; or explicitly none observed in named coverage.
  "limitations": #Text
})
// Semantic rule: All nine fields occur once in the decoded record.
// Semantic rule: Source body is saved once per actual emitted communication, even when several per-INTENT transcript records reference it.
// Semantic rule: For a CHAT-RESPONSE emission before CHAT-OUTPUT, use its observed communication-id only for the first INTENT answered. For every other answered INTENT, and whenever no communication envelope identity exists, use <intent-id>-R<n>. Keep each framing identity unique while referencing the one emitted source body.
// Semantic rule: Project versions come from verified PROJECT records, never model/file version substitution.
// Semantic rule: A cited protocol/template is not evidence that it ran.
// Semantic rule: Empty evidence arrays require explicit limitations when evidence is expected.
// Semantic rule: Do not sum overlapping durations or infer active time/token usage.
// Semantic rule: A reported or published result is not automatically accepted delivery.
// Semantic rule: COMPLETION of the fallback counter: n is the one-based response ordinal recorded for that INTENT, including earlier responses whose framing used a communication-id. Never reuse an ordinal.
// Semantic rule: The final closing emission is serialized once as CHAT-OUTPUT, not additionally as per-INTENT CHAT-RESPONSE records. CHAT_OUTPUT shares these payload fields but applies its own final framing and result-profile rules.

// CHAT_OUTPUT: Use the shared nine-field response payload for the single final emitted CHAT-OUTPUT and its closure rules.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/chat-output.txt

// INPUT: Index one admitted input and its meaning-preserving normalization while retaining its original source text.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue
#INPUT: close({
  // [M] Actual source time, or null when unavailable; equal/unavailable times keep evidenced admission order.
  "sent-time": #Time | null
  // [M] input-<n>, using the same n as its source file.
  "input-id": #ID
  // [M] Actual actor identities contributing the INPUT, without inferred identities.
  "senders-ids": [...#ID]
  // [M] Reference to unchanged input-<n>.txt, never a copied source body.
  "original-text": #Ref
  // [M] PROJECT and scope named by the INPUT.
  "scope": #Text
  // [M] Normalization retaining the source meaning and authority.
  "normalized-text": #Text
})
// Semantic rule: Admit each INPUT once in the first CHAT that receives it.
// Semantic rule: INPUT may contain zero actionable REQUESTS.
// Semantic rule: Do not fabricate REQUESTS/INTENTS for pure commentary or source-only information.
// Semantic rule: Continuations reference original INPUT ancestry instead of duplicating it.
// Semantic rule: Raw source metadata is external; never inject these fields into input-<n>.txt.

// REQUEST: Group the INTENTS from one INPUT that concern one PROJECT.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue; CURRENT-INPUT:2026-11-26

// INTENT: Specify one requested singular outcome, its action aim, instruction and one success criterion.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue
#INTENT: close({
  // [M] <request-id>-<n>, numbered from one within its REQUEST.
  "intent-id": #ID
  // [M] Actual REQUESTOR-ID, resolving to the actor requesting the outcome.
  "requestor": #ID
  // [M] One action-aim value from the seven-value closed set.
  "intent-aim": #IntentAim
  // [M] Scoped instruction for the intended outcome.
  "directive": #Text
  // [M] One intended target outcome; do not conflate it with observed results.
  "intent-outcome": #Text
  // [M] One singular observable/verifiable success criterion for that outcome.
  "isc": #Text
})
// Semantic rule: Keep baseline textual isc; do not silently replace it by an incompatible structured record.
// Semantic rule: A criterion may reference a separately canonical CRITERION, but that does not create a second owned ISC or change its meaning.
// Semantic rule: One INTENT has one AIM, one OUTCOME and one ISC.
// Semantic rule: Separate independently requested outcomes into separate INTENTS.
// Semantic rule: Execution status belongs to the corresponding TASK/WORK/evidence records, not a duplicate mutable INTENT status.
// Semantic rule: AIM does not authorize otherwise unauthorized operations.

// CHAT_RESPONSE: Record one pre-closure emitted CHAT-RESPONSE per answered INTENT using the shared nine-field response payload.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/response.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript/wire.txt

// RECORD_ENVELOPE: Represent transcript first-line framing and ancestry without inventing another business identity.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript.txt
#RECORD_ENVELOPE: close({
  // [M] Serialized record kind.
  "kind": #TranscriptRecordKind
  // [M] Identity written in the first line; equals the payload identity when the payload declares it.
  "record-id": #ID
  // [M] Observed record/source/emission time appropriate to this kind; null only with explicit absence of evidence.
  "record-time": #Time | null
  // [M] Reference to the decoded canonical payload or its identity in this transcript.
  "payload-ref": #Ref
  // [M] Reference to the preceding parent; null only for the root THREAD declaration.
  "parent-ref": #Ref | null
  // [M] Reference to the current CHAT boundary; null for THREAD.
  "chat-ref": #Ref | null
  // [C] Answered INTENT reference carried in a CHAT-RESPONSE first line. Condition: Required for CHAT-RESPONSE; absent for other kinds.
  "intent-ref"?: #Ref
})
// Semantic rule: This is a decoded model of existing wire framing, not an additional persisted ledger or response namespace.
// Semantic rule: Do not repeat a payload id/time as a second separately editable fact. Serialization writes the corresponding value once in the first line.
// Semantic rule: REQUEST parent and INTENT parent are determined by removing the final numeric suffix from their IDs.
// Semantic rule: INPUT and CHAT-OUTPUT resolve to their CHAT-INPUT boundary; CHAT-RESPONSE resolves the INTENT named by its framing.
// Semantic rule: Every parent precedes its child; each record-id appears once.
// Semantic rule: An unavailable required constrained identity blocks the dependent append; it is never fabricated.

// THREAD: Declare the identity, topic, initiating actor and evidenced project associations of one chronological thread.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/identity.cue

// REQUEST: Group the INTENTS from one INPUT that concern one PROJECT.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue; CURRENT-INPUT:2026-11-26
#REQUEST: close({
  // [M] <input-id>-<n>, numbered from one within the INPUT.
  "request-id": #ID
  // [M] Exactly one PROJECT concerned by this REQUEST.
  "project-id": #ID
  // [M] Meaning-preserving normalized request for this PROJECT.
  "prompt": #Text
  // [M] Expected delivery and target outcomes/path/repository; not an assertion of actual delivery.
  "delivery": #Text
})
// Semantic rule: For admitted project work, create exactly one REQUEST per (INPUT, PROJECT), grouping its related INTENTS.
// Semantic rule: Do not interpret one per PROJECT as one request for the entire lifetime of a PROJECT.
// Semantic rule: An INPUT with no actionable project work may have no REQUEST.
// Semantic rule: Each REQUEST contains one or more INTENTS.
// Semantic rule: The first-line framing contains split/record time and source ancestry; these are not additional independent payload fields.
// Semantic rule: Retain inherited project resolution for outside-repository delivery; do not invent a second PROJECT solely for a path.

// INTENT: Specify one requested singular outcome, its action aim, instruction and one success criterion.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue

// THREAD: Declare the identity, topic, initiating actor and evidenced project associations of one chronological thread.
// Owner: transcript.txt
// Origin: SOURCE; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/identity.cue
#THREAD: close({
  // [M] Actual evidenced thread creation time, or null.
  "created-at": #Time | null
  // [M] Full identity formed from slug and local-id; unique across current and archived THREADS.
  "thread-id": #ID
  // [M] Local identity component of thread-id.
  "local-id": #ID
  // [M] Evidenced PROJECT identities associated with this THREAD; empty if no association is evidenced.
  "project-ids": [...#ID]
  // [M] Actual initiating actor identity; null if unavailable.
  "sender-id": #ID | null
  // [M] Topic classification used to resolve the registered carrier, independent of REQUEST project.
  "topic": #ID
  // [M] Slug component of thread-id.
  "slug": #ID
})
// Semantic rule: One THREAD record occurs after the transcript header.
// Semantic rule: thread-id equals <slug>-<local-id>.
// Semantic rule: Do not infer project association from repository membership or creation time from a filename.
// Semantic rule: Do not duplicate derived current path or latest activity as independent declaration fields.

// CHAT: Declare one bounded CHAT and its first-input boundary.
// Owner: transcript.txt
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue

// Allowed decoded records for this file role.
#TRANSCRIPT_RECORD: #FILE_METADATA | #THREAD | #RECORD_ENVELOPE | #CHAT | #INPUT | #REQUEST | #INTENT | #CHAT_RESPONSE | #CHAT_OUTPUT | #RECORD_INDEX_ENTRY
