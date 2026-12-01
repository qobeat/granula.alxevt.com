// Shared definitions required by template cues.
package gmdefinitions

#ID: #Text

// ActivityToken; origin=COMPLETION. Source: OWNER request 2026-11-29. Regex body for =~ interpolation only: ASCII letters and digits in segments joined by single hyphens; a portable file-name token.
#ActivityToken: "[A-Za-z0-9]+(-[A-Za-z0-9]+)*"

#Natural: int & >=0

#Positive: int & >=1

#Ref: #Text
// An actual observed timestamp with an explicit offset; never invent a historical time.

// Nonempty plain text; identifier/reference/time semantics remain explicit in the catalogue.
#Text: string & !=""

// An actual observed timestamp with an explicit offset; never invent a historical time.
#Time: #Text

// AddDecisionOutcome; origin=COMPLETION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/models/project-model-process.txt
// APPROVE: An actual independent authorized decision permits this exact ADD and CHANGE_PACK tuple within its recorded scope, subject to current applicability and all other governing gates.
// REFUSE: An actual authorized decision withholds approval for the submitted exact tuple; it grants no implementation authority.
// REVOKE: An actual authorized decision withdraws the earlier APPROVE decision identified by previous-decision-ref for that same exact tuple and complete decision scope.
#AddDecisionOutcome: "APPROVE" | "REFUSE" | "REVOKE"

// PathOperation; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue#PlanChange; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt
// ADD: Create the target file with its specified content.
// UPDATE: Modify the existing target file as specified.
// MOVE: Relocate source-path to path while preserving the specified content and migrating affected references.
// REMOVE: Remove the authorized target file and verify its absence and corresponding deletion.

// Area; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/assembly.txt
// NORMATIVE: Durable product or project obligations and descriptions.
// BEHAVIOUR: Executable instructions, protocols and scripts.
// REFERENCES: Shared definitions, constraints, templates and schemas.
// BUILD: Durable engineering management plus candidate workspaces.
// STAGING: Isolated validation data and unchanged candidate bindings.
// PRODUCTION: Operational data and accepted product bindings.
#Area: "NORMATIVE" | "BEHAVIOUR" | "REFERENCES" | "BUILD" | "STAGING" | "PRODUCTION"

// InformationKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/design/information-objects.txt
// REQUIREMENT: What capability, constraint or condition is required.
// MODEL: How a subject is organized through concepts, relations and rules.
// DESIGN: How a system is structured and requirements allocated.
// SPEC: What behaviour, effects and transitions are specified.
// CONTRACT: Which identified actors are committed to scoped obligations.
// PROTOCOL: How actions are performed through ordered instructions and transitions.
// TEMPLATE: How a document or record is represented.
// SCHEMA: Which structures and types are admitted.
// RECORD: Which actual data is persisted.
// SCRIPT: How an algorithmic operation is executed.

// ArtifactLifecycleState; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gpt-cursor-mcp/thread-20261125-04/artifacts/proposal-requirement-lifecycle-state.txt; CURRENT-AUDIT-INPUT:2026-11-26
// PROPOSED: Applicability projection of LifecycleState.PROPOSED for a governed document, ADR or candidate; its meaning is owned by LifecycleState.
// APPROVED: Applicability projection of LifecycleState.APPROVED for a governed document, ADR or candidate; its meaning is owned by LifecycleState.
// SUPERSEDED: Applicability projection of LifecycleState.SUPERSEDED for a governed document, ADR or candidate; its meaning is owned by LifecycleState.
// CANCELED: Applicability projection of LifecycleState.CANCELED for a governed document, ADR or candidate; its meaning is owned by LifecycleState.
#ArtifactLifecycleState: #LifecycleState & ("PROPOSED" | "APPROVED" | "SUPERSEDED" | "CANCELED")

// ReferenceDirection; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// INBOUND: Entry used by a caller.
// OUTBOUND: Dependency consumed by this scope.
// BOTH: Explicitly mapped in both directions.

// AttemptKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue
// EXECUTION: An observed execution under the original or a corrective execution directive.
// VERIFICATION: An observed assessment under the original verification directive against the identified result.
#AttemptKind: "EXECUTION" | "VERIFICATION"

// AttemptResult; origin=NORMALIZATION. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.

// AttemptResult; origin=NORMALIZATION. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.
#AttemptResult: #STATUS

// CheckStatus; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.

// CheckMethod; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// INSPECTION: Examine a specified information item.
// ANALYSIS: Derive a result from stated premises and observations.
// DEMONSTRATION: Observe intended use under declared conditions.
// TEST: Execute a defined case and compare observed with expected results.
#CheckMethod: "INSPECTION" | "ANALYSIS" | "DEMONSTRATION" | "TEST"

// LifecyclePhase; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/lifecycle.txt
// INCEPTION: Establish need and desired outcome.
// FORMULATION: Specify requirements, design and component behaviour.
// REALIZATION: Implement the approved design and specification.
// VERIFICATION: Establish conformance of the identified candidate.
// VALIDATION: Establish fitness for intended use in the target environment.

// CheckStatus; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.
#CheckStatus: #STATUS

// AddDecisionOutcome; origin=COMPLETION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/models/project-model-process.txt
// APPROVE: An actual independent authorized decision permits this exact ADD and CHANGE_PACK tuple within its recorded scope, subject to current applicability and all other governing gates.
// REFUSE: An actual authorized decision withholds approval for the submitted exact tuple; it grants no implementation authority.
// REVOKE: An actual authorized decision withdraws the earlier APPROVE decision identified by previous-decision-ref for that same exact tuple and complete decision scope.

// DefinitionOrigin; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// OWNER: Explicit owner instruction evidenced for the definition's source revision.
// SOURCE: Definition inherited from a named pinned source; publication alone does not imply approval.
// NORMALIZATION: Meaning-preserving reconciliation or an explicit instruction override recorded for that source revision.
// COMPLETION: Necessary definition completed during the identified source preparation; not presented as a prior agreement.
#DefinitionOrigin: "OWNER" | "SOURCE" | "NORMALIZATION" | "COMPLETION"

// SectionRequirement; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// MANDATORY: Include the section in every applicable instance.
// OPTIONAL: Include when its declared applicability condition is true; otherwise omit, keeping any material applicability explanation in the existing containing document or manifest.

