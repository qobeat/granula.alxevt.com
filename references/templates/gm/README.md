PURPOSE
Introduce the PRODUCT of each scope and guide readers to run it, change it and decide its ACCEPTANCE.

SCOPE
Every declared scope; its own scoped product, even when the product is a document or reusable definition library.

FILE MODEL
README is a human entrypoint over CANONICAL contracts, models, design, components, protocols, schemas and evidence.
It has 4 top-level body sections (01 to 04) and 11 subsections, each bound to its parent by its Parent heading line below.
Each section uses SECTION_DEFINITION; its prose references CANONICAL facts without creating competing records.

BASIS REFERENCES
File-specific rationale: Provide a human entry point to operation, change, architecture and ACCEPTANCE.

PAT-REGISTRY — Registry
Mechanism: 1 known lookup point resolves a stable IDENTIFIER to its CANONICAL entity/location/revision.
Source: https://www.martinfowler.com/eaaCatalog/registry.html
Quote: "A well-known object that other objects can use to find common objects".
Limit: Document discovery is an EXPLICIT adaptation of object/service discovery. Location is not APPROVAL/readiness.

Observable fit:
- Owner headings are covered with labels stating where each is APPLICABLE.
- Instructions name prerequisites/actions/observable results.
- Summaries link CANONICAL owners and distinguish actual from target.

HEADER METADATA PROFILE
Placement: exactly 1 COMPLETE header record per listed type, outside the 15 visible body headings; use a Markdown comment
or an EXPLICIT reference to its COMPLETE CANONICAL metadata record. A FILE_BINDING alone is not that metadata record.
Record: FILE_METADATA

SECTION DEFINITIONS
Section structure is defined by this template.
Fields below are CANONICAL-field locators, not copied field meanings.

