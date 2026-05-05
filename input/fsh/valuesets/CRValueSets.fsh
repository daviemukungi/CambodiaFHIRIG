// ============================================================
// CAMBODIA CLIENT REGISTRY — VALUE SETS
// ============================================================

ValueSet: CRIdentifierTypeVS
Id: cr-identifier-type-vs
Title: "CR Identifier Type Value Set"
Description: "Permitted identifier types for use in Patient.identifier.type in the Cambodia Client Registry."
* ^url = "http://camdheaig.org/ValueSet/cr-identifier-type"
* ^status = #active
* include codes from system CRIdentifierTypeCS


ValueSet: CRNameScriptVS
Id: cr-name-script-vs
Title: "CR Name Script Value Set"
Description: "Permitted script values for patient name instances."
* ^url = "http://camdheaig.org/ValueSet/cr-name-script"
* ^status = #active
* include codes from system CRNameScriptCS


ValueSet: CRDOBAccuracyVS
Id: cr-dob-accuracy-vs
Title: "CR Date of Birth Accuracy Value Set"
Description: "Permitted values for date of birth accuracy qualification."
* ^url = "http://camdheaig.org/ValueSet/cr-dob-accuracy"
* ^status = #active
* include codes from system CRDOBAccuracyCS


ValueSet: CRSexVS
Id: cr-sex-vs
Title: "CR Biological Sex Value Set"
Description: "Permitted biological sex values in the Cambodia Client Registry."
* ^url = "http://camdheaig.org/ValueSet/cr-sex"
* ^status = #active
* include codes from system CRSexCS


ValueSet: CRGenderIdentityVS
Id: cr-gender-identity-vs
Title: "CR Gender Identity Value Set"
Description: "Permitted gender identity values. Self-reported. Distinct from biological sex."
* ^url = "http://camdheaig.org/ValueSet/cr-gender-identity"
* ^status = #active
* include codes from system CRGenderIdentityCS


ValueSet: CRRelationshipTypeVS
Id: cr-relationship-type-vs
Title: "CR Related Person Relationship Type Value Set"
Description: "Permitted relationship type values for RelatedPerson records in the Cambodia Client Registry."
* ^url = "http://camdheaig.org/ValueSet/cr-relationship-type"
* ^status = #active
* include codes from system CRRelationshipTypeCS


ValueSet: CREducationLevelVS
Id: cr-education-level-vs
Title: "CR Education Level Value Set"
Description: "Permitted education level values. For aggregate HMIS planning. Access restricted at point of care."
* ^url = "http://camdheaig.org/ValueSet/cr-education-level"
* ^status = #active
* include codes from system CREducationLevelCS


ValueSet: CREmploymentStatusVS
Id: cr-employment-status-vs
Title: "CR Employment Status Value Set"
Description: "Permitted employment status values. Self-reported. Access restricted at point of care."
* ^url = "http://camdheaig.org/ValueSet/cr-employment-status"
* ^status = #active
* include codes from system CREmploymentStatusCS


ValueSet: CROccupationCategoryVS
Id: cr-occupation-category-vs
Title: "CR Occupation Category Value Set"
Description: "Permitted occupation category values for occupational health risk disaggregation."
* ^url = "http://camdheaig.org/ValueSet/cr-occupation-category"
* ^status = #active
* include codes from system CROccupationCategoryCS


ValueSet: CRHealthFinancingTypeVS
Id: cr-health-financing-type-vs
Title: "CR Health Financing Type Value Set"
Description: "Permitted health financing type values. Multiple values permitted per patient."
* ^url = "http://camdheaig.org/ValueSet/cr-health-financing-type"
* ^status = #active
* include codes from system CRHealthFinancingTypeCS
