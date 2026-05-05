### Glossary

Abbreviations, Khmer terms, and technical terminology used in this Implementation Guide.

---

### Abbreviations

| Abbreviation | Full Term |
|---|---|
| **ANC** | Antenatal Care |
| **API** | Application Programming Interface |
| **ART** | Antiretroviral Therapy |
| **CamDHEA** | Cambodia Digital Health Exchange Architecture |
| **CR** | Client Registry |
| **DHIS2** | District Health Information System version 2 |
| **EPI** | Expanded Programme on Immunisation |
| **FHIR** | Fast Healthcare Interoperability Resources |
| **GDI** | General Department of Identification (Ministry of Interior) |
| **HEF** | Health Equity Fund |
| **HID** | Health Identifier (national unique patient health ID) |
| **HIS** | Health Information System |
| **HISWG** | Health Information System Working Group |
| **HMIS** | Health Management Information System |
| **IHE** | Integrating the Healthcare Enterprise |
| **IG** | Implementation Guide |
| **IPIS** | Identity Platform Integration Service (GDI) |
| **JSON** | JavaScript Object Notation |
| **KIDC** | Khmer Identification Code |
| **MCH** | Maternal and Child Health |
| **mTLS** | Mutual Transport Layer Security |
| **MoEF** | Ministry of Economy and Finance |
| **MoH** | Ministry of Health, Kingdom of Cambodia |
| **MoI** | Ministry of Interior, Kingdom of Cambodia |
| **NiDa** | National Institute of Statistics |
| **NSSF** | National Social Security Fund |
| **NSPI2** | National Secure Population Identification Infrastructure Phase 2 |
| **OAuth** | Open Authorisation |
| **OpenHIE** | Open Health Information Exchange |
| **OpenMRS** | Open Medical Record System |
| **PMRS** | Patient Management and Revenue System |
| **PMTCT** | Prevention of Mother-to-Child Transmission |
| **REST** | Representational State Transfer |
| **SDOH** | Social Determinants of Health |
| **TB** | Tuberculosis |
| **TLS** | Transport Layer Security |
| **TWG** | Technical Working Group |
| **WHO** | World Health Organization |
| **XML** | Extensible Markup Language |

---

### Key Terms — English / Khmer

| English Term | Khmer | Definition |
|---|---|---|
| Health Identifier | អត្តលេខសុខភាព | The 10-digit unique number assigned by the Client Registry to each registered patient |
| Client Registry | បញ្ជីអតិថិជន | The national master patient index that stores identity records and cross-references |
| Patient | អ្នកជំងឺ / អ្នករស់នៅ | An individual registered in the Client Registry |
| Health ID (HID) | លេខអត្តសញ្ញាណសុខភាព | See Health Identifier |
| Date of birth | ថ្ងៃខែឆ្នាំកំណើត | ISO 8601 date of birth |
| Family name | នាមត្រកូល | Surname — in Khmer naming convention, typically placed first |
| Given name | នាមខ្លួន | First/given name — in Khmer naming convention, typically placed second |
| Province | ខេត្ត | Top administrative division (25 in Cambodia) |
| District / Khan | ស្រុក / ខណ្ឌ | Second administrative division |
| Commune / Sangkat | ឃុំ / សង្កាត់ | Third administrative division |
| Village / Phum | ភូមិ | Lowest administrative division |
| Health Equity Fund | មូលនិធិសមធម៌សុខភាព | Government scheme providing free healthcare to ID Poor beneficiaries |
| National Social Security Fund | មូលនិធិសន្តិសុខសង្គមជាតិ | Social security scheme for formal sector workers |
| ID Poor | ID Poor | Government poverty identification scheme administered by MoEF |
| Ministry of Health | ក្រសួងសុខាភិបាល | The national ministry responsible for health policy and health service delivery |
| General Department of Identification | នាយកដ្ឋានអត្តសញ្ញាណកម្ម | GDI — government body managing civil identity and the Khmer ID system |
| Khmer Identification Code | លេខសម្គាល់ខ្មែរ | The 10-digit national identity code issued under NSPI2 by GDI |
| Interoperability | អន្តរប្រតិបត្តិការ | The ability of different health information systems to exchange and use data |
| Profile | ទម្រង់ | A FHIR profile — a set of constraints and extensions applied to a base FHIR resource |
| Extension | ការពង្រីក | A FHIR extension — an additional data element not present in the base FHIR standard |
| Value set | សំណុំតម្លៃ | A defined set of permitted codes for a given data element |
| Code system | ប្រព័ន្ធកូដ | A collection of codes and their meanings |

---

### Identifier Format Quick Reference

| ID | Format | Example |
|---|---|---|
| HID | 10 digits, Damm-validated | `4278139652` |
| KIDC | 10 digits (GDI format) | `5310274819` |
| Phone (Cambodia) | E.164: +855 + 8–9 digits | `+85598661003` |
| ISO 3166-1 alpha-3 (Cambodia) | 3-letter code | `KHM` |
| ISO 3166-1 alpha-2 (Cambodia) | 2-letter code | `KH` |

---

### Khmer Script Note

Cambodian names are recorded in both **Khmer script** (ក្មែរ) and **Latin script** (romanised).
Both forms are required in the Client Registry. Name matching and deduplication algorithms must
be able to handle both scripts, including normalisation of diacritics in Latin-script names.

Khmer Unicode is the standard encoding for all Khmer-script content in this system.
Systems implementing the Client Registry API **must** support UTF-8 encoding for all text fields.
