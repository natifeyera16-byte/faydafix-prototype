# FaydaFix — Partner Counter Companion (Prototype)

**FaydaFix** is a lightweight Flutter prototype built for the **KAMA 2026 — FaydaVerse Digital Solutions Enterprise Challenge** (*Failed checks resolved at the counter*).

## What It Solves
When a citizen's Fayda ID check fails at a bank or partner service counter, staff often lack a guided way to troubleshoot on the spot, forcing citizens to leave without a case number or clear next step. FaydaFix bridges the service counter directly with FaydaVerse's case system and 4-language call center.

## Key Prototype Features (`lib/main.dart`)
- **4-Language Support:** Amharic (አማርኛ), Afaan Oromoo, Tigrigna (ትግርኛ), and Somali (Soomaali).
- **Quick Capture:** Scan Fayda QR or enter FIN + citizen mobile number, then select the failure type.
- **60-Second First-Contact Triage:** Guided counter checklist (scanner check, alternate finger, Face/OTP fallback) to resolve issues in under 45 seconds.
- **Direct Call Center Escalation:** One-tap routing to the citizen's language queue with encrypted supporting document attachment and Ethiopian data-residency notice.
- **Unified Case ID & SMS:** Generates a single Case ID (`FDX-2026-84921`) synced across counter and call center, with an automated SMS confirmation in the citizen's chosen language.

## How to Preview
Copy the contents of `lib/main.dart` and run it directly in [DartPad](https://dartpad.dev/) (Flutter mode).

## Author
**Natnael Feyera** — Solo Founder & Technical Lead  
Application ID: `KAMA-2026-EEE1D64F`
