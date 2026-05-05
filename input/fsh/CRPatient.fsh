// ╔══════════════════════════════════════════════════════════════════════════════╗
// ║        Cambodia Client Registry (CamDHEA) — FHIR FSH Definitions           ║
// ║        Generated from CR Data Dictionary v1.0                               ║
// ║        Covers: Patient | RelatedPerson | Extensions                         ║
// ╚══════════════════════════════════════════════════════════════════════════════╝


// ============================================================
// ALIASES
// ============================================================

Alias: $IdentifierUse         = http://hl7.org/fhir/identifier-use
Alias: $NameUse               = http://hl7.org/fhir/name-use
Alias: $AddressUse            = http://hl7.org/fhir/address-use
Alias: $AdminGender           = http://hl7.org/fhir/administrative-gender
Alias: $RelationshipType      = http://terminology.hl7.org/CodeSystem/v3-RoleCode
Alias: $ContactPoint          = http://hl7.org/fhir/contact-point-system
Alias: $ISO3166               = urn:iso:std:iso:3166
Alias: $CRBase                = http://clientregistry.org
Alias: $CamDHEA               = http://camdheaig.org
Alias: $CRIdentifierTypeCS    = http://camdheaig.org/CodeSystem/cr-identifier-type
Alias: $CRNameScriptCS        = http://camdheaig.org/CodeSystem/cr-name-script
Alias: $CRDOBAccuracyCS       = http://camdheaig.org/CodeSystem/cr-dob-accuracy
Alias: $CREducationLevelCS    = http://camdheaig.org/CodeSystem/cr-education-level
Alias: $CREmploymentStatusCS  = http://camdheaig.org/CodeSystem/cr-employment-status
Alias: $CROccupationCS        = http://camdheaig.org/CodeSystem/cr-occupation-category
Alias: $CRHealthFinancingCS   = http://camdheaig.org/CodeSystem/cr-health-financing-type
Alias: $CRRelationshipTypeCS  = http://camdheaig.org/CodeSystem/cr-relationship-type


// ============================================================
// EXTENSIONS
// ============================================================

Extension: CRNameScriptExtension
Id: cr-name-script
Title: "CR Name Script"
Description: "Indicates the script (Khmer or Latin) in which this HumanName instance is recorded. Required to distinguish Khmer and Latin script name entries. Minimum one Khmer official name instance required per patient."
* ^url = "http://camdheaig.org/StructureDefinition/cr-name-script"
* ^context[+].type = #element
* ^context[=].expression = "Patient.name"
* value[x] only Coding
* valueCoding from CRNameScriptVS (required)


Extension: CRDOBAccuracyExtension
Id: cr-dob-accuracy
Title: "CR Date of Birth Accuracy"
Description: "Indicates whether the recorded date of birth is exact, estimated to year level, estimated to month level, or unknown. Required alongside Patient.birthDate to prevent fabrication of unknown date components and enable matching logic to apply appropriate tolerance."
* ^url = "http://camdheaig.org/StructureDefinition/cr-dob-accuracy"
* ^context[+].type = #element
* ^context[=].expression = "Patient.birthDate"
* value[x] only Coding
* valueCoding from CRDOBAccuracyVS (required)


Extension: CREstimatedAgeExtension
Id: cr-estimated-age
Title: "CR Estimated Age at Registration"
Description: "Age in years estimated at point of registration, recorded where date of birth cannot be established. Recorded once at registration — not updated over time as the individual ages."
* ^url = "http://camdheaig.org/StructureDefinition/cr-estimated-age"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only positiveInt


Extension: CRGenderIdentityExtension
Id: cr-gender-identity
Title: "CR Gender Identity"
Description: "Self-reported gender identity of the individual. Distinct from biological sex (Patient.gender). Optional. Must not be used for access control decisions."
* ^url = "http://camdheaig.org/StructureDefinition/cr-gender-identity"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only Coding
* valueCoding from CRGenderIdentityVS (extensible)