// DocumentType; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// TRANSCRIPT: Preserve the source-to-request-to-intent-to-response history and CHAT boundaries of one THREAD.
// INPUT_SOURCE: Preserve one original user or admitted sender input exactly.
// RESPONSE_SOURCE: Preserve one actual response communication exactly.
// SYSTEM_CONTRACT: Own SYSTEM DESIGN and Architecture Decision Records (ADR).
// SYSTEM_COMPONENTS: Own COMPONENT identities and their SPECIFICATIONS, interfaces and data contracts.
// PROJECT_CONTRACT: Resolve PROJECT topology, authority, files, configuration and dependencies in both directions.
// PRODUCT_CONTRACT: Own NEED and OBJECTIVES and resolve the canonical PRODUCT/SYSTEM REQUIREMENTS and PRODUCT-CAPABILITIES.
// PRODUCT_ACCEPTANCE: Index capability criteria, evidence, scoped acceptance decisions and production readiness.
// OPEN_QUESTIONS: Preserve actual questions, sourced answers and where approved meaning was promoted.
// PRODUCT_MODEL: Specify the PRODUCT as a whole: capabilities, structure, interfaces and behaviour.
// PROJECT_MODEL: Specify the PROJECT as a whole: engineering process, lifecycle, governance, files and product acceptance.
// TERMINOLOGY: Define each controlled concept once, with scoped canonical designation and source.
// INVARIANTS: Own shared or project-local preservation conditions and their checks.
// PROJECT_PLAN: Own durable prospective ordering, phases, milestones, dependencies and allocations.
// PROJECT_TASKS: Own all registered ACTIVITY and TASK records, including open and terminal work.
// CURRENT_TASKS: Present the current BUILD selection of canonical TASK records as a regenerable view.
// PROJECT_WORKS: Own WORK definitions, original execution/verification directives, criteria and current WORK state.
// WORKLOG: Preserve append-only observed execution and verification ATTEMPTS with independently identified supporting observations and state-decision history when explicitly bound here.
// PROTOCOL: Index the PROTOCOL definitions actually used by this scope.
// MODEL: Index the MODEL definitions used by this scope.
// README: Introduce the PRODUCT of each scope and guide readers to run, change and accept it.
// MODEL_DEFINITION: Define one canonical MODEL of an explicitly bounded subject.
// PROTOCOL_DEFINITION: Define one canonical executable PROTOCOL with bounded logic and observable gates.
// RECORD_CARRIER: Store one declared canonical family of acceptance, lifecycle, source metadata, session or execution-support records in an explicitly bound carrier.
// CHANGE-PLAN: Define the candidate-local ADD implementation plan for one bounded change through canonical TASK, requirements, WORK and per-file APPLY/VERIFY.
// PLAN_INTENT: Represent the candidate-local prospective context of one already admitted transcript INTENT without creating another intake or task record.
#DocumentType: "TRANSCRIPT" | "INPUT_SOURCE" | "RESPONSE_SOURCE" | "SYSTEM_CONTRACT" | "SYSTEM_COMPONENTS" | "PROJECT_CONTRACT" | "PRODUCT_CONTRACT" | "PRODUCT_ACCEPTANCE" | "OPEN_QUESTIONS" | "PRODUCT_MODEL" | "PROJECT_MODEL" | "TERMINOLOGY" | "INVARIANTS" | "PROJECT_PLAN" | "PROJECT_TASKS" | "CURRENT_TASKS" | "PROJECT_WORKS" | "WORKLOG" | "PROTOCOL" | "MODEL" | "README" | "MODEL_DEFINITION" | "PROTOCOL_DEFINITION" | "RECORD_CARRIER" | "CHANGE_PLAN" | "PLAN_INTENT"

// Area; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/assembly.txt
// NORMATIVE: Durable product or project obligations and descriptions.
// BEHAVIOUR: Executable instructions, protocols and scripts.
// REFERENCES: Shared definitions, constraints, templates and schemas.
// BUILD: Durable engineering management plus candidate workspaces.
// STAGING: Isolated validation data and unchanged candidate bindings.
// PRODUCTION: Operational data and accepted product bindings.

// EngineeringProcess; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/lifecycle.txt
// INCEPTION: Establish NEED, goals, objectives and governance.
// DESIGN: Develop system architecture or DESIGN.
// SPECIFICATION: Produce or revise requirements or component SPEC.
// IMPLEMENTATION: Realize approved DESIGN/SPEC within BUILD.
// VERIFICATION: Check conformance in BUILD.
// VALIDATION: Check intended use in STAGING.
// REFLECTION: Evaluate deviations between expected and actual outcomes.
// PACKAGING: Assemble accepted outcomes and evidence for delivery.
// DELIVERY: Transfer deliveries to their receiver.
#EngineeringProcess: "INCEPTION" | "DESIGN" | "SPECIFICATION" | "IMPLEMENTATION" | "VERIFICATION" | "VALIDATION" | "REFLECTION" | "PACKAGING" | "DELIVERY"

// STATUS; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// PASS: The identified criterion or result is satisfied by actual current evidence within its recorded scope.
// FAIL: The identified criterion or result is unsatisfied, with actual evidence and a nonempty explanation of cause and required resolution.

// EvaluationMode; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt; CURRENT-STATUS-INPUT:2026-11-26
// D: An evaluation performed by a tool against explicit criteria.
// S: A semantic evaluation performed by reading against explicit criteria.
#EvaluationMode: "D" | "S"

// GateKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt
// ENTRY: Check prerequisites before dependent execution.
// HALT: Check blocking conditions during execution and stop only dependent operations.
// EXIT: Evaluate terminal criteria and permit completion or a bounded corrective loop.

// GateKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt
// ENTRY: Check prerequisites before dependent execution.
// HALT: Check blocking conditions during execution and stop only dependent operations.
// EXIT: Evaluate terminal criteria and permit completion or a bounded corrective loop.
#GateKind: "ENTRY" | "HALT" | "EXIT"

// ModelRelationKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/ontology.txt
// GENERIC: A subtype/is-a relation.
// PARTITIVE: A whole/part or declared containment relation.
// ASSOCIATIVE: A declared non-hierarchical association such as allocation, ownership or traceability.

// IntentAim; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue
// CHANGE: Produce a transition in the declared target state.
// EXECUTE: Perform an authorized operation under its governing procedure.
// OBSERVE: Obtain facts while leaving the observed target unchanged.
// CHECK: Evaluate an identified target against a criterion using evidence.
// DEFINE: Establish the meaning or prescribed structure of a declared item.
// AUDIT: Systematically examine a declared scope against its applicable requirements and evidence obligations.
// RESEARCH: Obtain and assess sources to resolve a declared information need.
#IntentAim: "CHANGE" | "EXECUTE" | "OBSERVE" | "CHECK" | "DEFINE" | "AUDIT" | "RESEARCH"

// TranscriptRecordKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript/wire.txt
// THREAD: One declaration of the thread whose history this transcript preserves.
// CHAT-INPUT: The first boundary record and declaration of one CHAT.
// INPUT: One admitted source input, normalized without changing its meaning.
// REQUEST: The part of one admitted INPUT concerning one PROJECT.
// INTENT: One requested singular outcome with an AIM and ISC.
// CHAT-RESPONSE: A reference and report for an actually emitted response answering an INTENT.
// CHAT-OUTPUT: The closure profile of the last actually emitted response of the CHAT.

// InterfaceDirection; origin=COMPLETION. Source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Direction is a local field completion for component interfaces, consistent with https://martinfowler.com/eaaCatalog/separatedInterface.html. It is not presented as an ISO-prescribed enum.
// INBOUND: The declared interaction carries input or calls from outside the named owner-component into that component.
// OUTBOUND: The declared interaction carries output or calls from the named owner-component to its environment.
// BIDIRECTIONAL: The declared boundary contract explicitly covers both directions relative to the named owner-component.
#InterfaceDirection: "INBOUND" | "OUTBOUND" | "BIDIRECTIONAL"

// EvaluationMode; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt; CURRENT-STATUS-INPUT:2026-11-26
// D: An evaluation performed by a tool against explicit criteria.
// S: A semantic evaluation performed by reading against explicit criteria.

// LifecyclePhase; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/lifecycle.txt
// INCEPTION: Establish need and desired outcome.
// FORMULATION: Specify requirements, design and component behaviour.
// REALIZATION: Implement the approved design and specification.
// VERIFICATION: Establish conformance of the identified candidate.
// VALIDATION: Establish fitness for intended use in the target environment.
#LifecyclePhase: "INCEPTION" | "FORMULATION" | "REALIZATION" | "VERIFICATION" | "VALIDATION"

// EngineeringProcess; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/lifecycle.txt
// INCEPTION: Establish NEED, goals, objectives and governance.
// DESIGN: Develop system architecture or DESIGN.
// SPECIFICATION: Produce or revise requirements or component SPEC.
// IMPLEMENTATION: Realize approved DESIGN/SPEC within BUILD.
// VERIFICATION: Check conformance in BUILD.
// VALIDATION: Check intended use in STAGING.
// REFLECTION: Evaluate deviations between expected and actual outcomes.
// PACKAGING: Assemble accepted outcomes and evidence for delivery.
// DELIVERY: Transfer deliveries to their receiver.

