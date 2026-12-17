# Security Policy — OpenFlowers v0.5rc1

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**https://voxiferi.com**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

## ⚠️ CRITICAL RELEASE STATUS
OpenFlowers v0.5rc1 is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**IT MUST NOT be used for live production secret establishment.**

## Our philosophy
Cryptographic trust is built through open, thorough, worldwide scrutiny.
We actively invite cryptanalysts, TLS engineers, bank security teams, defence laboratories, and open‑source developers to carefully examine every part of this skeleton, to challenge every assumption, and to report any suspected ambiguity, logical gap, potential flaw, or specification problem.

Critical, careful feedback is not an attack — it is the whole purpose of this release.

## Public discussion
Most questions, observations, design comments, and implementation suggestions should be raised publicly as a **GitHub Issue**.
Public discussion allows the entire community to read, follow, and contribute to the audit.

## Responsible, private disclosure
If you believe you have discovered a **serious security‑relevant ambiguity or potential flaw** that should not be discussed publicly before it has been triaged, please send your report directly to:
> cloudguy@linux.com

Please include:
1. The exact version you are examining (OpenFlowers v0.5rc1)
2. A clear, reproducible description of the issue
3. Any supporting source code, mathematics, or test‑vector analysis
4. Your name, affiliation, and preferred contact method, if you wish to be credited

## Response process
1. We will acknowledge receipt of your report as quickly as possible
2. We will carefully triage, examine, and discuss the finding
3. If the finding is valid, we will work with you to understand its full implications
4. Once the issue has been understood and, where necessary, corrected, we will publicly acknowledge the contribution

## What we are NOT ready to receive
We are **not** accepting production vulnerability reports for live deployments, because this release candidate must not be deployed into live production systems at this stage.
