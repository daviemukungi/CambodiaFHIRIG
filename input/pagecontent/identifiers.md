### Identifier System

The CamDHEA Client Registry manages multiple patient identifier types. This page describes
the purpose, format, and lifecycle of each identifier.

---

### The Health ID (HID)

The **Health ID (HID)** is the primary key of the CamDHEA Client Registry.

| Property | Value |
|---|---|
| Format | 10-digit numeric string (e.g. `4278139652`) |
| Check digit | Damm algorithm (digit 10) |
| Generation | System-generated at first registration — never manually assigned |
| Persistence | Immutable. The HID assigned at first registration is never changed or reused |
| Death | On confirmed death, the HID is permanently retired. Never reassigned |
| System URI | `http://clientregistry.org/hid` |

#### Damm Algorithm Check Digit

The 10th digit of every HID is a check digit computed using the
[Damm algorithm](https://en.wikipedia.org/wiki/Damm_algorithm). This provides:

- Detection of any single-digit transcription error
- Detection of any single adjacent-digit transposition (e.g. `12` ↔ `21`)
- Zero false positives (a valid number remains valid only if unchanged)

Implementing systems **must** validate the Damm check digit on every HID they receive or
transmit. The Client Registry will reject any HID that fails the check digit validation.

<div class="kh-alert">
  <strong>Important:</strong> The HID is a system-generated identifier and must never be
  derived from any personal information. It carries no embedded meaning about the patient's
  date of birth, geography, sex, or programme.
</div>

---

### Khmer Identification Code (KIDC)

| Property | Value |
|---|---|
| Issuing authority | General Department of Identification (GDI), Ministry of Interior |
| Format | 10-digit numeric string |
| Programme | National Secure Population Identification Infrastructure Phase 2 (NSPI2) |
| Eligibility | Cambodian nationals registered under NSPI2 |
| Persistence | Immutable once recorded in the Client Registry |
| System URI | `http://clientregistry.org/kidc` |

The KIDC is verified against GDI's Identity Platform Integration Service (IPIS) at the time
of registration. Once verified and linked to an HID, the KIDC becomes a permanent cross-reference.

**Not all patients have a KIDC.** Children under 15, foreign nationals, and persons not yet
enrolled in NSPI2 may be registered in the Client Registry with an HID only. The KIDC can be
added to an existing record at any future point when it becomes available.

---

### Khmer ID Card Number

| Property | Value |
|---|---|
| Issuing authority | GDI, Ministry of Interior |
| Format | Per GDI specification |
| Eligibility | Cambodian nationals aged 15 and above |
| Notes | Not applicable to foreign nationals. Distinct from KIDC. |
| System URI | `http://clientregistry.org/khmer-id-card` |

---

### Programme Identifiers

Programme identifiers link the HID to identifiers issued by specific vertical health programmes.
Multiple programme identifiers may be linked to a single HID (one per programme).

| Code | Programme | System URI |
|---|---|---|
| `#HIV` | National HIV Programme | `http://clientregistry.org/hiv-programme` |
| `#ANC` | Antenatal Care Programme | `http://clientregistry.org/anc-programme` |
| `#EPI` | Expanded Programme on Immunisation | `http://clientregistry.org/epi-programme` |
| `#TB` | National TB Programme | `http://clientregistry.org/tb-programme` |
| `#Other` | Other programme | Programme-specific URI |

Programme identifiers **must** be accompanied by an identifier type code from the
`CRIdentifierTypeVS` value set.

---

### PMRS Identifier

| Property | Value |
|---|---|
| Issuing authority | PMRS2 / Ministry of Economy and Finance |
| Purpose | Patient Management and Revenue System — used for social insurance claims processing |
| Notes | Will be phased out once KIDC is fully implemented as the national unique ID |
| System URI | `http://clientregistry.org/pmrs` |

---

### Health Equity Fund (HEF) Identifier

| Property | Value |
|---|---|
| Issuing authority | Ministry of Economy and Finance — ID Poor programme |
| Purpose | Entitlement identifier for free health services under the HEF scheme |
| Persistence | Immutable once recorded. Subject to periodic re-assessment by MoEF |
| System URI | `http://clientregistry.org/hef` |

---

### NSSF Identifier

| Property | Value |
|---|---|
| Issuing authority | National Social Security Fund (NSSF) |
| Purpose | Social security entitlement for formal sector workers |
| System URI | `http://clientregistry.org/nssf` |

---

### Identifier Lifecycle

```
Patient first presents
        │
        ▼
Does a matching record exist in the CR?
   │ YES                │ NO
   ▼                    ▼
Return existing HID    Generate new HID
        │                    │
        └─────────┬──────────┘
                  ▼
      Link programme identifier to HID
                  │
                  ▼
      Programme system stores HID as
      cross-reference key
                  │
          (patient deceased?)
                  │ YES
                  ▼
       Set deceasedDateTime
       Retire HID (never reused)
```

---

### Identifier Validation Requirements

| Identifier | Validation Rule |
|---|---|
| HID | 10 digits, Damm check digit on digit 10 passes |
| KIDC | 10 digits, format per GDI specification, verified via IPIS where connectivity permits |
| Programme ID | Must have an `identifier.type` coded from `CRIdentifierTypeVS` |
| Phone number | E.164 format preferred; must include country code (+855 for Cambodia) |

---

### Cross-Reference with Other Systems

The Client Registry does **not** replace programme-level identifiers. It provides a
cross-reference layer:

```
                        ┌─────────────────┐
                        │  GDI / IPIS     │
                        │  KIDC: 5310274819│
                        └────────┬────────┘
                                 │ links to
                        ┌────────▼────────┐
                        │  Client Registry│
                        │  HID: 4278139652│
                        └────────┬────────┘
              ┌──────────────────┼──────────────────┐
              ▼                  ▼                  ▼
    HIV: HIV-KH-00419823    ANC: ANC-PP-2234    EPI: K-00981
```

Each programme retains its own identifier internally. The Client Registry holds the cross-references.