// LifecycleState; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue; CURRENT-AUDIT-INPUT:2026-11-26
// PROPOSED: The applicable normative statement, specification, ADR, requirement, candidate or proposal is submitted for review or approval.
// APPROVED: The applicable subject revision has received actual approval from its authorized decision actor; execution and acceptance remain separate.
// VERIFIED: Qualifying conformance checks passed for the current REQUIREMENT revision and the authorized verification decision is recorded.
// VALIDATED: Qualifying intended-use validation acceptance follows verification for the current REQUIREMENT revision and scope.
// SUPERSEDED: An identified actual successor replaces the subject revision while its prior meaning and evidence remain historical.
// CANCELED: The applicable subject has an actual cancellation decision from its governing authorized actor; retain its history without implying failure or replacement.
#LifecycleState: "PROPOSED" | "APPROVED" | "VERIFIED" | "VALIDATED" | "SUPERSEDED" | "CANCELED"

// RequirementRoot; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
// PRODUCT: Externally exposed capabilities or required target-actor conditions.
// SYSTEM: System architecture, interacting mechanisms or solution constraints.

// ModelRelationKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/ontology.txt
// GENERIC: A subtype/is-a relation.
// PARTITIVE: A whole/part or declared containment relation.
// ASSOCIATIVE: A declared non-hierarchical association such as allocation, ownership or traceability.
#ModelRelationKind: "GENERIC" | "PARTITIVE" | "ASSOCIATIVE"

// RuleModality; origin=COMPLETION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt; CURRENT-INPUT:2026-11-26
// MUST: Obligation that applies under the rule's stated condition.
// MUST-NOT: Prohibition that applies under the rule's stated condition.
// MAY: Permission within existing authority and scope.

// PathOperation; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/plan.cue#PlanChange; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/plan/ADD.txt
// ADD: Create the target file with its specified content.
// UPDATE: Modify the existing target file as specified.
// MOVE: Relocate source-path to path while preserving the specified content and migrating affected references.
// REMOVE: Remove the authorized target file and verify its absence and corresponding deletion.
#PathOperation: "ADD" | "UPDATE" | "MOVE" | "REMOVE"

// ProtocolIODirection; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt
// INPUT: A required or optional value received by the protocol.
// OUTPUT: A declared value, result or explicitly permitted message produced by the protocol.
#ProtocolIODirection: "INPUT" | "OUTPUT"

// IntentAim; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/transcript.cue
// CHANGE: Produce a transition in the declared target state.
// EXECUTE: Perform an authorized operation under its governing procedure.
// OBSERVE: Obtain facts while leaving the observed target unchanged.
// CHECK: Evaluate an identified target against a criterion using evidence.
// DEFINE: Establish the meaning or prescribed structure of a declared item.
// AUDIT: Systematically examine a declared scope against its applicable requirements and evidence obligations.
// RESEARCH: Obtain and assess sources to resolve a declared information need.

// ReadinessState; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// NOT-ASSESSED: Required evidence has not been evaluated.
// NOT-READY: Evaluation found missing/failed/stale criteria or an unmet activation condition.
// READY: Every criterion and activation condition for the specified scope and candidate has qualifying evidence.
#ReadinessState: "NOT-ASSESSED" | "NOT-READY" | "READY"

// StatementForm; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// DESCRIPTION: Textual definition or required behaviour.
// CONSTRAINT: Mandatory limit or prohibition.
// SCALAR: Measured quality using Scale, Meter and an authorized target.

// ReferenceDirection; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// INBOUND: Entry used by a caller.
// OUTBOUND: Dependency consumed by this scope.
// BOTH: Explicitly mapped in both directions.
#ReferenceDirection: "INBOUND" | "OUTBOUND" | "BOTH"

// CheckMethod; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// INSPECTION: Examine a specified information item.
// ANALYSIS: Derive a result from stated premises and observations.
// DEMONSTRATION: Observe intended use under declared conditions.
// TEST: Execute a defined case and compare observed with expected results.

// RequirementRoot; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
// PRODUCT: Externally exposed capabilities or required target-actor conditions.
// SYSTEM: System architecture, interacting mechanisms or solution constraints.
#RequirementRoot: "PRODUCT" | "SYSTEM"

// ScopeType; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
// COMPONENT: Allocated responsibility within one component.
// CROSSCUTTING: Responsibility spanning components or the product/project.

// RuleModality; origin=COMPLETION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt; CURRENT-INPUT:2026-11-26
// MUST: Obligation that applies under the rule's stated condition.
// MUST-NOT: Prohibition that applies under the rule's stated condition.
// MAY: Permission within existing authority and scope.
#RuleModality: "MUST" | "MUST-NOT" | "MAY"

// ProtocolIODirection; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt
// INPUT: A required or optional value received by the protocol.
// OUTPUT: A declared value, result or explicitly permitted message produced by the protocol.

// STATUS; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// PASS: The identified criterion or result is satisfied by actual current evidence within its recorded scope.
// FAIL: The identified criterion or result is unsatisfied, with actual evidence and a nonempty explanation of cause and required resolution.
#STATUS: "PASS" | "FAIL"

// LifecycleState; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue; CURRENT-AUDIT-INPUT:2026-11-26
// PROPOSED: The applicable normative statement, specification, ADR, requirement, candidate or proposal is submitted for review or approval.
// APPROVED: The applicable subject revision has received actual approval from its authorized decision actor; execution and acceptance remain separate.
// VERIFIED: Qualifying conformance checks passed for the current REQUIREMENT revision and the authorized verification decision is recorded.
// VALIDATED: Qualifying intended-use validation acceptance follows verification for the current REQUIREMENT revision and scope.
// SUPERSEDED: An identified actual successor replaces the subject revision while its prior meaning and evidence remain historical.
// CANCELED: The applicable subject has an actual cancellation decision from its governing authorized actor; retain its history without implying failure or replacement.

// ScopeType; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/contract.cue
// COMPONENT: Allocated responsibility within one component.
// CROSSCUTTING: Responsibility spanning components or the product/project.
#ScopeType: "COMPONENT" | "CROSSCUTTING"

// AcceptanceKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/capability-acceptance.cue
// VERIFICATION: Positive scoped verification acceptance.
// VALIDATION: Positive scoped intended-use validation acceptance.
// PRODUCT: PO acceptance of the product candidate supported by applicable stage acceptances.

// StatementForm; origin=COMPLETION. Source: CURRENT-INPUT:2026-11-26
// DESCRIPTION: Textual definition or required behaviour.
// CONSTRAINT: Mandatory limit or prohibition.
// SCALAR: Measured quality using Scale, Meter and an authorized target.
#StatementForm: "DESCRIPTION" | "CONSTRAINT" | "SCALAR"

// InterfaceDirection; origin=COMPLETION. Source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Direction is a local field completion for component interfaces, consistent with https://martinfowler.com/eaaCatalog/separatedInterface.html. It is not presented as an ISO-prescribed enum.
// INBOUND: The declared interaction carries input or calls from outside the named owner-component into that component.
// OUTBOUND: The declared interaction carries output or calls from the named owner-component to its environment.
// BIDIRECTIONAL: The declared boundary contract explicitly covers both directions relative to the named owner-component.

// TaskStatus; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// null: No current execution has started or established a terminal result; the TASK may already be registered.
// in progress: Actual execution or assessment has started, without a terminal TASK result.
// done: The required TASK contribution is complete with current passing evidence for every applicable criterion.
// failed: Observed terminal failure of the TASK contribution; WORK-backed TASKS require terminal WORK FAIL under the governing recovery procedure.
#TaskStatus: null | "in progress" | "done" | "failed"

// WorkStatus; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.

// TranscriptRecordKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript/wire.txt
// THREAD: One declaration of the thread whose history this transcript preserves.
// CHAT-INPUT: The first boundary record and declaration of one CHAT.
// INPUT: One admitted source input, normalized without changing its meaning.
// REQUEST: The part of one admitted INPUT concerning one PROJECT.
// INTENT: One requested singular outcome with an AIM and ISC.
// CHAT-RESPONSE: A reference and report for an actually emitted response answering an INTENT.
// CHAT-OUTPUT: The closure profile of the last actually emitted response of the CHAT.
#TranscriptRecordKind: "THREAD" | "CHAT-INPUT" | "INPUT" | "REQUEST" | "INTENT" | "CHAT-RESPONSE" | "CHAT-OUTPUT"