Extension: CRNationalityExtension
Id: cr-nationality
Title: "CR Nationality"
Description: "Nationality of the individual as declared at registration. Multiple values permitted for dual nationality. ISO 3166-1 alpha-3 codes. Not verified against civil documentation."
* ^url = "http://camdheaig.org/StructureDefinition/cr-nationality"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only CodeableConcept
* valueCodeableConcept from $ISO3166 (required)


Extension: CREducationLevelExtension
Id: cr-education-level
Title: "CR Education Level"
Description: "Highest level of formal education completed. Self-reported. For aggregate HMIS planning and health equity analysis. ACCESS RESTRICTED — must not be visible at point of care without explicit programme justification."
* ^url = "http://camdheaig.org/StructureDefinition/cr-education-level"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only Coding
* valueCoding from CREducationLevelVS (required)


Extension: CREmploymentStatusExtension
Id: cr-employment-status
Title: "CR Employment Status"
Description: "Current employment status. Self-reported. Not verified. For aggregate planning and health equity analysis. ACCESS RESTRICTED — must not be used for individual clinical decision-making."
* ^url = "http://camdheaig.org/StructureDefinition/cr-employment-status"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only Coding
* valueCoding from CREmploymentStatusVS (required)


Extension: CROccupationCategoryExtension
Id: cr-occupation-category
Title: "CR Occupation Category"
Description: "Broad occupational category of the individual's primary occupation. Self-reported. For occupational health risk disaggregation. ACCESS RESTRICTED."
* ^url = "http://camdheaig.org/StructureDefinition/cr-occupation-category"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only Coding
* valueCoding from CROccupationCategoryVS (required)


Extension: CRHealthFinancingTypeExtension
Id: cr-health-financing-type
Title: "CR Health Financing Type"
Description: "Primary health financing mechanism(s) for the individual. Multiple values permitted. Validated against social protection registry where available. ACCESS RESTRICTED."
* ^url = "http://camdheaig.org/StructureDefinition/cr-health-financing-type"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* value[x] only Coding
* valueCoding from CRHealthFinancingTypeVS (required)


// ============================================================
// PATIENT PROFILE
// ============================================================

Profile: CRPatient
Parent: Patient
Id: cr-patient
Title: "CR Patient"
Description: """
Cambodia Client Registry (CamDHEA) Patient profile. Represents a registered individual in the national client registry.

**Key constraints:**
- HID (10-digit, Damm-validated) is the mandatory system-generated primary key
- At least one official Khmer-script name instance is required
- Biological sex is required; gender identity is optional and distinct
- Date of birth must be qualified by the dob-accuracy extension
- Address must include at minimum district and province
- SDOH fields (education, employment, occupation, financing) carry elevated access controls
"""
* ^url = "http://camdheaig.org/StructureDefinition/cr-patient"
* ^status = #active
* ^experimental = false

// ── Identifiers ────────────────────────────────────────────
// At least one identifier (HID) is required.
* identifier 1..*

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice on identifier.system to separate HID from linked identifiers."

* identifier contains
    hid 1..1 MS and
    kidc 0..1 and
    khmerIdCard 0..1 and
    programmeIdentifier 0..* and
    pmrsId 0..1 and
    hefId 0..1 and
    nssfId 0..1

// HID
* identifier[hid].system = "http://clientregistry.org/hid" (exactly)
* identifier[hid].use = #official (exactly)
* identifier[hid].value 1..1 MS
* identifier[hid].value ^short = "10-digit numeric HID string. Must pass Damm algorithm check digit. System-generated. Immutable. Never reused."
* identifier[hid].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[hid].type.coding.code = #HID

// KIDC
* identifier[kidc].system = "http://clientregistry.org/kidc" (exactly)
* identifier[kidc].value ^short = "10-digit KIDC per GDI IPIS specification. Immutable once recorded."
* identifier[kidc].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[kidc].type.coding.code = #KIDC

