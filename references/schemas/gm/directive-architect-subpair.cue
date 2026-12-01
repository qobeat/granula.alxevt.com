// Schema for references/templates/directive-architect-subpair.txt
package gmdefinitions
// Owner of each RECORD below: directive-architect-subpair.txt
// Origin of each RECORD below: COMPLETION; source: CURRENT-INPUT:2026-11-29

// DESIGN_QUESTION: State one DESIGN QUESTION the ARCHITECT answers.
#DESIGN_QUESTION: close({
  // [M] Stable IDENTIFIER within the DIRECTIVE.
  "question-id": #ID
  // [M] The QUESTION, with the options the issuer knows.
  "question": #Text
})

// RESEARCH_DOMAIN: State one DOMAIN of external RESEARCH.
#RESEARCH_DOMAIN: close({
  // [M] Stable IDENTIFIER within the DIRECTIVE.
  "domain-id": #ID
  // [M] Subject and example SOURCES of the DOMAIN.
  "subject": #Text
  // [M] Least number of SOURCES with URL and date for the DOMAIN.
  "minimum-sources": #Positive
})

// ARCHITECT_SUBPAIR_DIRECTIVE: DIRECTIVE dispatching one DESIGN WORK to an ARCHITECT and INDEPENDENT ARCHITECT SUBAGENT-PAIR.
#ARCHITECT_SUBPAIR_DIRECTIVE: close({
  #DIRECTIVE_COMMON
  // [M] RECEIVER: the ARCHITECT as AUTHOR, then the INDEPENDENT ARCHITECT as REVIEWER.
  "receiver": [#RECEIVER_ROLE & {"role": "ARCHITECT"}, #RECEIVER_ROLE & {"role": "INDEPENDENT ARCHITECT"}]
  // [M] Each DESIGN QUESTION.
  "design-questions": [#DESIGN_QUESTION, ...#DESIGN_QUESTION]
  // [M] Each RESEARCH DOMAIN.
  "research-domains": [#RESEARCH_DOMAIN, ...#RESEARCH_DOMAIN]
  // [M] Least number of SOURCES over all DOMAINS.
  "minimum-sources": #Positive
  // [M] SUBAGENT-PAIR-PROTOCOL binding.
  "subagent-pair": #SUBAGENT_PAIR_BINDING
})
// Semantic rule: minimum-sources is at least the sum of the minimum-sources of research-domains.

// Allowed decoded records for this file role.
#DIRECTIVE_ARCHITECT_SUBPAIR_RECORD: #ARCHITECT_SUBPAIR_DIRECTIVE | #REVIEW_ROUND