// SourceTextKind; origin=NORMALIZATION. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/transcript.txt
// INPUT: Runtime-supplied text admitted as an input.
// RESPONSE: Runtime-emitted response text, including a final CHAT-OUTPUT.

// WorkStatus; origin=OWNER. Source: CURRENT-STATUS-INPUT:2026-11-26
// Exact alias of STATUS; inherit its values and meanings. Nullable result fields admit null separately.
#WorkStatus: #STATUS

// AttemptKind; origin=SOURCE. Source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/work.cue
// EXECUTION: An observed execution under the original or a corrective execution directive.
// VERIFICATION: An observed assessment under the original verification directive against the identified result.

// ARCHETYPE_BINDING: Bind one system/design scope to its selected top-level DESIGN-PATTERN and make the selection and applicability explicit.
// Owner: system-contract.txt
// Origin: COMPLETION; source: OWNER request 2026-11-26: complete and normalize the requested file/record/field pack. Historical file responsibilities: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/storage/threads/gm-tpm/thread-20261122-03/input-1.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/projects/gm-tpm/project-contract.txt. Parent-provided canonical definition: SYSTEM-ARCHETYPE = top-level selected DESIGN-PATTERN. Owner task permits normalized completion
#ARCHETYPE_BINDING: close({
  // [M] Stable record identity within the declared project/scope; never reused for a different design entity.
  "id": #ID
  // [M] Revision of this record's controlled meaning; distinguish it from the implementation or runtime version.
  "revision": #Text
  // [M] The system/design scope for which a top-level DESIGN-PATTERN is selected.
  "scope-ref": #Ref
  // [M] The SYSTEM_DESIGN governed by this selection.
  "design-ref": #Ref
  // [M] The single selected top-level DESIGN-PATTERN in the canonical pattern registry, including its primary source.
  "pattern-ref": #Ref
  // [M] Why this pattern fits the scope's requirements, concerns and structural forces.
  "selection-rationale": #Text
  // [M] Canonical requirements materially influencing selection; an empty list requires another explicit source basis.
  "requirement-refs": [...#Ref]
  // [M] Local design rules/decisions/invariants that realize the selected pattern's mechanism.
  "design-rule-refs": [#Ref, ...#Ref]
  // [O] Permitted local choices that preserve the selected pattern's essential mechanism.
  "variation-points"?: [...#Text]
  // [C] Explicit governed decisions explaining departures from the pattern and their consequences. Condition: The design departs from the selected pattern's mechanism or adopted constraints.
  "deviation-refs"?: [...#Ref]
  // [M] Declared checks for the essential pattern mechanism in this design; declaration does not imply execution.
  "conformance-check-refs": [#Ref, ...#Ref]
  // [M] References to owner decisions, requirements, source records or adopted authorities establishing this record's meaning.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: SYSTEM-ARCHETYPE means the selected top-level DESIGN-PATTERN; it is not an app-category enum.
// Semantic rule: Resolve exactly one top-level pattern per scope and design revision; secondary patterns remain separate design references.
// Semantic rule: Do not claim conformity when an acknowledged deviation removes the pattern's defining mechanism.
// Semantic rule: Selection is a design decision; it does not imply that implementation or runtime checks have passed.
// Semantic rule: The record is absent until an actual pattern selection exists; mandatory README/template guidance must not invent a selection.

// CHECK_RESULT: Record an actual PASS/FAIL verdict, or null with the actual reason and source for an absent or unexecuted result.
// Owner: One manifest-bound canonical journal or record-carrier location per record identity; worklog.txt is the default. Consumers reference that location without duplicating the record.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology/actions-and-checks.txt; https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/skills/gm/protocols/work/recovery.txt; OWNER request 2026-11-26; CURRENT-STATUS-INPUT:2026-11-26
#CHECK_RESULT: close({
  // [M] Stable identity of this check-result observation.
  "check-result-id": #ID
  // [M] Canonical CHECK or MODEL_CHECK definition.
  "check-ref": #Ref
  // [M] Exact governed criterion revision evaluated.
  "criterion-ref": #Ref
  // [M] Candidate, file, record or runtime evaluated.
  "target-ref": #Ref
  // [M] Exact evaluated target revision or immutable snapshot.
  "target-revision": #Text
  // [M] Declared INSPECTION, ANALYSIS, DEMONSTRATION or TEST method.
  "method": #CheckMethod
  // [M] Repeatable procedure or command definition.
  "method-ref": #Ref
  // [M] Actual evaluation inputs; may be empty for an unexecuted check.
  "input-refs": [...#Ref]
  // [M] Canonical expected result and pass condition.
  "expected-result-ref": #Ref
  // [M] Actual observation; empty only when no actual observation exists. A null verdict must not erase genuinely observed partial facts.
  "observed-result": string
  // [M] Actual PASS or FAIL for this check, or null for no established result/no execution; CheckStatus is an exact STATUS alias.
  "status": #CheckStatus | null
  // [M] Actual failed criterion or prerequisite, its factual cause/explanation and required resolution; nonempty for FAIL, empty for PASS or null.
  "FailStatusInfo": string
  // [C] Actual performer when a check or its interrupted observation occurred. Condition: Required for PASS or FAIL; permitted for null only when an actual performer and attempted check are evidenced; otherwise omitted.
  "performer-ref"?: #Ref
  // [C] Actual check completion time when known; never the later record time substituted for an unknown observation. Condition: Required for PASS or FAIL when actual completion time is evidenced; permitted for null only if an actual completed observation is known. Omit unavailable historical time and explain it.
  "observed-at"?: #Time
  // [M] Actual time this immutable check observation or absent-result record is written.
  "recorded-at": #Time
  // [M] References to the actual observations supporting the result.
  "evidence-refs": [...#Ref]
  // [C] Actual reason a result is absent/unexecuted, or why an original observation timestamp is unavailable; this does not discharge a criterion. Condition: Required when status is null; also required for an executed historical check whose observed-at time is unavailable.
  "reason"?: #Text
  // [C] Actual governing instruction, unmet prerequisite source or observation establishing why this result is absent; no synthetic authority. Condition: Required when status is null; identify the actual reason source even when the check is prohibited or not performed.
  "reason-source-ref"?: #Ref
  // [C] Exact immutable structured failure-detail version when one is actually bound; the required FailStatusInfo TEXT remains complete. Condition: Required when an actual FAIL_STATE_INFO detail record is bound to this FAIL; otherwise omitted.
  "fail-state-info-ref"?: #Ref
})
// Semantic rule: Record PASS or FAIL only after this identified check actually executes; retain nonempty current evidence and exact target/criterion revisions.
// Semantic rule: An actually performed eligibility or prerequisite assessment can FAIL with its cause and resolution. A dependent check that did not run remains null with reason and reason-source-ref; do not copy the prerequisite verdict onto that unexecuted check.
// Semantic rule: Null records no established verdict. It does not satisfy or waive an applicable obligation; resolve scope/applicability through the governing criterion instead of inventing a NOT-APPLICABLE status.
// Semantic rule: Resolve the actual current caller instruction before executing or deferring a check. If it prohibits the check, retain null with that exact instruction as reason source; a historical authoring restriction creates no new prohibition or execution receipt.
// Semantic rule: Keep recorded-at separate from observed-at. Disclose absent historical completion-time evidence rather than backdating a result.
// Semantic rule: When target, criterion or governing scope changes, reassess affected result applicability before acceptance. Preserve the old record unchanged.
// Semantic rule: Keep acceptance and ADD decisions in their own carriers; a CHECK_RESULT grants no permission.
// Semantic rule: Persist each result as its own identified entry in the manifest-bound carrier. ATTEMPT and other records reference it; do not add undeclared embedded record bodies.
// Semantic rule: An unexecuted null result needs no ATTEMPT. A later actual execution or newly evidenced verdict gets a new result identity; preserve the earlier null observation and its reason.
// Semantic rule: FailStatusInfo is required TEXT: when status is FAIL, give a nonempty factual failure explanation/cause and the required resolution or resumption action; otherwise use the empty string. State an unknown root cause honestly and the action needed to establish it. A detail reference alone is not this text, and a proposed remedy is not evidence of completed correction.

// CRITERION: Define an observable predicate before inspecting the candidate.
// Owner: The owning REQUIREMENT/OBJECTIVE/INTENT or explicitly bound criteria section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#CRITERION: close({
  // [M] Stable identity within its owning obligation.
  "criterion-id": #ID
  // [M] Exactly one canonical obligation or ISC.
  "owner-ref": #Ref
  // [M] Description, constraint or scalar criterion.
  "statement-form": #StatementForm
  // [M] Applicability and setup conditions.
  "condition": #Text
  // [M] Selected evaluation method.
  "method": #CheckMethod
  // [M] Exact required observations or supplied inputs.
  "inputs": [#Text, ...#Text]
  // [M] Procedure that evaluates this criterion.
  "action": #Text
  // [M] Observable pass predicate and explicit failure condition.
  "expected-result": #Text
  // [M] Evidence needed to support the result.
  "evidence-required": #Text
  // [C] Measurement scale and unit. Condition: statement-form is SCALAR
  "scale"?: #Text
  // [C] Measurement procedure. Condition: statement-form is SCALAR
  "meter"?: #Text
  // [C] Authorized target including context and units. Condition: statement-form is SCALAR
  "goal"?: #Text
  // [O] Authorized unacceptable threshold, if separately agreed.
  "fail"?: #Text
  // [M] Authority for the criterion and target.
  "source-refs": [#Ref, ...#Ref]
})
// Semantic rule: Separate criterion definitions from observed CHECK_RESULT records.
// Semantic rule: Keep one ISC per INTENT; if decomposed, the referenced criterion defines one conjunctive success predicate rather than several unrelated outcomes.

// PRODUCT_CAPABILITY: Identify a product capability exposed through its surface to target actors for a specified outcome under conditions.
// Owner: product-contract.txt capability index and one canonical capability record.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/capability-acceptance.cue

// DEFINITION_USE: Register the versioned use of one canonical model or protocol definition in a declared scope.
// Owner: The uniquely manifest-bound MODEL or PROTOCOL use registry for the scope, normally model.txt or protocol.txt. When either legacy filename remains a definition body, bind the corresponding use registry to a different unique physical path under the same use-registry template.
// Origin: NORMALIZATION; source: CURRENT-INPUT:2026-11-26; normalization of 'used models' and 'used protocols'
#DEFINITION_USE: close({
  // [M] Stable catalog use identity, distinct from the referenced definition identity.
  "use-id": #ID
  // [M] Exact canonical MODEL or PROTOCOL definition locator, not a copied body.
  "definition-ref": #Ref
  // [M] Pinned definition revision/version; agrees with the revision encoded in definition-ref or its SOURCE_REF.
  "definition-revision": #Text
  // [M] Why this definition is used in the target scope.
  "purpose": #Text
  // [M] Concrete actors, process points or responsibilities using the definition.
  "use-context": #Text
  // [M] Scope in which this use applies.
  "scope-ref": #Ref
  // [M] Actual intended roles/processes/components consuming the definition.
  "consumer-refs": [#Ref, ...#Ref]
  // [M] Canonical FILE_BINDING or dependency bindings locating the definition and its required resources.
  "binding-refs": [#Ref, ...#Ref]
  // [M] Governing authority/readiness/entry conditions that permit this use.
  "activation-refs": [#Ref, ...#Ref]
  // [M] Canonical requirements served by this use.
  "requirement-refs": [...#Ref]
  // [M] Exact model sections or protocol provisions used; empty only when the entire definition is the declared binding.
  "provision-refs": [...#Ref]
  // [M] Actual use/readiness evidence, when available; empty does not imply activation.
  "evidence-refs": [...#Ref]
})
// Semantic rule: This use catalog is an index of canonical definitions, not a duplicate body or an execution journal.
// Semantic rule: Pin the referenced definition; never resolve 'latest' silently for already governed work.
// Semantic rule: Listing a definition does not establish runtime activation, execution, verification or acceptance.
// Semantic rule: One scope may have several uses of the same definition when their contexts/bindings differ; do not duplicate identical use entries.
// Semantic rule: Generic body templates define canonical protocols/<slug>.txt and models/<slug>.txt, and may also govern product-model.txt/project-model.txt.
// Semantic rule: This catalog interpretation retains its r3 NORMALIZATION provenance; it does not claim separate historical approval.
// Semantic rule: The manifest resolves a use registry but does not become the owner of its MODEL_USE or PROTOCOL_USE records. Preserve one role per physical binding; an existing definition body and its alternative use registry have distinct bindings.

// MODEL_USE: Reference one canonical MODEL definition used in the scope.
// Owner: The uniquely manifest-bound MODEL use registry, normally model.txt; an alternative unique physical path is required when legacy model.txt retains its MODEL_DEFINITION body role.
// Origin: NORMALIZATION; source: CURRENT-INPUT:2026-11-26; normalization of 'used models' and 'used protocols'

// FILE_METADATA: Identify a governed file and its actual revision.
// Owner: Every governed file except immutable raw INPUT/RESPONSE bodies.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/schemas/metadata.cue
#FILE_METADATA: close({
  // [M] Stable file identity in its project or scope.
  "file-id": #ID
  // [M] Actual semantic version under the project revision policy.
  "file-version": #Text
  // [M] Owning project identifier.
  "project-id": #ID
  // [M] One sentence naming the responsibility of this file.
  "file-purpose": #Text
  // [M] One declared document or supporting-definition role; resolve it from the governing binding when the established physical header omits this decoded field.
  "file-type": #DocumentType
  // [O] Ordered governing source references; replaces the ambiguous legacy normative field.
  "normative-sources"?: [...#Ref]
  // [O] Optional evidenced lifecycle state of this document revision; use shared artifact applicability values and the linked lifecycle record.
  "lifecycle-state"?: #ArtifactLifecycleState
  // [C] Actual certification time only when a real certification occurred. Condition: certified-by is present
  "certified-at"?: #Time
  // [C] Actual certifier identity; never a decorative author field. Condition: certified-at is present
  "certified-by"?: #ID
  // [C] Canonical LIFECYCLE_RECORD supporting the recorded state, subject revision and authority. Condition: lifecycle-state is present
  "lifecycle-record-ref"?: #Ref
})
// Semantic rule: Keep raw message payloads unchanged; place their metadata in SOURCE_TEXT and transcript framing.
// Semantic rule: Do not claim certification from internal review.
// Semantic rule: Map legacy normative to normative-sources only after establishing the actual referenced sources.
// Semantic rule: Use lifecycle-state for shared lifecycle values; an administrative STATUS, authoring note, or certification is not a substitute.
// Semantic rule: Any SUPERSEDED claim resolves an actual successor from the canonical lifecycle evidence.
// Semantic rule: For a frozen candidate, record later lifecycle decisions externally; never edit the frozen candidate merely to stamp a later state.
// Semantic rule: Metadata is a decoded semantic view. Preserve established physical header framing; explicitly resolve a field from the manifest when the source format carries it there, without inventing a new chronological wire record.

// SOURCE_REF: Identify evidence of a definition, decision or observation.
// Owner: One explicitly bound source registry of the using template or project; definition source labels are provenance, not populated SOURCE_REF instances.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// INVARIANT: State one condition preserved throughout its applicability scope.
// Owner: invariants.txt or one uniquely owned local INVARIANTS section in the scoped model, protocol or terminology document; inherited sections contain references only.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#INVARIANT: close({
  // [M] Stable invariant identity.
  "invariant-id": #ID
  // [M] Exact affected states, actors, files and operations.
  "scope": #Text
  // [M] One imperative or predicate; no mixed unrelated rules.
  "statement": #Text
  // [M] Required preservation or prohibition.
  "polarity": "MUST" | "MUST-NOT"
  // [M] Activation condition, always if unconditional.
  "condition": #Text
  // [M] Authority and inherited invariant references.
  "source-refs": [#Ref, ...#Ref]
  // [M] Checks demonstrating preservation on applicable normal and failure paths.
  "check-refs": [#Ref, ...#Ref]
  // [M] Required response to an observed violation.
  "failure-action": #Text
  // [O] Manifest values used by this predicate.
  "configuration-refs"?: [...#Ref]
})
// Semantic rule: Reference inherited rules without copying their text into another normative owner.
// Semantic rule: Keep model-specific invariants in that model; keep universal authoring rules in the template.
// Semantic rule: Bind each invariant-id to one canonical owner; a local section may author only its local rule and must reference inherited rules without copying writable normative text.

// QUESTION: Preserve one actual question, its answer and promoted decision references.
// Owner: open-questions.txt.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/records/open-question-entries.txt

// MODEL_CHECK: Define a local evaluation of model invariants/outcomes, with actual results owned elsewhere.
// Owner: MODEL.CHECK
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26
#MODEL_CHECK: close({
  // [M] Stable numbered local check identity.
  "check-id": #ID
  // [M] Canonical INVARIANT records this check evaluates.
  "invariant-refs": [...#Ref]
  // [M] Exact model relation, state, branch or outcome being checked.
  "target-ref": #Ref
  // [M] Canonical #CRITERION deciding this check.
  "criterion-ref": #Ref
  // [M] Case-specific bindings of the canonical criterion inputs, including normal/adverse case values; do not redefine the criterion.
  "input": #Text
  // [M] Case-specific execution bindings of the canonical criterion action; preserve its required procedure.
  "action": #Text
  // [M] D tool evaluation or S semantic reading.
  "evaluation-mode": #EvaluationMode
  // [M] Read-only method from the canonical CRITERION.
  "method": #CheckMethod
  // [M] Read-only predicate from CRITERION.expected-result; never an independent success threshold.
  "pass-condition": #Text
  // [M] Expected verdict of the enclosing conformance check when the subject behaves as its canonical CRITERION requires; prescribed PASS is not an observed result.
  "expected-check-result": "PASS"
  // [M] Read-only evidence requirements from the canonical CRITERION.
  "required-evidence": #Text
  // [M] Empty in the canonical MODEL_CHECK definition. An external read-only run/evidence/acceptance projection may resolve canonical CHECK_RESULT references by pinned check-definition reference, criterion revision and target revision; it does not modify the definition.
  "result-refs": [...#Ref]
})
// Semantic rule: Keep result-refs empty in every canonical MODEL_CHECK definition, including after evaluation; never append runtime result references to frozen MODEL bytes.
// Semantic rule: criterion-ref resolves to #CRITERION. Resolve actual CHECK_RESULT records through the external run/evidence/acceptance projection using the pinned check-definition reference, criterion revision and target revision; keep one canonical result owner.
// Semantic rule: Keep actual execution state separate from the prescribed expected result.
// Semantic rule: No PASS can follow solely from this prose or from a cited template.
// Semantic rule: Apply CHECK_RESULT's current-caller execution/deferral rule; this definition implies no check execution or validation verdict.
// Semantic rule: Each local invariant is covered by at least one deciding check.
// Semantic rule: Keep method, pass-condition and required-evidence derived from criterion-ref.
// Semantic rule: Permit input/action to bind a concrete case only within the canonical criterion; change that criterion through its owner before changing its meaning.
// Semantic rule: For a negative case, correct rejection of invalid input satisfies the canonical criterion and yields an actual PASS. Expected subject rejection is described by the criterion and its case bindings, not by assigning the enclosing conformance check an expected FAIL.
// Semantic rule: If a test specimen intentionally causes a lower-level check to FAIL, keep that actual lower-level result as an identified fixture or observation and assess a separate explicit enclosing criterion. Never relabel an actual failed applicable criterion as passing acceptance evidence.

// PROTOCOL_PURPOSE: Describe the protocol service and trace it to the canonical NEED, objectives and requirements when a project-specific application supplies those bindings.
// Owner: PROTOCOL.PURPOSE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt

// MODEL_CONCEPT: Reference a controlled concept without creating another definition.
// Owner: MODEL.CONCEPT
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_CONCEPT: close({
  // [M] Reference to the canonical TERM definition.
  "term-ref": #Ref
  // [M] How this concept participates in this MODEL.
  "role-in-model": #Text
  // [M] Pinned SOURCE_REF locating the applicable terminology definition.
  "source-ref": #Ref
})
// Semantic rule: Do not restate an independently editable term definition here.
// Semantic rule: A new concept is admitted through terminology ownership before use.

// MODEL_RELATION: Specify one typed relation and its target cardinality.
// Owner: MODEL.RELATION
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/ontology.txt

// MODEL_PROTOCOL_CALL: Bind a model step to the exact protocol provision and exchanged information.
// Owner: MODEL.PROTOCOL
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_PROTOCOL_CALL: close({
  // [M] MODEL_STEP governed by this call.
  "step-ref": #Ref
  // [M] Calling actor/role.
  "actor-ref": #Ref
  // [M] Pinned protocol definition and version.
  "protocol-ref": #Ref
  // [M] Exact entry/execution/exit provisions called.
  "provision-refs": [#Ref, ...#Ref]
  // [M] Actual input record/schema references required by the call.
  "input-refs": [...#Ref]
  // [M] Declared output record/schema references passed onward.
  "output-refs": [...#Ref]
  // [M] Governing readiness/activation condition for this call.
  "bootstrap-condition": #Text
  // [M] Receiving step or gate using the output.
  "successor-ref": #Ref
})
// Semantic rule: Do not invoke a protocol merely because its file exists.
// Semantic rule: Read exact dependencies at the pinned revision before the call.
// Semantic rule: The call returns its actual outcome; it does not grant the caller broader authority.

// MODEL_STATE_SET: Define one closed state axis within a MODEL and its ownership.
// Owner: MODEL.STATE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26

// MODEL_RECORD_BINDING: Locate a canonical record type/carrier and identify authorized writers/readers.
// Owner: One uniquely owned binding declaration in MODEL.RECORD or PROTOCOL.FILES AND RECORDS, according to its containing definition. References resolve the canonical schema, FILE_BINDING/carrier and actual actor assignments; reuse does not create another owner for those facts.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_RECORD_BINDING: close({
  // [M] Canonical record schema definition.
  "record-type-ref": #Ref
  // [M] Canonical FILE_BINDING or carrier path definition.
  "carrier-ref": #Ref
  // [M] Authorized writer roles and governing assignment references.
  "writer-refs": [#Ref, ...#Ref]
  // [M] Intended reader roles.
  "reader-refs": [...#Ref]
  // [M] Source controlling write/read authority.
  "authority-ref": #Ref
  // [M] Immutable, append-only or conditionally replaceable behavior prescribed by the source.
  "update-rule": #Text
  // [O] Applicable RESTORATION_POINT definition; an actual checkpoint instance remains in the canonical progress carrier.
  "restoration-point-ref"?: #Ref
})
// Semantic rule: One fact has one canonical carrier; projections identify their source.
// Semantic rule: Carrier placement does not create authority.
// Semantic rule: Keep serialization in its canonical schema/template; refer to it here.

// RULE: Define one singular prescriptive condition, its authority and enforcement.
// Owner: The uniquely bound RULE section of a canonical MODEL definition or explicitly identified rule provisions of a canonical PROTOCOL definition; never the model.txt/protocol.txt use catalogs.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt

// MODEL_RELATION: Specify one typed relation and its target cardinality.
// Owner: MODEL.RELATION
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/ontology.txt
#MODEL_RELATION: close({
  // [M] Stable identity of this relation within the model or ontology.
  "relation-id": #ID
  // [M] Canonical source entity/concept.
  "source-ref": #Ref
  // [M] Generic, partitive or associative relation kind.
  "kind": #ModelRelationKind
  // [M] Controlled relationship name, such as concerns, contains, binds or implements.
  "predicate": #Text
  // [M] Canonical target entity/concept.
  "target-ref": #Ref
  // [M] Minimum target count for one source instance.
  "min-targets": #Natural
  // [M] Maximum target count; null means unbounded.
  "max-targets": #Natural | null
  // [O] Condition under which this relation applies.
  "condition"?: #Text
  // [M] Source establishing the relation and cardinality.
  "authority-ref": #Ref
})
// Semantic rule: When max-targets is finite it is at least min-targets.
// Semantic rule: A relation is not an execution sequence.
// Semantic rule: Use min=1/max=1 for exactly one; min=0/max=null for zero or more.
// Semantic rule: Keep canonical relation ownership in one ontology/model location and reference it elsewhere.

// MODEL_STEP: Define one ordered action step in a MODEL process.
// Owner: MODEL.PROCESS
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt

// MODEL_SCOPE: State the MODEL purpose, boundary, actors and conditions under which it applies.
// Owner: MODEL.SCOPE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_SCOPE: close({
  // [M] What the MODEL enables its target actors to understand or do; reference FILE_METADATA purpose when it is the same fact.
  "purpose": #Text
  // [M] The product, project, process or structure described.
  "subject": #Text
  // [M] Included responsibilities, entities and actions.
  "in-scope": #Text
  // [M] Explicit relevant exclusions and boundary conditions.
  "out-of-scope": #Text
  // [M] Canonical ACTOR or ROLE references that use or execute this model.
  "actor-refs": [#Ref, ...#Ref]
  // [M] Conditions for model application, including required authority/readiness.
  "activation-condition": #Text
  // [M] Evidence establishing activation conditions; empty indicates no claimed activation.
  "readiness-evidence-refs": [...#Ref]
  // [M] Authority source under which the MODEL can govern the declared scope.
  "authority-ref": #Ref
})
// Semantic rule: A proposed MODEL states its activation conditions.
// Semantic rule: Publication does not by itself grant readiness or authority.
// Semantic rule: Boundary excludes neither necessary domain obligations nor previously approved constraints merely for convenience.

// MODEL_CONCEPT: Reference a controlled concept without creating another definition.
// Owner: MODEL.CONCEPT
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt

// MODEL_STATE_SET: Define one closed state axis within a MODEL and its ownership.
// Owner: MODEL.STATE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26
#MODEL_STATE_SET: close({
  // [M] Unique local state axis identity.
  "state-set-id": #ID
  // [M] Entity or exact canonical state-bearing field whose state this axis describes. An enum used through a nullable field must resolve that precise field binding.
  "unit-ref": #Ref
  // [C] Locally owned nonempty closed state values only when no shared canonical enum owns this axis. Condition: No existing canonical enum is referenced by enum-ref
  "values"?: [#MODEL_STATE_VALUE, ...#MODEL_STATE_VALUE]
  // [M] Initial canonical value, or actual null only where the identified state domain or canonical field admits it. Null for a nullable result field does not become a member of its non-null STATUS enum.
  "initial-value": #Text | null
  // [M] Declared terminal values from the same set; empty if the process has no terminal state.
  "terminal-values": [...#Text]
  // [M] Actor/role authorized to record current state.
  "owner-ref": #Ref
  // [M] One canonical state or ledger carrier.
  "carrier-ref": #Ref
  // [M] Allowed MODEL_TRANSITION records.
  "transition-refs": [...#Ref]
  // [M] Applicable restoration definitions.
  "restoration-point-refs": [...#Ref]
  // [C] One canonical enum definition; omit the local values field instead of copying its values. Condition: An existing canonical enum owns this state axis
  "enum-ref"?: #Ref
})
// Semantic rule: State values are local to the unit; do not combine unrelated TASK/WORK/approval/readiness axes.
// Semantic rule: A state set may refer to an already canonical enum instead of copying its values into a second owner.
// Semantic rule: State ownership is distinct from readers and evidence producers.
// Semantic rule: Select exactly one authoritative representation: enum-ref or local values; never both.
// Semantic rule: Resolve initial-value against the selected canonical enum/local set and the exact canonical field binding. Admit actual null only if that domain or field explicitly permits it; never use the string "null".
// Semantic rule: For WORK/ATTEMPT/CHECK result axes, STATUS and its exact aliases retain only PASS/FAIL. The corresponding canonical field admits null separately; initial null creates no extra enum member or local copy of the domain.
// Semantic rule: Resolve terminal-values against the selected canonical enum/local set and governing transition rules. In the current TASK/WORK/result profile, null is absence of a result and is not a terminal outcome.

// MODEL_STATE_VALUE: Define the meaning and invariant conditions of one local state value.
// Owner: MODEL_STATE_SET.values
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26

// MODEL_STATE_VALUE: Define the meaning and invariant conditions of one local state value.
// Owner: MODEL_STATE_SET.values
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26
#MODEL_STATE_VALUE: close({
  // [M] Canonical local state value, unique within its containing set; actual null only when that local domain explicitly declares it. A local value does not extend another canonical enum.
  "value": #Text | null
  // [M] Condition represented by the value.
  "meaning": #Text
  // [M] Local/shared invariants holding while this value applies.
  "invariant-refs": [...#Ref]
})
// Semantic rule: Do not use a stage name as an execution status unless the domain explicitly defines that axis.
// Semantic rule: An actual state assignment requires the evidence prescribed by its transition.
// Semantic rule: Use this record only for a genuinely local values list. An existing canonical enum is bound through MODEL_STATE_SET.enum-ref instead of restating its members.
// Semantic rule: Nullable use of STATUS permits null in the identified result field, not an extra MODEL_STATE_VALUE in STATUS. Preserve the distinction between an absent field result and a locally declared state-domain member.

// MODEL_RECORD_BINDING: Locate a canonical record type/carrier and identify authorized writers/readers.
// Owner: One uniquely owned binding declaration in MODEL.RECORD or PROTOCOL.FILES AND RECORDS, according to its containing definition. References resolve the canonical schema, FILE_BINDING/carrier and actual actor assignments; reuse does not create another owner for those facts.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt

// MODEL_STEP: Define one ordered action step in a MODEL process.
// Owner: MODEL.PROCESS
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_STEP: close({
  // [M] Stable numbered step identity.
  "step-id": #ID
  // [M] Actor/role responsible for this step.
  "actor-ref": #Ref
  // [M] Observed event or predecessor outcome triggering the step.
  "event": #Text
  // [M] Required state before this step.
  "source-state-ref": #Ref
  // [M] Predicate permitting this step.
  "condition": #Text
  // [M] Bounded action performed under the governing protocol.
  "action": #Text
  // [M] Observable intended result of the step.
  "expected-outcome": #Text
  // [M] Next MODEL_STEP or terminal GATE.
  "successor-ref": #Ref
  // [M] Governing rules/provisions.
  "rule-refs": [#Ref, ...#Ref]
  // [M] Authority/evidence sources establishing the step.
  "source-refs": [#Ref, ...#Ref]
  // [M] Checks deciding its conditions and outcome.
  "check-refs": [#Ref, ...#Ref]
})
// Semantic rule: Do not infer the successor from prose order alone.
// Semantic rule: An actual execution is a WORKLOG/ACTION fact; this MODEL_STEP is its definition.
// Semantic rule: Order steps by explicit predecessor/successor conditions and preserve alternate transitions.

// MODEL_TRANSITION: Define one explicit alternate or normal state transition and its deciding checks.
// Owner: MODEL.PROCESS/STATE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt

// MODEL_TRANSITION: Define one explicit alternate or normal state transition and its deciding checks.
// Owner: MODEL.PROCESS/STATE
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt
#MODEL_TRANSITION: close({
  // [M] Stable transition identity.
  "transition-id": #ID
  // [M] Triggering observed event.
  "event": #Text
  // [M] State before transition.
  "source-state-ref": #Ref
  // [M] Guard that must hold.
  "condition": #Text
  // [M] State after the transition.
  "resulting-state-ref": #Ref
  // [M] Next step, gate or RESTORATION_POINT.
  "successor-ref": #Ref
  // [M] Observable outcome of this branch.
  "expected-outcome": #Text
  // [M] Rules applied to this transition.
  "rule-refs": [#Ref, ...#Ref]
  // [M] Pinned authority sources.
  "source-refs": [#Ref, ...#Ref]
  // [M] Checks deciding the branch and preserved invariants.
  "check-refs": [#Ref, ...#Ref]
})
// Semantic rule: Include failure, interruption, retry and restoration branches only where applicable.
// Semantic rule: Preserve required identity and established effects across permitted retries.
// Semantic rule: A state transition requires its guard and required evidence; a status label alone is insufficient.

// MODEL_PROTOCOL_CALL: Bind a model step to the exact protocol provision and exchanged information.
// Owner: MODEL.PROTOCOL
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt

// PROTOCOL_USE: Reference one canonical PROTOCOL definition used in the scope.
// Owner: The uniquely manifest-bound PROTOCOL use registry, normally protocol.txt; an alternative unique physical path is required when legacy protocol.txt retains its PROTOCOL_DEFINITION body role.
// Origin: NORMALIZATION; source: CURRENT-INPUT:2026-11-26; normalization of 'used models' and 'used protocols'
#PROTOCOL_USE: #DEFINITION_USE

// RECORD_INDEX_ENTRY: Locate a canonical record without creating another definition or writable state.
// Owner: The owning contract, catalog or index section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#RECORD_INDEX_ENTRY: close({
  // [M] Exact canonical record identity.
  "record-id": #ID
  // [M] Record definition name in the record catalog.
  "record-type": #Text
  // [M] Unique owning record locator.
  "record-ref": #Ref
  // [M] Referenced record revision.
  "revision": #Text
  // [M] Why the reader follows this entry.
  "purpose": #Text
})
// Semantic rule: Resolve the canonical record at the exact cited revision. Only an explicitly current view selects current records, and it still records the selected revision; historical references are never silently retargeted.
// Semantic rule: Do not carry an independently editable statement, state, outcome or acceptance decision in this entry.

// DEPENDENCY: Declare one external or shared dependency and its consumer.
// Owner: PROJECT CONTRACT / manifest.txt.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

// RULE: Define one singular prescriptive condition, its authority and enforcement.
// Owner: The uniquely bound RULE section of a canonical MODEL definition or explicitly identified rule provisions of a canonical PROTOCOL definition; never the model.txt/protocol.txt use catalogs.
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/protocols/protocol.txt
#RULE: close({
  // [M] Stable rule or provision identity.
  "rule-id": #ID
  // [M] Obligation, prohibition or permission.
  "modality": #RuleModality
  // [M] One short imperative rule preserving the controlling intent.
  "statement": #Text
  // [M] Applicability predicate; state unconditional applicability explicitly when appropriate.
  "condition": #Text
  // [M] Controlled scope to which this rule applies.
  "scope-ref": #Ref
  // [M] Source permitted to establish the rule.
  "authority-ref": #Ref
  // [M] GATE or MODEL_CHECK references that decide compliance.
  "enforced-by": [#Ref, ...#Ref]
  // [O] Existing rationale/decision reference when material.
  "rationale-ref"?: #Ref
})
// Semantic rule: Do not copy an existing canonical REQUIREMENT or INVARIANT as a second rule; reference it.
// Semantic rule: A rule's authority derives from its source, not its file name or modality.
// Semantic rule: Each rule is independently interpretable and decides one condition.

// MODEL_CHECK: Define a local evaluation of model invariants/outcomes, with actual results owned elsewhere.
// Owner: MODEL.CHECK
// Origin: COMPLETION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/templates/models/model.txt; CURRENT-STATUS-INPUT:2026-11-26

// SCOPE_DESCRIPTION: State the boundary, actors and applicability of a file or model.
// Owner: Owning file SCOPE/Purpose section.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#SCOPE_DESCRIPTION: close({
  // [M] Stable identity of the governed scope.
  "scope-id": #ID
  // [M] Problem and intended outcome of this scope.
  "purpose": #Text
  // [M] Included responsibilities and units.
  "in-scope": [#Text, ...#Text]
  // [M] Material exclusions.
  "out-of-scope": [...#Text]
  // [M] Target and responsible actors.
  "actors": [#Text, ...#Text]
  // [M] Relevant operating conditions.
  "environment": #Text
  // [M] Applicability and activation conditions of this scope; assessed readiness remains in ACCEPTANCE_INDEX.
  "activation-condition": #Text
})

// SOURCE_REF: Identify evidence of a definition, decision or observation.
// Owner: One explicitly bound source registry of the using template or project; definition source labels are provenance, not populated SOURCE_REF instances.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26
#SOURCE_REF: close({
  // [M] Stable local source identifier.
  "source-id": #ID
  // [M] Exact accessible file, message, URI or repository path.
  "locator": #Ref
  // [C] Immutable commit, document revision or message identity. Condition: The source is versioned
  "revision"?: #Text
  // [O] Original source event time when exposed; distinguish it from later recording time.
  "recorded-at"?: #Time
  // [O] Observed author or decision maker.
  "author"?: #Text
  // [M] Why this source may establish or constrain the stated meaning.
  "authority": #Text
  // [M] Specific supported definition or decision boundary.
  "scope": #Text
  // [M] Access, uncertainty and verification limits; use none only when justified.
  "limits": #Text
})
// Semantic rule: Distinguish an owner decision from an assistant proposal or a current repository observation.
// Semantic rule: Preserve a source revision when a later source supersedes its meaning.
// Semantic rule: A compact evidence index lists only locators its ACTOR observed, each a citation, and claims no fully populated SOURCE_REF instance.
// Semantic rule: An actual instance supplies every mandatory field; an URL alone does not establish an author, time, approval or authority.

// TERM: Define one controlled concept once in its language and scope.
// Owner: The consuming project's bound terminology file or its uniquely indexed module.
// Origin: NORMALIZATION; source: https://github.com/qobeat/memo/blob/d5494d8024e3bb2b6c0dd42c6b3e3cf06eb35c0e/normatives/gm/references/terminology.txt
#TERM: close({
  // [M] One canonical designation, preserving the project capitalization rule.
  "term": #Text
  // [M] Stable concept identity independent of spelling.
  "concept-id": #ID
  // [M] Canonical complete definition: one genus plus distinguishing characteristics.
  "definition": #Text
  // [M] Read-only decomposition of the canonical definition into its broader concept or permitted primitive noun.
  "genus": #Text
  // [M] Read-only decomposition of the canonical definition into the distinguishing characteristics.
  "differentia": #Text
  // [M] Authoritative language, English for this pack.
  "language": #Text
  // [M] Domain and boundary in which this definition is canonical.
  "scope": #Text
  // [M] Adopted definition authorities.
  "source-refs": [#Ref, ...#Ref]
  // [O] Ontology relations; do not duplicate them here.
  "relation-refs"?: [...#Ref]
  // [O] Non-normative usage clarification, not a second definition.
  "note"?: #Text
})
// Semantic rule: Keep one concept per term and one canonical term per concept in the same language and scope.
// Semantic rule: Treat typo mappings as input normalization, not additional canonical synonyms.
// Semantic rule: Author definition once; regenerate genus and differentia as its exact semantic decomposition.
// Semantic rule: Do not edit genus or differentia to establish a competing definition.

// ABBREVIATION: Resolve an abbreviation to its one canonical term.
// Owner: ABBREVIATIONS in the consuming project's bound terminology file.
// Origin: COMPLETION; source: CURRENT-INPUT:2026-11-26