SECTION DEFAULTS
Required: MANDATORY
CANONICAL owner: Resolve each record in its owning references/schemas/*.cue definition.
Rules:
- Use the referenced CANONICAL record definitions and preserve their field meanings.
Check: Each APPLICABLE record resolves its CANONICAL owner, required fields and GOVERNING references.
Basis references: PAT-REGISTRY
Omit a default field in a section when that section uses the default. Keep Applies when only for OPTIONAL sections.
The Rules of a SECTION add to the default Rules.

## 01. Purpose
Purpose: Explain Intro, Domain, NEED, OBJECTIVES, PRODUCT-CAPABILITIES, Competitors, Users, Market Niche and evidenced differentiation.
Schema: references/schemas/README.cue#PURPOSE_SUMMARY
Cardinality: exactly 1
Rules:
- DOMAIN, COMPETITORS, USERS and PRODUCT-CAPABILITIES are mandatory.
- DOMAIN entries must resolve through World Of Taxonomy (https://worldoftaxonomy.com/).

## 02. How To Run
Purpose: Give prerequisites, entrypoint, ordered actions, expected result and stopping/recovery behaviour.
Schema: references/schemas/README.cue#RUN_INSTRUCTION
Cardinality: 1..n APPLICABLE use paths

### Fast Start
Purpose: Reach the first meaningful product outcome with observable success.
Schema: references/schemas/README.cue#FAST_START
Cardinality: exactly 1 minimal end-to-end path
Parent heading: How To Run

### Production environment
Purpose: Describe environment, release binding, configuration, data ownership and actual readiness.
Schema: references/schemas/README.cue#ENVIRONMENT_PROFILE
Cardinality: 1..n actual or EXPLICIT target environments
Parent heading: How To Run

## 03. How To Change
Purpose: Locate CANONICAL editable sources, tasks, plan, checks and ACCEPTANCE.
Schema: references/schemas/README.cue#CHANGE_GUIDE
Cardinality: exactly 1 scoped change path

### Change Protocol
Purpose: Bind the GOVERNING change procedure, PINNED version, entry/exit and authority.
Schema: references/schemas/common.cue#PROTOCOL_USE
Cardinality: 1..n APPLICABLE protocol uses
Parent heading: How To Change

### ACCEPTANCE Criteria
Purpose: Explain the observable finish and link CANONICAL criteria, evidence and decisions.
Schema: references/schemas/README.cue#ACCEPTANCE_GUIDE
Cardinality: exactly 1 guide
Parent heading: How To Change

### Change Environment
Purpose: Describe the workspace for edit, CHECK and ACCEPTANCE, its bindings and operating constraints.
Schema: references/schemas/README.cue#ENVIRONMENT_PROFILE
Cardinality: 1..n change or VERIFICATION environments
Rules:
- Do not claim production readiness from change work alone.
Parent heading: How To Change

## 04. Architecture
Purpose: Introduce high-level structure and link concrete implementation files.
Schema: references/schemas/README.cue#ARCHITECTURE_SUMMARY
Cardinality: exactly 1 overview

### Archetype
Purpose: Explain the chosen top-level DESIGN-PATTERN and why it fits.
Schema: references/schemas/common.cue#ARCHETYPE_BINDING
Cardinality: 1 selection or a sourced statement that no top-level pattern is selected
Parent heading: Architecture

### Principles
Purpose: Explain adopted principles with CANONICAL rule/decision references.
Schema: references/schemas/README.cue#PRINCIPLE
Cardinality: 1..n relevant principles
Parent heading: Architecture

### System Components
Purpose: Introduce COMPONENTS + SPECS and their responsibilities.
Schema: references/schemas/common.cue#RECORD_INDEX_ENTRY
Cardinality: 0..n component/spec references plus scope explanation
Parent heading: Architecture

### Data Contracts / Schemas
Purpose: Explain producer/consumer boundaries and link record definitions and schemas.
Schema: references/schemas/README.cue#SCHEMA_INDEX_ENTRY
Cardinality: 0..n reader-visible data contract references plus scope explanation
Parent heading: Architecture

### System Contract
Purpose: Introduce DESIGN + ADR and link CANONICAL decisions.
Schema: references/schemas/common.cue#RECORD_INDEX_ENTRY
Cardinality: 0..n DESIGN/ADR references plus scope explanation
Parent heading: Architecture

### Project Contract
Purpose: Explain NORMATIVE, BEHAVIOUR, REFERENCES, TERMINOLOGY, INVARIANTS, BUILD, STAGING, PRODUCTION and CANONICAL logs.
Schema: references/schemas/common.cue#RECORD_INDEX_ENTRY
Cardinality: 1 PROJECT MANIFEST entrypoint plus relevant topology bindings
CANONICAL owner: FILE_BINDING facts are owned 1 time in the MANIFEST FILES AND DEFINITIONS section; this section references them.
Rules:
- Author no independent FILE_BINDING here; use CANONICAL record references or an EXPLICIT read-only view.
Parent heading: Architecture
FILE RULES
- Keep every requested heading; for a non-executable scope explain its actual consumption/production arrangement instead of inventing commands.
- Do not add another requirement, decision or state owner in README.
- Make comparative claims only with dated evidence.
- Normalize Prinicples to Principles without changing meaning.
- Render exactly 4 top-level sections and their 11 subsections in the declared order; keep every named heading exactly 1 time.
- Bind each subsection through SECTION_DEFINITION.parent-heading; place its records only in that section.
SOURCE BASIS
- CURRENT-INPUT:2026-11-26
- https://github.com/qobeat/gm/blob/bab46228b5aa4f15d9322ccadad7eb24a89cfe47/references/schemas/README.cue
- https://github.com/qobeat/gm/blob/bab46228b5aa4f15d9322ccadad7eb24a89cfe47/references/schemas/common.cue
- https://github.com/qobeat/gm/blob/bab46228b5aa4f15d9322ccadad7eb24a89cfe47/examples/references/templates/gcm/README.md
- https://github.com/qobeat/gm/tree/bab46228b5aa4f15d9322ccadad7eb24a89cfe47
DEFINITION STATUS
This reusable template records its inherited source provenance. OWNER, SOURCE, NORMALIZATION and COMPLETION identify origins in the source pack;
they do not issue instructions to the consumer. Instantiation requires the consumer's actual scope, sources and bindings.
CUE and Planguage parsing, formatting, compilation, syntax validation and execution were not performed.

