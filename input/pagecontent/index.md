<div class="kh-banner">
  <h1>Cambodia Digital Health Exchange Architecture</h1>
  <p>FHIR R4 Implementation Guide — Client Registry &amp; National Patient Identity</p>
</div>

<div class="ig-status-box">
  <strong>Status: DRAFT — ci-build (v0.1.0)</strong> &nbsp;|&nbsp;
  This guide is under active development. Content is subject to change. For feedback,
  contact <a href="mailto:camdheaig@moh.gov.kh">camdheaig@moh.gov.kh</a>.
</div>

### Introduction

The **Cambodia Digital Health Exchange Architecture (CamDHEA)** Implementation Guide (IG) defines
the FHIR R4 interoperability specifications for Cambodia's national **Client Registry** — the
authoritative source of truth for patient identity across all public and participating private
health facilities in the Kingdom of Cambodia.

This guide is published by the **Ministry of Health (MoH), Kingdom of Cambodia**, with technical
support from the World Health Organization (WHO) Cambodia Country Office and development partners.
It is aligned with the **HL7 FHIR R4** standard and the
[WHO SMART Guidelines](https://www.who.int/teams/digital-health-and-innovation/smart-guidelines)
framework.

---

### Scope

This Implementation Guide covers:

| In Scope | Out of Scope |
|---|---|
| Patient demographics and identity | Clinical encounter records |
| Identifier types and linkage (HID, KIDC, programme IDs) | Prescriptions, diagnoses, procedures |
| Khmer and Latin script name management | Laboratory results |
| Date of birth accuracy qualification | Imaging |
| Related person (family / emergency contacts) linkage | Financial billing details |
| SDOH extensions (education, employment, occupation, financing) | |

---

### Key Profiles

<div class="kh-card">
<h4>CRPatient — <a href="StructureDefinition-cr-patient.html">cr-patient</a></h4>
Core patient registration profile. Defines mandatory HID, at least one Khmer-script official name,
biological sex, date-of-birth accuracy, address, and optional SDOH extensions.
Conforms to the <em>Cambodia Client Registry Data Dictionary v1.0</em>.
</div>

<div class="kh-card">
<h4>CRRelatedPerson — <a href="StructureDefinition-cr-related-person.html">cr-related-person</a></h4>
Profile for related persons (family members, emergency contacts, guardians). Enables
bidirectional linkage in MCH programmes via the <em>relatedPersonHid</em> identifier slice.
</div>

---

### Intended Audience

<span class="audience-badge">Health IT Developers</span>
<span class="audience-badge">Programme Managers</span>
<span class="audience-badge">MoH Technical Staff</span>
<span class="audience-badge">Development Partners</span>
<span class="audience-badge">HL7 Reviewers</span>

This guide is written for multiple audiences. Non-technical readers should focus on the
**Background**, **Use Cases**, and **Conceptual Data Model** sections. Technical implementers
will find the **Artifacts** section most relevant.

---

### How to Navigate This Guide

| If you want to… | Go to… |
|---|---|
| Understand why this IG exists | [Background & Context](background.html) |
| See real-world scenarios | [Use Cases](use-cases.html) |
| Understand the data model without FHIR knowledge | [Conceptual Data Model](data-model.html) |
| Learn about the national identifier system | [Identifier System](identifiers.html) |
| Understand data protection requirements | [Privacy & Security](privacy-security.html) |
| Find all profiles, value sets, and code systems | [Artifacts](artifacts.html) |
| Submit feedback or propose a change | [Governance](governance.html) |
| Download tooling and packages | [Downloads](downloads.html) |

---

### Relationship to Other Standards

This IG draws on and is consistent with:

- **[HL7 FHIR R4](https://hl7.org/fhir/R4/)** — base standard
- **[IHE PIX/PDQ](https://profiles.ihe.net/ITI/)** — patient identity cross-referencing
- **[WHO SMART Guidelines](https://www.who.int/teams/digital-health-and-innovation/smart-guidelines)** — digital adaptation kits
- **ISO/IEC 27001** — information security management
- **Cambodia Law on Telecommunications (2015)** and forthcoming Personal Data Protection Law

---

### Credits and Acknowledgements

This Implementation Guide was developed under the **CamDHEA programme** with contributions from:

- Ministry of Health, Kingdom of Cambodia — Digital Health Department
- General Department of Identification (GDI), Ministry of Interior
- National Institute of Statistics (NiDa)
- WHO Cambodia Country Office
- Cambodia Health Information System Working Group (HISWG)

> **Kingdom of Cambodia — Nation | Religion | King**
> ព្រះរាជាណាចក្រកម្ពុជា — ជាតិ · សាសនា · ព្រះមហាក្សត្រ
