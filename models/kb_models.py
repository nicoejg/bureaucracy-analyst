from __future__ import annotations
from enum import Enum
from typing import Optional
from pydantic import BaseModel, Field


# ── Closed vocabularies ───────────────────────────────────────────────────────


class LegalLevel(str, Enum):
    EU = "EU"
    FEDERAL = "federal"
    STATE = "state"
    MUNICIPAL = "municipal"


class ObligationType(str, Enum):
    REGISTER = "register"  # actor must register with an authority
    PERMIT = "permit"  # actor must obtain a permit before acting
    NOTIFY = "notify"  # actor must notify an authority (no approval needed)
    DOCUMENT = "document"  # actor must create/maintain written records
    DISPLAY = "display"  # actor must visibly display something on premises
    REPORT = "report"  # actor must submit periodic reports
    INSPECT = "inspect"  # actor must allow or undergo an inspection
    PAY_FEE = "pay_fee"  # actor must pay a fee or tax
    TRAIN = "train"  # actor must complete or prove training
    EMPLOY_QUALIFIED = "employ_qualified"  # actor must employ certified staff
    OTHER = "other"


class FrequencyType(str, Enum):
    ONCE = "once"  # one-time obligation (e.g. on opening)
    PER_EVENT = "per_event"  # triggered each time something happens
    ANNUAL = "annual"
    CONTINUOUS = "continuous"  # ongoing/permanent requirement
    UNKNOWN = "unknown"


class ActorType(str, Enum):
    RESTAURANT_OPERATOR = "restaurant_operator"
    EMPLOYEE = "employee"
    AUTHORITY = "authority"
    CITIZEN = "citizen"
    OTHER = "other"

class RelationshipEntityType(str, Enum):
    LAW = "law"
    OBLIGATION = "obligation"
    AUTHORITY = "authority"
    PROCESS_STEP = "process_step"


class RelationshipType(str, Enum):
    # Law ↔ Law
    IMPLEMENTS = "IMPLEMENTS"  # law X implements law Y (e.g. national implements EU)
    AMENDS = "AMENDS"  # law X amends law Y
    SUPERSEDES = "SUPERSEDES"  # law X supersedes law Y
    REFERENCES = "REFERENCES"  # law X references/cites law Y without implementing it
    # Law/Paragraph → Obligation
    CREATES = "CREATES"  # paragraph creates an obligation
    # Obligation ↔ Actor
    APPLIES_TO = "APPLIES_TO"  # obligation applies to an actor type
    ENFORCED_BY = "ENFORCED_BY"  # obligation is enforced by an authority
    # Obligation ↔ Obligation
    REDUNDANT_WITH = "REDUNDANT_WITH"  # two obligations require the same thing
    CONTRADICTS = "CONTRADICTS"  # two obligations conflict
    NARROWS = "NARROWS"  # obligation X is a more specific version of Y
    EXEMPTS = "EXEMPTS"  # obligation X creates an exemption from Y
    # Obligation → Process/Step
    REQUIRED_IN = "REQUIRED_IN"  # obligation is required in a named process


# ── Entity models ─────────────────────────────────────────────────────────────


class LawEntity(BaseModel):
    entity_type: str = Field(default="Law", frozen=True)
    id: str = Field(
        description="Short canonical identifier, e.g. 'GastG', 'EC_852_2004', 'BayGastG'."
    )
    full_name: str = Field(description="Full official name of the law or regulation.")
    level: LegalLevel
    jurisdiction: str = Field(
        description="E.g. 'Germany', 'Bavaria', 'EU'. Use the narrowest applicable scope."
    )
    relevant_articles: list[str] = Field(
        default_factory=list,
        description="List of paragraph/article identifiers mentioned in this chunk, e.g. ['§3', '§4 Abs.1'].",
    )


class ObligationEntity(BaseModel):
    entity_type: str = Field(default="Obligation", frozen=True)
    id: str = Field(
        description=(
            "Stable identifier you construct: {law_id}__{paragraph}__{sequence}, "
            "e.g. 'GastG__§3__1'. Use double underscores as separator."
        )
    )
    source_law_id: str = Field(
        description="The `id` of the LawEntity this obligation comes from."
    )
    source_paragraph: str = Field(
        description="Exact paragraph reference, e.g. '§3 Abs.1 Satz 2'."
    )
    description: str = Field(
        description=(
            "Plain-language description of what the actor must do. "
            "Write in one or two sentences. Be specific — avoid vague summaries."
        )
    )
    obligation_type: ObligationType
    actor_type: ActorType = Field(description="Who bears this obligation.")
    receiving_authority: Optional[str] = Field(
        default=None,
        description="Name of the authority that receives or enforces this obligation, if named.",
    )
    frequency: FrequencyType
    requires_physical_presence: bool = Field(
        description="True if the obligation explicitly requires in-person appearance."
    )
    digital_explicitly_excluded: bool = Field(
        description="True if the law explicitly prohibits digital/electronic fulfilment."
    )
    digital_explicitly_allowed: bool = Field(
        description="True if the law explicitly permits digital/electronic fulfilment."
    )
    penalty_if_violated: Optional[str] = Field(
        default=None,
        description="Short description of the sanction/penalty, if stated in the text.",
    )
    original_intent: str = Field(
        description=(
            "One sentence: what public-interest goal does this obligation serve? "
            "E.g. 'Ensures customers can identify allergens in food.' "
            "Infer from context if not stated explicitly."
        )
    )
    verbatim_trigger: str = Field(
        description=(
            "The exact German phrase or sentence from the source text that "
            "creates this obligation (the operative clause). Keep under 80 characters; "
            "truncate with '...' if longer."
        )
    )
    notes: Optional[str] = Field(
        default=None,
        description="Any relevant caveats, conditions, or size thresholds mentioned.",
    )


