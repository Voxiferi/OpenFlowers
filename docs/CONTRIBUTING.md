# Contributing to OpenFlowers v0.5rc1

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**https://voxiferi.com**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

## ⚠️ CRITICAL RELEASE STATUS
OpenFlowers v0.5rc1 is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**IT MUST NOT be used for live production secret establishment.**

## The most valuable contribution you can make
The single most powerful contribution to OpenFlowers is **independent re‑implementation**.

If you read the mathematical specification, the API, the domain‑separation label, and the documentation, and then write your own completely separate implementation from scratch — in C, Rust, Go, Python, or any other suitable language — you are performing the highest‑value cryptographic audit possible. Publishing your independent implementation, and comparing it against the official test vectors once available, is enormously helpful to the whole community.

## Ways to contribute

### 1. Raise a GitHub Issue
This is the primary public channel for:
- Questions about the specification
- Observations about wording or ambiguity in the documentation
- Suggestions to improve scrutinisability
- Discussion about the API design
- General engineering feedback

### 2. Fork and experiment
You are very welcome to fork this repository, experiment, port the skeleton, write your own independent binding implementation, and publish your findings.
Because OpenFlowers is released under the MIT Licence, you have full permission to inspect, fork, modify, port, and redistribute your own work.

### 3. Send responsible security feedback
If you believe you have found a serious security‑relevant ambiguity or potential flaw, please follow the process described in **SECURITY.md**.

## What we are not ready to merge yet
At v0.5rc1, we are **not** accepting pull requests that attempt to replace or “fix” the placeholder cryptographic implementation.
At this stage, the skeleton is deliberately incomplete so that the worldwide community can first examine, challenge, and agree upon the boundaries, API, domain label, and mathematical definition.
Once the community audit phase has progressed, we will announce when we are ready to receive implementation contributions.

## Be sceptical, be respectful
We actively encourage healthy, rigorous scepticism.
Challenge the design. Ask difficult questions. Look for ambiguities.
Please keep all public discussion respectful, constructive, and focused on improving the specification and documentation for the whole engineering community.
