# OpenFlowers v0.5rc1 — User Manual

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**https://voxiferi.com**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

## ⚠️ CRITICAL RELEASE STATUS
OpenFlowers v0.5rc1 is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**IT MUST NOT be used for live production secret establishment.**

## 1. Introduction
OpenFlowers is a standalone, non‑AM(V)‑dependent, dual‑pillar hybrid post‑quantum binding layer.

Its core mathematical definition is:

$$F = H(L_F \parallel E_{\text{classical}} \parallel E_{\text{PQC}} \parallel T)$$

Where:
- $L_F$ = fixed, reserved OpenFlowers domain‑separation label
- $E_{\text{classical}}$ = classical shared secret (for example, X25519 / ECDH)
- $E_{\text{PQC}}$ = post‑quantum KEM shared secret (for example, ML‑KEM‑768)
- $T$ = exact, unmodified, canonical TLS 1.3 handshake transcript
- $F$ = final dual‑pillar bound secret

The fundamental security property is genuine dual‑pillar protection: an adversary must successfully compromise **both** the classical pillar **and** the post‑quantum pillar to recover $F$. Breaking only one pillar is insufficient.

## 2. What OpenFlowers is, and what it is NOT
### ✅ What OpenFlowers IS
- An additional, independent final binding layer
- Designed to sit alongside established TLS 1.3, X25519, and ML‑KEM‑768
- Deliberately distro‑independent, built for standard POSIX Linux
- Released for worldwide audit, independent re‑implementation, and offline parallel testing

### ❌ What OpenFlowers IS NOT
- NOT a replacement for X25519
- NOT a replacement for ML‑KEM‑768
- NOT a replacement for TLS 1.3
- NOT a complete standalone handshake protocol
- NOT Flowers KEX‑AM(V)
- NOT ready for live production secret establishment in v0.5rc1

## 3. TLS Integration Rules
These rules are non‑negotiable for a compliant OpenFlowers implementation:

1. **The underlying TLS 1.3 handshake must remain completely unchanged.**
   OpenFlowers must never alter, reorder, truncate, or reinterpret the TLS handshake, cipher‑suite negotiation, certificate validation, or framing.

2. **The transcript $T$ must be the exact canonical TLS 1.3 handshake transcript.**
   You must not substitute a simplified, shortened, locally invented, or modified transcript. Transcript binding is one of the most important security properties.

3. **OpenFlowers receives its inputs from the already‑negotiated TLS secrets.**
   It does not negotiate keys, exchange packets, or validate certificates itself. All of that remains the responsibility of the host TLS stack.

## 4. The Reserved Domain‑Separation Label
The fixed OpenFlowers domain‑separation label $L_F$ is explicitly reserved.
It exists to prevent cryptographic cross‑protocol contamination and accidental collision with any other TLS derivation function.

No other standard, proprietary, or internal TLS derivation should use this exact reserved label.

## 5. Recommended Conservative, Phased Adoption Path
We strongly recommend that every organisation follows this very cautious path:

### Phase 1 — Audit
Read the specification, read the source, trace every definition, and examine the API. Raise every sceptical question you can. Look for ambiguities, unclear wording, and logical gaps.

### Phase 2 — Independent Re‑Implementation
Write your own completely separate implementation from the published specification. Do not simply copy the provided reference skeleton. Independent re‑implementation is the most powerful cryptographic audit available.

### Phase 3 — Offline Parallel Calculation
Run your independent OpenFlowers implementation **in parallel** with your existing standard TLS derivation.
Calculate, log, compare, and verify the bound secret, but **do NOT use it as the actual active session material**. This parallel‑running period should continue for as long as your engineering team considers necessary.

### Phase 4 — Controlled Pilot
Only after a sustained, successful parallel‑running period should you even begin to consider a controlled pilot, limited entirely to non‑critical systems, with close monitoring.

### Phase 5 — Wider Deployment
Wider deployment across production, banking, defence, or critical‑infrastructure systems should only ever be considered after extensive independent scrutiny, multiple independent re‑implementations, sustained parallel testing, and full community review.

## 6. Distribution Independence
The OpenFlowers reference skeleton is written for pure POSIX userspace.
It is designed to build cleanly, without distribution‑specific patches, on:
- Red Hat / RHEL
- Rocky Linux
- Arch Linux
- Ubuntu
- Debian

There are no hard‑coded distribution paths, vendor‑locked build systems, kernel‑version‑dependent syscalls, or non‑standard library dependencies.

## 7. Normal Cryptographic Hardening Still Applies
OpenFlowers does **not** remove or replace any of the standard, well‑established cryptographic hardening disciplines.
Secure random‑number generation, constant‑time code, memory locking, side‑channel mitigation, supply‑chain security, and careful TLS stack implementation remain absolutely essential.

OpenFlowers is just one small component within a much larger secure TLS stack.
