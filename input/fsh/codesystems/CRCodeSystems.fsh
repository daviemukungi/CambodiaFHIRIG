// ============================================================
// CAMBODIA CLIENT REGISTRY — CODE SYSTEMS
// ============================================================

CodeSystem: CRIdentifierTypeCS
Id: cr-identifier-type-cs
Title: "CR Identifier Type Code System"
Description: "Codes representing the type and issuing authority for each linked identifier in the Cambodia Client Registry."
* ^url = "http://camdheaig.org/CodeSystem/cr-identifier-type"
* ^status = #active
* ^experimental = false
* #HID       "Health ID"                         "Unique health identifier assigned by the client registry (primary key)."
* #KIDC      "Khmer Identification Code"          "Khmer Identification Code issued under NSPI2 from the GDI Identity Platform."
* #KhmerID   "Khmer ID Card Number"              "National identity card number for Cambodian nationals from the GDI registry."
* #HIV       "HIV Programme Identifier"           "Identifier issued by the national HIV programme."
* #ANC       "ANC Programme Identifier"           "Identifier issued by the antenatal care programme."
* #EPI       "EPI Programme Identifier"           "Identifier issued by the expanded programme on immunisation."
* #TB        "TB Programme Identifier"            "Identifier issued by the national TB programme."
* #PMRS      "PMRS Identifier"                    "Identifier issued by PMRS2 for claims processing of social insurance schemes."
* #HEF       "Health Equity Fund Identifier"      "Identifier for ID Poor programmes from the social protection registry."
* #NSSF      "NSSF Identifier"                    "Identifier assigned by the national social security fund."
* #Other     "Other Programme Identifier"         "Other programme-specific identifier not covered by defined types."


CodeSystem: CRNameScriptCS
Id: cr-name-script-cs
Title: "CR Name Script Code System"
Description: "Codes indicating the script in which a patient name instance is recorded."
* ^url = "http://camdheaig.org/CodeSystem/cr-name-script"
* ^status = #active
* ^experimental = false
* #Khmer  "Khmer Script"  "Name recorded in Khmer script."
* #Latin  "Latin Script"  "Name recorded in Latin (romanised) script."


CodeSystem: CRDOBAccuracyCS
Id: cr-dob-accuracy-cs
Title: "CR Date of Birth Accuracy Code System"
Description: "Codes indicating the accuracy of the recorded date of birth."
* ^url = "http://camdheaig.org/CodeSystem/cr-dob-accuracy"
* ^status = #active
* ^experimental = false
* #exact             "Exact"              "Date of birth is confirmed exact."
* #estimated-year    "Estimated Year"     "Only the year of birth is known; month and day are estimated."
* #estimated-month   "Estimated Month"    "Year and month of birth are known; day is estimated."
* #unknown           "Unknown"            "Date of birth cannot be determined."


CodeSystem: CRSexCS
Id: cr-sex-cs
Title: "CR Biological Sex Code System"
Description: "Codes for the biological sex of an individual as recorded in the Cambodia Client Registry."
* ^url = "http://camdheaig.org/CodeSystem/cr-sex"
* ^status = #active
* ^experimental = false
* #male     "Male"     "Biological sex recorded as male."
* #female   "Female"   "Biological sex recorded as female."
* #unknown  "Unknown"  "Biological sex not determined (e.g. foetal death)."


CodeSystem: CRGenderIdentityCS
Id: cr-gender-identity-cs
Title: "CR Gender Identity Code System"
Description: "Codes for self-reported gender identity in the Cambodia Client Registry. Distinct from biological sex."
* ^url = "http://camdheaig.org/CodeSystem/cr-gender-identity"
* ^status = #active
* ^experimental = false
* #male              "Male"               "Self-reported gender identity: male."
* #female            "Female"             "Self-reported gender identity: female."
* #non-binary        "Non-binary"         "Self-reported gender identity: non-binary."
* #transgender-male  "Transgender Male"   "Self-reported gender identity: transgender male."
* #transgender-female "Transgender Female" "Self-reported gender identity: transgender female."
* #unknown           "Unknown"            "Gender identity not reported."


CodeSystem: CRRelationshipTypeCS
Id: cr-relationship-type-cs
Title: "CR Related Person Relationship Type Code System"
Description: "Codes representing the nature of the relationship between a related person and a registered patient."
* ^url = "http://camdheaig.org/CodeSystem/cr-relationship-type"
* ^status = #active
* ^experimental = false
* #mother             "Mother"            "The related person is the mother of the patient."
* #father             "Father"            "The related person is the father of the patient."
* #spouse             "Spouse"            "The related person is the spouse of the patient."
* #child              "Child"             "The related person is a child of the patient."
* #guardian           "Guardian"          "The related person is the legal guardian of the patient."
* #next_of_kin        "Next of Kin"       "The related person is next of kin."
* #emergency_contact  "Emergency Contact" "The related person is an emergency contact."
* #other              "Other"             "Other relationship type not covered by defined codes."