// Khmer ID Card
* identifier[khmerIdCard].system = "http://clientregistry.org/khmer-id-card" (exactly)
* identifier[khmerIdCard].value ^short = "Khmer national ID card number per GDI specification. Not applicable to foreign nationals or those under 15."
* identifier[khmerIdCard].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[khmerIdCard].type.coding.code = #KhmerID

// Programme Identifiers (HIV, ANC, EPI, TB etc.)
* identifier[programmeIdentifier].system ^short = "Programme-specific system URI (e.g. http://clientregistry.org/hiv-programme)"
* identifier[programmeIdentifier].value ^short = "Programme-issued identifier. Must be accompanied by identifier type."
* identifier[programmeIdentifier].type 1..1
* identifier[programmeIdentifier].type from CRIdentifierTypeVS (required)

// PMRS
* identifier[pmrsId].system = "http://clientregistry.org/pmrs" (exactly)
* identifier[pmrsId].value ^short = "PMRS2 identifier for social insurance claims. Will be phased once KIDC is implemented."
* identifier[pmrsId].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[pmrsId].type.coding.code = #PMRS

// HEF
* identifier[hefId].system = "http://clientregistry.org/hef" (exactly)
* identifier[hefId].value ^short = "Health Equity Fund identifier from social protection registry. Immutable once recorded."
* identifier[hefId].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[hefId].type.coding.code = #HEF

// NSSF
* identifier[nssfId].system = "http://clientregistry.org/nssf" (exactly)
* identifier[nssfId].value ^short = "NSSF identifier. Immutable once recorded."
* identifier[nssfId].type.coding.system = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* identifier[nssfId].type.coding.code = #NSSF

// ── Active ─────────────────────────────────────────────────
* active 1..1 MS
* active ^short = "Whether this patient record is active. Defaults to true."

// ── Name ───────────────────────────────────────────────────
// At least one official Khmer-script name instance is required.
* name 1..*
* name MS
* name.extension contains CRNameScriptExtension named nameScript 1..1 MS
* name.use 1..1 MS
* name.use from http://hl7.org/fhir/ValueSet/name-use (required)
* name.use ^short = "Permitted: official, nickname, old, temp. At minimum one official instance required."
* name.family 1..1 MS
* name.family ^short = "Family name in the script indicated by nameScript extension. Must not contain given name."
* name.given 1..* MS
* name.given ^short = "Given name(s) in the script indicated by nameScript extension. Must not contain family name."
* name.text ^short = "Derived display string. Not authoritative. Must not be used for matching or deduplication."

// ── Telecom ────────────────────────────────────────────────
* telecom ^short = "Phone number in E.164 format including country code."
* telecom.system = #phone (exactly)
* telecom.value ^short = "Phone number. E.164 format preferred (e.g. +85512345678)."

// ── Gender (biological sex mapped) ────────────────────────
* gender 1..1 MS
* gender ^short = "Biological sex mapped to FHIR administrative gender. Distinct from gender identity extension."
* gender ^comment = "Permitted values: male, female, unknown. Must not be used for access control. unknown required for foetal death where sex was not determined."

// ── Birth Date ─────────────────────────────────────────────
* birthDate 1..1 MS
* birthDate ^short = "ISO 8601 date. Partial formats (YYYY or YYYY-MM) permitted where full date is unknown. Must not be a future date."
* birthDate.extension contains CRDOBAccuracyExtension named dobAccuracy 1..1 MS

// ── Deceased ───────────────────────────────────────────────
* deceased[x] MS
* deceasedBoolean ^short = "Indicates whether the individual is known to be deceased. Defaults to false. HID is never reused on death."
* deceasedDateTime ^short = "Date of death in ISO 8601. Must not precede birthDate. Partial dates permitted."

