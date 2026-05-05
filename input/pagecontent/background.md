### Background & Context

---

### The Cambodia Health System

The Kingdom of Cambodia operates a public health system administered by the
**Ministry of Health (MoH)** through a network of national, provincial, district, and referral
hospitals, health centres, and community health workers. The system is organised across
**25 provinces and cities**, approximately **197 operational districts**, and over
**1,200 health centres**.

Cambodia has made significant progress in health outcomes since the 1990s, achieving major
reductions in maternal and child mortality, malaria, tuberculosis, and HIV. This progress has
been supported by strong public health programme infrastructure and increasing investment in
health information systems.

However, **fragmented patient identification** across vertical health programmes has remained
a persistent challenge. A patient enrolled in an HIV programme, an antenatal care service, and
the expanded programme on immunisation may carry three different identifiers with no system-level
linkage. This fragmentation leads to:

- Duplication of clinical workload and data entry
- Inability to calculate unduplicated patient counts
- Barriers to longitudinal care and continuity across programmes
- Difficulties in health equity analysis and disaggregation by social determinants

---

### The Digital Health Landscape

Cambodia's digital health ecosystem includes a range of health information systems developed over
the past two decades, including:

| System | Purpose |
|---|---|
| DHIS2 (national HMIS) | Aggregate facility-level health management information |
| OpenMRS (CHIS) | Patient-level clinical records at health centres |
| HIV programme system | HIV patient management (PMTCT, ART, VL) |
| ANC/MCH registry | Antenatal and maternal-child health records |
| EPI information system | Immunisation records (routine and campaign) |
| PMRS | Patient Management and Revenue System for NSSF/HEF claims |
| ID Poor registry | Social protection beneficiary registry |

Each of these systems maintains its own patient record with its own identifier scheme, leading
to the fragmentation described above.

---

### Why a Client Registry?

A **Client Registry** is a master patient index that assigns a globally unique identifier to
each individual and provides a mechanism for linking that individual's records across
participating health information systems without centralising the clinical data itself.

The CamDHEA Client Registry is designed to:

1. **Assign a unique Health ID (HID)** to every registered patient — a 10-digit,
   Damm-algorithm-validated identifier that is the primary key across all systems.
2. **Cross-reference** programme-specific identifiers (HIV ID, ANC number, immunisation ID, etc.)
   to the same individual's HID.
3. **Resolve duplicates** using probabilistic and deterministic matching on demographic data.
4. **Enable interoperability** by providing a standard API (FHIR R4) for any system to look up,
   register, or update a patient record.
5. **Support health equity analysis** by capturing standardised demographic and SDOH data at
   the point of registration.

<div class="kh-info">
  <strong>Note on the CamDHEA Programme</strong><br/>
  The Cambodia Digital Health Exchange Architecture (CamDHEA) is a multi-year programme
  led by the MoH Digital Health Department. The Client Registry is the first component of
  the architecture, establishing the patient identity layer that all other exchange components
  depend on.
</div>

---

### The KIDC and GDI Integration

A cornerstone of the CamDHEA Client Registry is its integration with the
**General Department of Identification (GDI)** of the Ministry of Interior. GDI maintains
Cambodia's civil registration system and issues the **Khmer Identification Code (KIDC)** —
a 10-digit national identity code assigned under the National Secure Population Identification
Infrastructure Phase 2 (NSPI2).

Where a KIDC is available, the Client Registry links the HID to the KIDC, enabling:

- Verification of identity against civil registration
- Elimination of duplicates caused by name transcription errors
- Cross-sector data sharing with non-health government systems
- Foundation for a national unique ID programme

Not all patients have a KIDC. Children under 15, foreign nationals, and persons not yet
registered under NSPI2 will have an HID without a corresponding KIDC.

---

### Alignment with Global Standards

This Implementation Guide is aligned with the following global frameworks:

- **HL7 FHIR R4** — the universal clinical data exchange standard
- **IHE Patient Identity Management (PIXm/PDQm)** — mobile-first patient identity profiles
- **WHO SMART Guidelines** — normative digital health content standards
- **OpenHIE Architecture** — the Open Health Information Exchange reference architecture,
  of which the Client Registry is a defined component
- **ISO/IEC 27001** and **ISO 27799** — health informatics information security

---

### Development Partners

The CamDHEA programme is supported by:

- **World Health Organization (WHO)** Cambodia Country Office — technical assistance
- **United States Agency for International Development (USAID)** — programme financing
- **The Global Fund** — co-financing for HIV and TB programme integration
- **UNICEF Cambodia** — EPI system integration
- **Asian Development Bank (ADB)** — health system strengthening