CodeSystem: CREducationLevelCS
Id: cr-education-level-cs
Title: "CR Education Level Code System"
Description: "Codes for highest level of formal education completed, aligned with Cambodia national education system classifications."
* ^url = "http://camdheaig.org/CodeSystem/cr-education-level"
* ^status = #active
* ^experimental = false
* #no_formal_education          "No Formal Education"           "Individual has received no formal education."
* #primary_incomplete           "Primary Incomplete"            "Started but did not complete primary school."
* #primary_complete             "Primary Complete"              "Completed primary school."
* #lower_secondary              "Lower Secondary"               "Completed lower secondary education."
* #upper_secondary              "Upper Secondary"               "Completed upper secondary education."
* #post_secondary_non_tertiary  "Post-Secondary Non-Tertiary"   "Completed post-secondary non-tertiary education."
* #tertiary                     "Tertiary"                      "Completed tertiary (university-level) education."
* #unknown                      "Unknown"                       "Education level not known."


CodeSystem: CREmploymentStatusCS
Id: cr-employment-status-cs
Title: "CR Employment Status Code System"
Description: "Codes for current employment status. Self-reported. Not for individual clinical decision-making."
* ^url = "http://camdheaig.org/CodeSystem/cr-employment-status"
* ^status = #active
* ^experimental = false
* #formal_employed          "Formally Employed"             "Employed in formal sector."
* #informal_employed        "Informally Employed"           "Employed in informal sector."
* #self_employed            "Self-Employed"                 "Self-employed."
* #unemployed_seeking       "Unemployed — Seeking"          "Unemployed and seeking employment."
* #unemployed_not_seeking   "Unemployed — Not Seeking"      "Unemployed and not seeking employment."
* #student                  "Student"                       "Currently enrolled as a student."
* #retired                  "Retired"                       "Retired."
* #unable_to_work           "Unable to Work"                "Unable to work due to disability or illness."
* #unknown                  "Unknown"                       "Employment status not known."


CodeSystem: CROccupationCategoryCS
Id: cr-occupation-category-cs
Title: "CR Occupation Category Code System"
Description: "Broad occupational category codes calibrated to Cambodia's primary occupational health risk profiles."
* ^url = "http://camdheaig.org/CodeSystem/cr-occupation-category"
* ^status = #active
* ^experimental = false
* #agriculture_fishing      "Agriculture / Fishing"         "Primary occupation in agriculture or fishing."
* #garment_factory          "Garment Factory Worker"        "Employed in the garment or textile manufacturing sector."
* #construction             "Construction Worker"           "Employed in the construction sector."
* #informal_trade           "Informal Trade"                "Engaged in informal trading or vending."
* #transport                "Transport Worker"              "Employed in the transport sector."
* #domestic_work            "Domestic Worker"               "Engaged in domestic work."
* #formal_public_sector     "Formal Public Sector"          "Employed in the formal public sector."
* #formal_private_sector    "Formal Private Sector"         "Employed in the formal private sector."
* #healthcare_worker        "Healthcare Worker"             "Employed in the health sector."
* #student_occupation       "Student"                       "Currently enrolled as a student."
* #not_applicable           "Not Applicable"                "Not applicable to this individual."
* #other                    "Other"                         "Occupation not covered by defined categories."
* #unknown                  "Unknown"                       "Occupation not known."


CodeSystem: CRHealthFinancingTypeCS
Id: cr-health-financing-type-cs
Title: "CR Health Financing Type Code System"
Description: "Codes for the primary health financing mechanism applicable to the individual."
* ^url = "http://camdheaig.org/CodeSystem/cr-health-financing-type"
* ^status = #active
* ^experimental = false
* #health_equity_fund                "Health Equity Fund (HEF)"              "Covered under the Health Equity Fund for ID Poor beneficiaries."
* #nssf                              "NSSF"                                  "Covered under the National Social Security Fund."
* #private_insurance                 "Private Insurance"                     "Covered by private health insurance."
* #community_based_health_insurance  "Community-Based Health Insurance"      "Covered by a community-based health insurance scheme."
* #out_of_pocket                     "Out of Pocket"                         "Pays for health services out of pocket."
* #unknown                           "Unknown"                               "Health financing type not known."