// ── Address ────────────────────────────────────────────────
* address MS
* address ^short = "Cambodian administrative address. Repeatable. district and state are required at minimum."
* address.use 1..1
* address.use ^short = "Permitted: home, temp, old."
* address.line ^short = "Village name or code (lowest administrative level)."
* address.district ^short = "Commune/Sangkat (recommended minimum for reporting) and District/Khan."
* address.state 1..1
* address.state ^short = "Province or capital city. Required."
* address.text ^short = "Full address as display string. Not authoritative — structured fields are primary."

// ── Extensions ─────────────────────────────────────────────
* extension contains
    CREstimatedAgeExtension named estimatedAge 0..1 and
    CRGenderIdentityExtension named genderIdentity 0..1 and
    CRNationalityExtension named nationality 0..* and
    CREducationLevelExtension named educationLevel 0..1 and
    CREmploymentStatusExtension named employmentStatus 0..1 and
    CROccupationCategoryExtension named occupationCategory 0..1 and
    CRHealthFinancingTypeExtension named healthFinancingType 0..*

* extension[estimatedAge] ^short = "Age in years at registration. Recorded where date of birth is unknown. Not updated over time."
* extension[genderIdentity] ^short = "Self-reported gender identity. Optional. Distinct from biological sex. Must not be used for access control."
* extension[nationality] ^short = "ISO 3166-1 alpha-3 nationality code. Multiple permitted for dual nationality. Self-declared."
* extension[educationLevel] ^short = "ACCESS RESTRICTED. Highest education level completed. For aggregate HMIS analysis only."
* extension[employmentStatus] ^short = "ACCESS RESTRICTED. Current employment status. Self-reported. Not for clinical decision-making."
* extension[occupationCategory] ^short = "ACCESS RESTRICTED. Occupational category for health risk disaggregation."
* extension[healthFinancingType] ^short = "ACCESS RESTRICTED. Health financing mechanism(s). Multiple permitted. Validated against social protection registry."


// ============================================================
// RELATED PERSON PROFILE
// ============================================================

Profile: CRRelatedPerson
Parent: RelatedPerson
Id: cr-related-person
Title: "CR Related Person"
Description: """
Cambodia Client Registry Related Person profile. Represents a person with a defined relationship to a registered patient.

**Key constraints:**
- relationship type is required for every record
- related_person_hid links to a registered patient record where available (enables bidirectional registry linkage)
- Name fields are required only where related_person_hid is not recorded
- Mother-child linkage in MCH programmes uses this resource with relationship type #mother
"""
* ^url = "http://camdheaig.org/StructureDefinition/cr-related-person"
* ^status = #active
* ^experimental = false

* patient 1..1 MS
* patient ^short = "Reference to the registered Patient (identified by HID) to whom this person is related."

* relationship 1..1 MS
* relationship from CRRelationshipTypeVS (required)
* relationship ^short = "Nature of relationship. Required. Permitted: mother, father, spouse, child, guardian, next_of_kin, emergency_contact, other."

* name ^short = "Name of the related person. Required if related_person_hid (identifier) is not recorded."
* name.family ^short = "Family name. Required if name is recorded."
* name.given ^short = "Given name. Required if name is recorded."

// Related person HID identifier slice
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open

* identifier contains
    relatedPersonHid 0..1

* identifier[relatedPersonHid].system = "http://clientregistry.org/hid" (exactly)
* identifier[relatedPersonHid].value ^short = "HID of the related person if registered in the client registry. Enables bidirectional registry linkage."

* telecom ^short = "Contact phone number for the related person. E.164 format preferred."
* telecom.system = #phone (exactly)

* gender ^short = "Biological sex of related person. Permitted: male, female, unknown."

* birthDate ^short = "Date of birth of the related person. ISO 8601. Partial dates permitted. Particularly relevant for maternal age in MCH records."

* period ^short = "Active period of this relationship record."
* period.start ^short = "Date from which the relationship is recorded as active. Must not be a future date."
* period.end ^short = "Date on which the relationship ceased. Absence indicates currently active."


