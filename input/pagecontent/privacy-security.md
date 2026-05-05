### Privacy & Security

The CamDHEA Client Registry handles the identity data of Cambodian residents. This page
describes the legal framework, data protection principles, access controls, and security
requirements that govern the system.

---

### Legal and Regulatory Framework

The Client Registry operates within the following legal frameworks:

| Framework | Description |
|---|---|
| **Cambodia Law on Telecommunications (2015)** | Governs electronic communications and data |
| **Sub-decree on Electronic Commerce (2019)** | Addresses electronic transactions and data |
| **Prakas on Electronic Medical Records** | MoH ministerial regulation on health records |
| **Forthcoming Personal Data Protection Law** | Cambodia is developing comprehensive data protection legislation aligned with GDPR and ASEAN frameworks |
| **WHO Global Strategy on Digital Health 2020–2025** | Adopted by Cambodia; includes privacy as a foundational principle |

<div class="kh-info">
  <strong>Upcoming legislation:</strong> Cambodia's Personal Data Protection Law is expected to
  be enacted in the near term. This Implementation Guide will be updated to reflect specific
  compliance requirements once the law is promulgated.
</div>

---

### Data Protection Principles

The CamDHEA Client Registry is designed in accordance with the following principles:

1. **Purpose limitation** — data is collected solely for health system interoperability and
   public health purposes. It must not be used for law enforcement, immigration, or commercial
   purposes without a separate legal basis.

2. **Data minimisation** — the Client Registry stores only the minimum data necessary for
   patient identification and programme linkage. Clinical data remains in programme systems.

3. **Accuracy** — patients and authorised health workers may request corrections to their records.
   All corrections are logged with audit trails.

4. **Storage limitation** — deceased patient records are retained for a minimum of 25 years
   for mortality and epidemiological research. Active patient records are retained indefinitely
   while the individual is engaged with the health system.

5. **Security** — access is controlled by role and facility, logged, and subject to periodic
   audit by the MoH Data Governance Committee.

6. **Transparency** — patients are informed at the point of registration that their data is
   stored in a national registry and how it will be used.

7. **Rights of individuals** — patients have the right to access their record, request
   corrections, and in certain circumstances, request restriction of processing.

---

### Data Classification

| Data Category | Classification | Access Level |
|---|---|---|
| HID, name, date of birth, sex | **Standard health data** | Authorised health facilities and programme systems |
| Phone number, address | **Standard health data** | Authorised health facilities |
| KIDC, programme identifiers | **Standard health data** | Authorised health facilities and relevant programme systems |
| SDOH fields (education, employment, occupation, financing) | **Restricted health data** | Aggregate HMIS/analytics systems only — NOT visible at point of care |
| Gender identity | **Sensitive health data** | Patient and authorised clinician only — must not be used for access control |
| Deceased status and date | **Standard health data** | Authorised health facilities and MoH |

---

### SDOH Data Access Controls

Social Determinants of Health (SDOH) fields carry elevated access controls because they
may reveal sensitive personal circumstances (poverty status, employment, education).

<div class="kh-alert">
  <strong>SDOH fields must not be shared with point-of-care systems</strong> unless the
  programme has obtained explicit approval from the MoH Data Governance Committee and has
  a documented clinical justification. Violation of this restriction may result in system
  access being suspended.
</div>

Permitted uses of SDOH data:
- Aggregated analysis for health equity reporting (disaggregated by education, employment, etc.)
- De-identified research datasets approved by the National Ethics Committee for Health Research
- HEF/NSSF eligibility verification (financing type only, by authorised facilities)

---

### Consent Model

**Informed consent at registration** is obtained from every patient at the time of first
registration in the Client Registry. The consent covers:

- Storage of demographic and identity data in the national Client Registry
- Sharing of the HID (but not clinical data) with linked health programme systems
- Use of aggregate, de-identified data for public health planning

Consent is **not required** for:
- Sharing the HID with other health facilities treating the same patient (this is operational
  and within the original purpose of the registry)
- Emergency access where the patient is unable to consent and life is at risk

Consent for SDOH data collection is obtained separately and specifically. Patients may decline
SDOH data collection without affecting their ability to receive health services.

---

### Security Requirements for Implementing Systems

Systems integrating with the Client Registry API **must** comply with the following:

#### Authentication and Authorisation
- All API requests must use **OAuth 2.0** with client credentials or authorisation code flow
- Access tokens are scoped to the minimum required (`patient.read`, `patient.write`, etc.)
- System-to-system integration uses mTLS (mutual TLS) in addition to OAuth 2.0
- Human users must authenticate with multi-factor authentication (MFA) before accessing the registry API

#### Transport Security
- All communications must use **TLS 1.2 or higher**
- Certificates must be from a recognised CA or the MoH PKI
- Test/development environments must not use production data

#### Audit Logging
All systems integrating with the Client Registry must maintain audit logs capturing:
- User/system identity
- Date and time (UTC)
- Action performed (read, create, update)
- Patient HID accessed
- Outcome (success/failure)

Audit logs must be retained for a minimum of **7 years** and made available to MoH on request.

#### Data Handling
- Patient data must not be stored in browser local storage, session storage, or unencrypted cookies
- Cached patient data must be encrypted at rest using AES-256 or equivalent
- Production data must never be used in test environments

---

### Breach Notification

In the event of a security breach involving Client Registry data, the integrating system
operator must notify:
- MoH Digital Health Department within **72 hours** of discovery
- Affected patients within **30 days** where individual notification is practicable

---

### Data Sovereignty

Patient data stored in the CamDHEA Client Registry remains within **Cambodia's sovereign
jurisdiction**. The registry infrastructure is hosted within Cambodia's national data centre.
Backup and disaster recovery systems also operate within Cambodia.

No patient data is transferred outside Cambodia without explicit MoH authorisation and a
legal basis for the transfer.
