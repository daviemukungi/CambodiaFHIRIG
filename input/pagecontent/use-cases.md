### Use Cases

This page describes the primary use cases that the CamDHEA Client Registry and this
Implementation Guide are designed to support.

---

### Actors

| Actor | Description |
|---|---|
| **Patient** | A Cambodian resident or visitor registering with or receiving care from the health system |
| **Facility Registrar** | A health worker at a facility responsible for patient registration |
| **Programme System** | A vertical health information system (HIV, ANC, EPI, TB, etc.) |
| **Client Registry (CR)** | The CamDHEA national client registry and patient master index |
| **GDI / IPIS** | The GDI Identity Platform Integration Service, used to verify KIDC |
| **Social Protection Registry** | Government registry for HEF (ID Poor) and NSSF beneficiaries |
| **MoH Analytics** | The national HMIS / data warehouse receiving aggregated and linked data |

---

### UC-01 — New Patient Registration at a Health Facility

**Actors:** Patient, Facility Registrar, Client Registry, GDI/IPIS

**Trigger:** A patient presents at a health facility for the first time.

**Narrative:**
A woman presents at a provincial referral hospital in Phnom Penh for an antenatal care visit.
The facility registrar searches the Client Registry by name and date of birth. No existing record
is found. The registrar captures the patient's full Khmer-script and Latin-script names, date of
birth, sex, phone number, address, and KIDC from her national identity card. The Client Registry
verifies the KIDC against GDI/IPIS, generates a new 10-digit Health ID (HID), and returns the HID
to the facility system. The facility then registers the patient in the ANC programme using the
HID as the primary key.

**FHIR Resources:** `Patient (POST)` — profile: `CRPatient`

---

### UC-02 — Cross-Programme Patient Linking (HIV + ANC + EPI)

**Actors:** Programme Systems, Client Registry

**Trigger:** A patient known to the HIV programme presents for antenatal care.

**Narrative:**
A patient enrolled in the national HIV programme (with HIV programme ID `HIV-KH-00419823`)
presents for her first antenatal visit. The ANC system queries the Client Registry by name and
date of birth. The Client Registry returns a match with the patient's HID. The ANC system links
its own programme identifier to the patient's HID and records the ANC programme number in the
Client Registry. When the patient's child is born, the EPI system similarly registers the infant
and links the mother's HID via the `CRRelatedPerson` resource, enabling mother-child linkage for
immunisation tracking.

**FHIR Resources:** `Patient (GET/PUT)`, `RelatedPerson (POST)` — profile: `CRRelatedPerson`

---

### UC-03 — Death Notification and Record Deactivation

**Actors:** Facility, Client Registry

**Trigger:** A registered patient dies at or outside a health facility.

**Narrative:**
A patient dies at a district hospital. The attending clinician records the date of death in the
facility system. The facility system sends a FHIR `Patient` update to the Client Registry,
setting `deceasedDateTime` to the confirmed date and time. The Client Registry marks the record
as deceased and cascades a notification to all linked programme systems. The HID is permanently
retired — it is never reassigned to another individual. The record remains searchable for
retrospective analysis and mortality reporting.

**FHIR Resources:** `Patient (PUT)` — `deceasedDateTime` populated

---

### UC-04 — Duplicate Detection and Identity Resolution

**Actors:** Facility Registrar, Client Registry, MoH Data Steward

**Trigger:** Duplicate patient records are detected during data quality review.

**Narrative:**
The Client Registry's matching engine identifies two records with high demographic similarity:
the same Khmer name, same date of birth, overlapping phone numbers, but different HIDs — one
registered at a provincial hospital, one at a district health centre. A MoH data steward reviews
the matched pair and confirms they are the same individual. The steward merges the records,
retaining one HID as the master and linking all programme identifiers from the superseded record.
The facility systems are notified of the merge via a subscription notification, and update their
local records accordingly.

**FHIR Resources:** `Patient (merge operation)`, `Patient (GET)` — two `CRPatient` instances

---

### UC-05 — Emergency Notification via Related Person Contact

**Actors:** Facility, Client Registry

**Trigger:** A patient is admitted unconscious without documentation.

**Narrative:**
A male patient is brought to the emergency department of a national hospital in an unconscious
state without any identity documents. The admitting nurse enters partial demographic data
(approximate age, sex, distinguishing features). The Client Registry returns a potential match.
The match is confirmed by a family member who arrives shortly after. The family member's details
are recorded in the Client Registry as a `CRRelatedPerson` with relationship type `#next_of_kin`,
including their phone number. This record enables future emergency contact tracing and supports
the MCH programme in recording family health histories.

**FHIR Resources:** `RelatedPerson (POST)` — profile: `CRRelatedPerson`

---

### UC-06 — Mother-Child Linkage for MCH Programmes

**Actors:** MCH Programme System, Client Registry

**Trigger:** Birth registration at a health facility.

**Narrative:**
A mother registered in the ANC programme delivers a baby at a health centre. The facility
registers the newborn in the Client Registry and receives a new HID for the infant. The
mother-child relationship is recorded using `CRRelatedPerson` with relationship type `#mother`,
linking the mother's HID to the infant's HID. This linkage enables:

- Tracking of newborn vaccination status against the mother's ANC record
- Identification of infants born to HIV-positive mothers for PMTCT follow-up
- Population-level analysis of birth outcomes by maternal characteristics

**FHIR Resources:** `Patient (POST)` for infant, `RelatedPerson (POST)` for mother linkage

---

### UC-07 — Health Equity Fund Beneficiary Verification

**Actors:** Facility, Social Protection Registry, Client Registry

**Trigger:** A patient presents claiming Health Equity Fund (HEF) entitlement.

**Narrative:**
A patient presents at a facility claiming entitlement to free services under the Health Equity
Fund (ID Poor programme). The facility registrar checks the patient's HID in the Client Registry.
The Client Registry has previously synchronised with the Social Protection Registry and has
recorded the patient's HEF identifier in `identifier[hefId]` and the health financing type
extension set to `#health_equity_fund`. The facility confirms eligibility without requiring
a separate query to the Social Protection Registry, reducing administrative burden and
enabling rural facilities with limited connectivity to verify entitlement from cached data.

**FHIR Resources:** `Patient (GET)` — `identifier[hefId]`, `extension[healthFinancingType]`

---

### Out-of-Scope Scenarios

The following scenarios are **not** addressed by this Implementation Guide:

- Clinical encounter documentation (diagnoses, prescriptions, procedures)
- Laboratory result retrieval
- Scheduling and appointment management
- Financial billing and claims processing (except identifier linkage for PMRS/NSSF)
- National civil registration (that is GDI's responsibility — this IG only consumes KIDC)
