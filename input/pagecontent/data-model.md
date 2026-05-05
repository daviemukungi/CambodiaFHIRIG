### Conceptual Data Model

This page describes the data model of the CamDHEA Client Registry in plain language.
Technical implementers should also refer to the [Artifacts](artifacts.html) section for
the formal FHIR profile definitions.

---

### Overview

The Client Registry stores **two types of records**:

1. **Patient records** — the core demographic and identity record for a registered individual.
2. **Related person records** — records describing a relationship between a registered patient
   and another person (family member, guardian, emergency contact).

Every registered individual receives a **Health ID (HID)** — a system-generated, globally unique
10-digit number that serves as the primary key across all linked health programmes.

---

### Patient Record

A patient record in the CamDHEA Client Registry captures the following categories of information:

#### 1. Identifiers

Every patient record carries one or more identifiers:

| Identifier | Required? | Description |
|---|---|---|
| **Health ID (HID)** | **Mandatory** | 10-digit system-generated identifier. The primary key. Validated by the Damm algorithm. Immutable. Never reused after death. |
| KIDC | Recommended | Khmer Identification Code from the GDI Identity Platform. 10 digits. Immutable once recorded. |
| Khmer ID Card | Optional | National ID card number for Cambodian nationals (GDI registry). |
| Programme Identifier | Optional (repeating) | HIV, ANC, EPI, TB, or other programme-specific identifier. Multiple values permitted. |
| PMRS ID | Optional | Patient Management and Revenue System identifier for social insurance claims. |
| HEF ID | Optional | Health Equity Fund identifier from the social protection registry. |
| NSSF ID | Optional | National Social Security Fund identifier. |

See [Identifier System](identifiers.html) for a full description of each identifier type.

---

#### 2. Name

The Client Registry requires at least **one official Khmer-script name instance**. A corresponding
Latin-script (romanised) name is strongly recommended to support systems that cannot render
Khmer characters.

Each name entry records:
- **Use** — official, nickname, historical (old), or temporary
- **Family name** — surname; must not include the given name
- **Given name(s)** — first and middle names; must not include the family name
- **Script** — whether the name is written in Khmer or Latin script (via the `nameScript` extension)

<div class="kh-info">
  <strong>Why separate name entries by script?</strong><br/>
  Khmer names are recorded in both Khmer script (ក្មែរ) and romanised (Latin) form.
  These are <em>the same name in two scripts</em> — not two different names.
  Keeping them as separate name entries (each tagged with a script indicator) allows
  any system — whether it renders Khmer Unicode or not — to display the name correctly.
</div>

---

#### 3. Demographic Data

| Field | Required? | Notes |
|---|---|---|
| **Biological sex** | **Mandatory** | Mapped to FHIR administrative gender: male, female, unknown. Distinct from gender identity. |
| Gender identity | Optional | Self-reported. Must not be used for access control decisions. |
| **Date of birth** | **Mandatory** | ISO 8601 (full date YYYY-MM-DD, or partial YYYY-MM / YYYY where day or month is unknown). |
| DOB accuracy | **Mandatory** | Qualifies the date of birth as exact, estimated-year, estimated-month, or unknown. |
| Estimated age | Optional | Age in years at registration, for cases where date of birth cannot be established. Not updated over time. |
| Deceased | Optional | Boolean (known deceased) or date-time (confirmed date of death). |

---

#### 4. Contact Information

| Field | Notes |
|---|---|
| Phone number | E.164 format preferred (e.g. +85512345678). Only phone type is supported. |
| Address | Structured Cambodian administrative address — village, commune/sangkat, district/khan, province. Province is required. |

Cambodia's administrative hierarchy for addresses:

```
Province / Capital City (required)
  └── District / Khan
        └── Commune / Sangkat (recommended for HMIS reporting)
              └── Village / Phum
```

---

#### 5. Social Determinants of Health (SDOH) Extensions

The Client Registry captures the following SDOH data at the point of registration.
These fields are **access-restricted** — they must not be visible at the point of care
without explicit programme justification approved by the MoH.

| Field | Values |
|---|---|
| Nationality | ISO 3166-1 alpha-3 code (e.g. KHM for Cambodia, VNM for Vietnam). Multiple permitted for dual nationality. |
| Education level | No formal education → Primary → Lower secondary → Upper secondary → Post-secondary non-tertiary → Tertiary → Unknown |
| Employment status | Formally employed, Informally employed, Self-employed, Unemployed (seeking), Unemployed (not seeking), Student, Retired, Unable to work, Unknown |
| Occupation category | Agriculture/fishing, Garment factory, Construction, Informal trade, Transport, Domestic work, Formal public sector, Formal private sector, Healthcare worker, Student, Not applicable, Other, Unknown |
| Health financing type | Health Equity Fund (HEF), NSSF, Private insurance, Community-based health insurance, Out of pocket, Unknown. Multiple values permitted. |

<div class="kh-warn">
  <strong>SDOH Data Sensitivity</strong><br/>
  SDOH fields are collected for aggregate health equity analysis and HMIS reporting only.
  They must not be used for individual clinical decision-making or shared with clinical
  systems without MoH Data Governance Committee approval. See
  <a href="privacy-security.html">Privacy &amp; Security</a> for access control requirements.
</div>

---

### Related Person Record

A Related Person record describes the relationship between a registered patient and another
person. It captures:

| Field | Required? | Notes |
|---|---|---|
| Reference to patient | **Mandatory** | HID of the registered patient to whom this person is related |
| Relationship type | **Mandatory** | mother, father, spouse, child, guardian, next_of_kin, emergency_contact, other |
| Name | Recommended | Required if the related person's HID is not recorded |
| Related person HID | Optional | HID of the related person if they are themselves registered in the Client Registry |
| Phone number | Optional | E.164 format |
| Sex | Optional | |
| Date of birth | Optional | Particularly relevant for maternal age in MCH records |
| Active period | Optional | Start and end dates of the relationship record |

---

### What the Client Registry Does Not Store

To respect the principle of minimum necessary data, the Client Registry deliberately does
**not** store:

- Clinical diagnoses or conditions
- Medications, prescriptions, or dispensing records
- Laboratory results or vital signs
- Appointments or encounters
- Financial or billing records (it stores identifier numbers, not billing data)
- Passport numbers or immigration status
- Religion or ethnicity beyond nationality