class AuthorityEntity(BaseModel):
    entity_type: str = Field(default="Authority", frozen=True)
    id: str = Field(
        description="Short identifier, e.g. 'Gewerbeamt', 'Gesundheitsamt', 'Bezirksregierung'."
    )
    full_name: str
    level: LegalLevel
    jurisdiction: str = Field(
        description="E.g. 'Germany', 'Bavaria', or 'municipal' if generic."
    )
    role_in_process: str = Field(
        description="What this authority does in the restaurant opening process."
    )


class ProcessStepEntity(BaseModel):
    entity_type: str = Field(default="ProcessStep", frozen=True)
    id: str = Field(
        description="Short identifier, e.g. 'step_gewerbeanmeldung', 'step_haccp_documentation'."
    )
    name: str = Field(description="Short human-readable name of the step.")
    step_type: str = Field(
        description=(
            "One of: form_submission, in_person_visit, document_creation, "
            "fee_payment, waiting_period, inspection, training."
        )
    )
    responsible_authority: Optional[str] = Field(
        default=None, description="Authority ID responsible for this step."
    )
    estimated_time_hours: Optional[float] = Field(
        default=None,
        description="Estimated time burden in hours per event. Only fill if stated or clearly inferable.",
    )
    must_precede_opening: bool = Field(
        description="True if this step must be completed before the restaurant may open."
    )


# ── Relationship model ────────────────────────────────────────────────────────


class Relationship(BaseModel):
    relationship_type: RelationshipType

    from_entity_id: str = Field(description="The `id` of the source entity.")
    from_entity_type:RelationshipEntityType = Field(description="The entity type of the source entity for this relationship")

    to_entity_id: str = Field(description="The `id` of the target entity.")
    to_entity_type : RelationshipEntityType = Field(description="The entity type of the target entity for this relationship")
    evidence: str = Field(
        description=(
            "One sentence explaining why this relationship exists, "
            "citing the specific paragraph(s). "
            "E.g. 'GastG §3 Abs.1 requires Gewerbeanmeldung before operation.'"
        )
    )
    # confidence: float = Field(
    #     ge=0.0,
    #     le=1.0,
    #     description=(
    #         "Your confidence this relationship is correct. "
    #         "1.0 = explicitly stated in text. "
    #         "0.7–0.9 = strongly implied. "
    #         "0.5–0.7 = inferred from context. "
    #         "Below 0.5 = do not include."
    #     ),
    # )


# ── Top-level extraction result ───────────────────────────────────────────────


class ExtractionResult(BaseModel):
    """
    Complete structured extraction from one chunk of legal text.
    All entity IDs must be consistent — relationships may only reference
    entity IDs that appear in the entities lists above.
    """

    # source_law_id: str = Field(
    #     description="The law ID this chunk belongs to, e.g. 'GastG'."
    # )
    # source_chunk_label: str = Field(
    #     description="Human-readable label for this chunk, e.g. 'GastG §1-§5'."
    # )

    laws: list[LawEntity] = Field(
        default_factory=list,
        description="Laws mentioned or referenced in this chunk (including the source law itself).",
    )
    obligations: list[ObligationEntity] = Field(
        default_factory=list, description="All obligations extracted from this chunk."
    )
    authorities: list[AuthorityEntity] = Field(
        default_factory=list, description="All authorities mentioned in this chunk."
    )
    process_steps: list[ProcessStepEntity] = Field(
        default_factory=list,
        description="Process steps that can be inferred from the obligations in this chunk.",
    )
    relationships: list[Relationship] = Field(
        default_factory=list,
        description=(
            "All relationships between any entities in this extraction, "
            "including cross-references to laws outside this chunk."
        ),
    )
    # unresolved_references: list[str] = Field(
    #     default_factory=list,
    #     description=(
    #         "Laws, regulations, or standards referenced in the text that you could not "
    #         "fully resolve — e.g. 'Verordnung (EG) Nr. 852/2004 referenced but not in corpus'."
    #     ),
    # )
    extraction_notes: Optional[str] = Field(
        default=None,
        description=(
            "Any ambiguities, unusual constructions, or caveats you encountered "
            "that a human reviewer should check."
        ),
    )
