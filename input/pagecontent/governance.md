### Governance & Maintenance

This page describes the governance structure, change management process, versioning policy,
and feedback mechanisms for the CamDHEA FHIR Implementation Guide.

---

### Governance Structure

#### Steward
The **Ministry of Health, Kingdom of Cambodia — Digital Health Department** is the steward
of this Implementation Guide. The MoH has final authority over all content, terminology, and
structural decisions.

**Contact:** [digitalhealth@moh.gov.kh](mailto:digitalhealth@moh.gov.kh)

#### Technical Working Group
The **CamDHEA Technical Working Group (TWG)** manages the day-to-day development of the IG.
Membership includes representatives from:

| Organisation | Role |
|---|---|
| MoH Digital Health Department | Chair, primary steward |
| General Department of Identification (GDI) | KIDC and identity integration |
| National Institute of Statistics (NiDa) | Data standards |
| WHO Cambodia Country Office | Technical assistance |
| USAID-funded implementing partners | Programme integration |
| Selected facility IT representatives | Implementation experience |

The TWG meets quarterly during active development and bi-annually during maintenance periods.

#### National Health Information System Working Group (HISWG)
The HISWG provides broader stakeholder oversight, including clinical programme perspectives.
Significant profile or terminology changes are submitted to the HISWG for endorsement before
publication.

---

### Change Management

#### Change Categories

| Category | Description | Review Process |
|---|---|---|
| **Major (breaking)** | Changes that break backwards compatibility — e.g. removing a required element, changing a slice discriminator | Full TWG review, HISWG endorsement, 60-day public comment period |
| **Minor (non-breaking)** | New optional elements, new code system codes, new pages | TWG review, 30-day comment period |
| **Patch** | Corrections to errors, clarifications, editorial fixes | TWG lead approval, 14-day notification |

#### Change Request Process

1. **Submit** a change request via the project issue tracker or by email to
   [camdheaig@moh.gov.kh](mailto:camdheaig@moh.gov.kh)
2. The TWG **triages** the request within 14 days and assigns a category
3. For major or minor changes, a **review draft** is circulated to stakeholders
4. **Comment period** opens (duration depends on category)
5. TWG **adjudicates** comments and prepares a resolution summary
6. Changes are incorporated and a **new version** is published

---

### Versioning Policy

This IG follows [Semantic Versioning 2.0](https://semver.org/) adapted for FHIR IGs:

| Component | Meaning |
|---|---|
| **MAJOR** (e.g. `2.0.0`) | Breaking changes — existing implementations must be updated |
| **MINOR** (e.g. `0.2.0`) | New features or new optional elements — backwards compatible |
| **PATCH** (e.g. `0.1.1`) | Bug fixes, editorial corrections — no structural changes |

#### Release Labels

| Label | Meaning |
|---|---|
| `ci-build` | Continuous integration build — not for production use |
| `draft` | Formal draft for comment — used in structured review periods |
| `ballot` | Under ballot review (HL7 process, if applicable) |
| `active` | Published and approved for implementation |
| `retired` | Superseded by a newer version |

**Current version:** `0.1.0-ci-build` — draft, not yet approved for production implementation.

---

### Backwards Compatibility

The MoH commits to:
- Not introducing breaking changes without a major version increment
- Providing a minimum **12-month transition period** after a major version publication before
  the previous major version is retired
- Publishing a **migration guide** for every major version

Programme systems that implement against a published `active` version may continue to use that
version until its stated retirement date.

---

### Terminology Governance

Code systems and value sets maintained within this IG (prefixed `cr-`) are governed by the
CamDHEA TWG. Changes to values in these terminologies follow the same change management
process as profile changes.

Codes from externally governed terminologies (SNOMED CT, LOINC, ICD-10, ISO 3166, HL7 FHIR
core terminologies) are used in accordance with their respective licences and governance
processes.

---

### How to Submit Feedback

| Channel | Use For |
|---|---|
| **Email:** [camdheaig@moh.gov.kh](mailto:camdheaig@moh.gov.kh) | General feedback, change requests, questions |
| **GitHub Issues** | Bug reports, technical issues with the IG publication |
| **TWG meetings** | Attending quarterly meetings (by invitation — contact MoH) |
| **Public comment period** | During formal review periods, a comment form is circulated |

All feedback is welcome regardless of organisation. International partners and implementers
are encouraged to engage.

---

### IG Publication and Hosting

This IG is published using the **HL7 FHIR IG Publisher** toolchain and is hosted at:
[http://camdheaig.org/fhir](http://camdheaig.org/fhir)

Previous versions are archived and accessible at:
[http://camdheaig.org/fhir/history](http://camdheaig.org/fhir/history)

The source is maintained in a version-controlled repository. Authorised contributors may
access the repository by contacting the MoH Digital Health Department.
