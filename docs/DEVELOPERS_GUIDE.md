```
# OpenFlowers v0.5rc1 — Developers’ Guide

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**https://voxiferi.com**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

## ⚠️ CRITICAL RELEASE STATUS
OpenFlowers v0.5rc1 is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**IT MUST NOT be used for live production secret establishment.**

## 1. Core Design Philosophy
The single overriding design goal for this release candidate is **scrutinisability**.

For OpenFlowers v0.5rc1:
- Readability beats raw performance
- Explicit linear control flow beats clever optimisation
- Direct traceability to the mathematical specification beats compact code
- Portability beats platform‑specific acceleration

This is deliberately different from many cryptographic libraries, where execution speed is often the primary objective. Here, the first priority is that any engineer can sit down, read every line, and trace every input directly back to the published mathematical definition.

## 2. Source‑Code Conventions
When examining, porting, or writing your own independent OpenFlowers implementation, please follow these guiding conventions:

1. **Every function must contain comments mapping it directly back to the formal mathematical specification.**
2. **Use descriptive variable names, not cryptic single‑letter temporary variables, wherever possible.**
3. **Avoid deeply nested control flow, complex indirect function calls, and clever compiler‑specific tricks within your primary reference implementation.**
4. **Any aggressive optimisations, hand‑written assembly, or platform‑specific acceleration must live in completely separate, clearly labelled files, and must never replace the primary scrutinisable reference.**
5. **The fixed reserved domain‑separation label must never be altered, shortened, or replaced.**

## 3. The API Contract
The public API is deliberately kept simple and unambiguous:

```c
int of_compute_bound_secret(
    const uint8_t *e_classical,
    const uint8_t *e_pqc,
    const uint8_t *transcript,
    size_t        t_len,
    uint8_t       *out
);
```

Inputs:

- `e_classical`: the classical shared secret
- `e_pqc`: the post‑quantum KEM shared secret
- `transcript`: the canonical TLS 1.3 handshake transcript
- `t_len`: the byte length of the transcript
- `out`: the destination buffer for the final bound secret

Return value:

- `0`: success
- Non‑zero: input validation failure

This API contract is intended to remain stable throughout the community audit phase. If you believe the API should be changed, please raise your reasoning publicly as a GitHub issue so that the entire community can examine and discuss the proposed change.

## 4. Independent Re‑Implementation

Independent re‑implementation is the most powerful cryptographic audit mechanism available.

You are actively encouraged to write your own completely separate OpenFlowers implementation from scratch, in whatever suitable language you choose, without simply copying the provided skeleton.

When the official full test vectors are published, your independent implementation must produce exactly the same output as every other compliant implementation. Any divergence must be investigated immediately, because it indicates a specification ambiguity, a misunderstanding, or an implementation error.

## 5. Relationship to Flowers KEX‑AM(V)

It is essential to understand the clear separation between the two variants:

**OpenFlowers**

- Standalone, MIT‑licensed, openly scrutinisable skeleton
- Zero dependency on AM(V), CDA, PBG, Chasm, Redoubt, or LAC
- Designed for worldwide audit, independent re‑implementation, and offline parallel testing

**Flowers KEX‑AM(V)**

- Fully hardened, commercially supported production variant
- Includes mandatory pre‑handshake manifold validation, continuous cryptographic‑stack drift monitoring, and full Redoubt / LAC manifold governance
- Designed for critical‑infrastructure, banking, defence, and long‑lived industrial estates

Both variants share the same core mathematical binding definition, but they have very different deployment preconditions.

## 6. Build‑System Principles

The official reference skeleton deliberately avoids complex build infrastructure such as CMake, Meson, or Ninja.

The provided portable build uses standard POSIX shell and standard C99 compiler flags:

```
CC="${CC:-gcc}"
CFLAGS="${CFLAGS:‑Wall -Wextra -Wpedantic -std=c99 -O2}"
```

The strict warning flags are intentional. Every possible compiler warning should be visible to the engineer building the code, rather than being silently suppressed.

## 7. What We Are NOT Ready For

At v0.5rc1, we are not accepting pull requests that attempt to replace or “fix” the placeholder cryptographic implementation.

At this stage, the skeleton is deliberately incomplete so that the worldwide community can first examine, challenge, and agree upon the boundaries, API, domain label, and mathematical definition.

Once the community audit phase has progressed sufficiently, we will make an official announcement when we are ready to receive implementation contributions.