// ============================================================
// EXAMPLE INSTANCES
// ============================================================

Instance: CRPatientExample
InstanceOf: CRPatient
Title: "CR Patient Example — Sokh Dara"
Description: "Example patient demonstrating the full Cambodia Client Registry Patient profile, including all identifier types, Khmer and Latin name instances, SDOH extensions, and address structure."
Usage: #example

* identifier[hid].system = "http://clientregistry.org/hid"
* identifier[hid].use = #official
* identifier[hid].value = "4278139652"
* identifier[hid].type.coding = $CRIdentifierTypeCS#HID "Health ID"
* identifier[hid].type.text = "Health ID"

* identifier[kidc].system = "http://clientregistry.org/kidc"
* identifier[kidc].value = "5310274819"
* identifier[kidc].type.coding = $CRIdentifierTypeCS#KIDC "Khmer Identification Code"

* identifier[programmeIdentifier][+].system = "http://clientregistry.org/hiv-programme"
* identifier[programmeIdentifier][=].value = "HIV-KH-00419823"
* identifier[programmeIdentifier][=].type.coding = $CRIdentifierTypeCS#HIV "HIV Programme Identifier"

* active = true

// Khmer script official name
* name[+].use = #official
* name[=].extension[nameScript].valueCoding = $CRNameScriptCS#Khmer "Khmer Script"
* name[=].family = "សុខ"
* name[=].given[+] = "ដារា"
* name[=].given[+] = "វិសាលខ"
* name[=].text = "សុខ ដារា វិសាលខ"

// Latin script name
* name[+].use = #official
* name[=].extension[nameScript].valueCoding = $CRNameScriptCS#Latin "Latin Script"
* name[=].family = "Sokh"
* name[=].given[+] = "Dara"
* name[=].given[+] = "Visal"
* name[=].text = "Sokh Dara Visal"

* telecom[+].system = #phone
* telecom[=].value = "+85598661003"

* gender = #male

* birthDate = "1985-04-11"
* birthDate.extension[dobAccuracy].valueCoding = $CRDOBAccuracyCS#exact "Exact"

* deceasedBoolean = false

// Address
* address[+].use = #home
* address[=].line[+] = "Phum Prey Thom"
* address[=].district = "Sangkat Tonle Bassac, Khan Chamkar Mon"
* address[=].state = "Phnom Penh"
* address[=].text = "Phum Prey Thom, Sangkat Tonle Bassac, Khan Chamkar Mon, Phnom Penh"

// Extensions
* extension[nationality].valueCodeableConcept.coding[+] = $ISO3166#KHM "Cambodia"

* extension[educationLevel].valueCoding = $CREducationLevelCS#upper_secondary "Upper Secondary"

* extension[employmentStatus].valueCoding = $CREmploymentStatusCS#informal_employed "Informally Employed"

* extension[occupationCategory].valueCoding = $CROccupationCS#garment_factory "Garment Factory Worker"

* extension[healthFinancingType][+].valueCoding = $CRHealthFinancingCS#health_equity_fund "Health Equity Fund (HEF)"


Instance: CRRelatedPersonExample
InstanceOf: CRRelatedPerson
Title: "CR Related Person Example — Mother of Sokh Dara"
Description: "Example RelatedPerson record demonstrating mother-child linkage in the Cambodia Client Registry."
Usage: #example

* patient = Reference(CRPatientExample)

* identifier[relatedPersonHid].system = "http://clientregistry.org/hid"
* identifier[relatedPersonHid].value = "5831024796"

* relationship.coding = $CRRelationshipTypeCS#mother "Mother"
* relationship.text = "Mother"

* name[+].family = "សុខ"
* name[=].given[+] = "ចន្ទ"

* telecom[+].system = #phone
* telecom[=].value = "+85578123456"

* gender = #female

* birthDate = "1960-07-22"

* period.start = "1985-04-11"
