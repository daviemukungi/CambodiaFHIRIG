### Downloads

This page lists the downloadable artefacts produced by this Implementation Guide.

---

### NPM Package

The FHIR NPM package for this IG contains all profiles, value sets, code systems, and
example instances in a format that can be loaded by FHIR validators and conformance testing tools.

| Package | Version | Description |
|---|---|---|
| `fhir.kh.camdheaig` | `0.1.0` | Full IG package — profiles, terminology, examples |

**To install via FHIR NPM:**
```
npm --registry https://packages.simplifier.net install fhir.kh.camdheaig@0.1.0
```

**To load in the FHIR Validator:**
```
java -jar validator_cli.jar -version 4.0.1 -ig fhir.kh.camdheaig#0.1.0 <file.json>
```

---

### Formal Artefacts

All artefacts are available in JSON format from the [Artifacts](artifacts.html) page.
Direct links to key artefacts:

#### Profiles (StructureDefinitions)

| Artefact | URL |
|---|---|
| CRPatient | [StructureDefinition/cr-patient](StructureDefinition-cr-patient.html) |
| CRRelatedPerson | [StructureDefinition/cr-related-person](StructureDefinition-cr-related-person.html) |

#### Extensions

| Artefact | URL |
|---|---|
| CR Name Script | [StructureDefinition/cr-name-script](StructureDefinition-cr-name-script.html) |
| CR DOB Accuracy | [StructureDefinition/cr-dob-accuracy](StructureDefinition-cr-dob-accuracy.html) |
| CR Estimated Age | [StructureDefinition/cr-estimated-age](StructureDefinition-cr-estimated-age.html) |
| CR Gender Identity | [StructureDefinition/cr-gender-identity](StructureDefinition-cr-gender-identity.html) |
| CR Nationality | [StructureDefinition/cr-nationality](StructureDefinition-cr-nationality.html) |
| CR Education Level | [StructureDefinition/cr-education-level](StructureDefinition-cr-education-level.html) |
| CR Employment Status | [StructureDefinition/cr-employment-status](StructureDefinition-cr-employment-status.html) |
| CR Occupation Category | [StructureDefinition/cr-occupation-category](StructureDefinition-cr-occupation-category.html) |
| CR Health Financing Type | [StructureDefinition/cr-health-financing-type](StructureDefinition-cr-health-financing-type.html) |

#### Value Sets

| Artefact | URL |
|---|---|
| CR Identifier Type VS | [ValueSet/cr-identifier-type-vs](ValueSet-cr-identifier-type-vs.html) |
| CR Name Script VS | [ValueSet/cr-name-script-vs](ValueSet-cr-name-script-vs.html) |
| CR DOB Accuracy VS | [ValueSet/cr-dob-accuracy-vs](ValueSet-cr-dob-accuracy-vs.html) |
| CR Sex VS | [ValueSet/cr-sex-vs](ValueSet-cr-sex-vs.html) |
| CR Gender Identity VS | [ValueSet/cr-gender-identity-vs](ValueSet-cr-gender-identity-vs.html) |
| CR Relationship Type VS | [ValueSet/cr-relationship-type-vs](ValueSet-cr-relationship-type-vs.html) |
| CR Education Level VS | [ValueSet/cr-education-level-vs](ValueSet-cr-education-level-vs.html) |
| CR Employment Status VS | [ValueSet/cr-employment-status-vs](ValueSet-cr-employment-status-vs.html) |
| CR Occupation Category VS | [ValueSet/cr-occupation-category-vs](ValueSet-cr-occupation-category-vs.html) |
| CR Health Financing Type VS | [ValueSet/cr-health-financing-type-vs](ValueSet-cr-health-financing-type-vs.html) |

#### Code Systems

| Artefact | URL |
|---|---|
| CR Identifier Type CS | [CodeSystem/cr-identifier-type-cs](CodeSystem-cr-identifier-type-cs.html) |
| CR Name Script CS | [CodeSystem/cr-name-script-cs](CodeSystem-cr-name-script-cs.html) |
| CR DOB Accuracy CS | [CodeSystem/cr-dob-accuracy-cs](CodeSystem-cr-dob-accuracy-cs.html) |
| CR Sex CS | [CodeSystem/cr-sex-cs](CodeSystem-cr-sex-cs.html) |
| CR Gender Identity CS | [CodeSystem/cr-gender-identity-cs](CodeSystem-cr-gender-identity-cs.html) |
| CR Relationship Type CS | [CodeSystem/cr-relationship-type-cs](CodeSystem-cr-relationship-type-cs.html) |
| CR Education Level CS | [CodeSystem/cr-education-level-cs](CodeSystem-cr-education-level-cs.html) |
| CR Employment Status CS | [CodeSystem/cr-employment-status-cs](CodeSystem-cr-employment-status-cs.html) |
| CR Occupation Category CS | [CodeSystem/cr-occupation-category-cs](CodeSystem-cr-occupation-category-cs.html) |
| CR Health Financing Type CS | [CodeSystem/cr-health-financing-type-cs](CodeSystem-cr-health-financing-type-cs.html) |

---

### Example Instances

Example resources are provided for testing and reference.

| Instance | Profile | Description |
|---|---|---|
| [CRPatientExample](Patient-CRPatientExample.html) | CRPatient | Full example patient — Sokh Dara — with all identifier types and extensions |
| [CRRelatedPersonExample](RelatedPerson-CRRelatedPersonExample.html) | CRRelatedPerson | Mother of Sokh Dara — demonstrates mother-child linkage |

---

### Validation

#### Using the HL7 FHIR Validator

1. Download the FHIR Validator CLI: [https://github.com/hapifhir/org.hl7.fhir.core/releases](https://github.com/hapifhir/org.hl7.fhir.core/releases)
2. Download the IG package (`fhir.kh.camdheaig#0.1.0.tgz`) from the Artifacts section
3. Run:
```bash
java -jar validator_cli.jar \
  -version 4.0.1 \
  -ig fhir.kh.camdheaig#0.1.0 \
  -profile http://camdheaig.org/StructureDefinition/cr-patient \
  Patient-example.json
```

#### Common Validation Errors

| Error | Resolution |
|---|---|
| `Patient.identifier: minimum required = 1` | At least one `identifier[hid]` entry must be present |
| `HID fails Damm check digit` | Verify the HID was generated by the Client Registry system |
| `identifier[hid].system: fixed value mismatch` | The system URI must be exactly `http://clientregistry.org/hid` |
| `name.extension[nameScript] missing` | Every name instance must have the nameScript extension |

---

### Source Code

The FSH (FHIR Shorthand) source for this IG is maintained in a version-controlled repository.
For access, contact [camdheaig@moh.gov.kh](mailto:camdheaig@moh.gov.kh).

---

### Licence

This Implementation Guide and all artefacts are published under the
[Creative Commons Zero v1.0 Universal (CC0 1.0)](https://creativecommons.org/publicdomain/zero/1.0/)
licence. You are free to use, adapt, and distribute these artefacts without restriction.
Attribution to the Ministry of Health, Kingdom of Cambodia is appreciated but not required.
