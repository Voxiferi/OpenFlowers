# OpenFlowers v0.5rc1

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**[https://voxiferi.com](https://voxiferi.com)**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

---

## IMPORTANT RELEASE STATUS — READ THIS FIRST

This is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**OpenFlowers v0.5rc1 MUST NOT be used for live production secret establishment.**

This is not a finished, fully validated cryptographic module ready to protect real‑world traffic. It is the clean, scrutinisable skeleton, specification, API, domain‑separation label, documentation foundation, and test‑vector framework, released so that the worldwide cryptographic, TLS, open‑source, banking, defence, and critical‑infrastructure engineering communities can read it, trace it, examine it, criticise it, fork it, port it, and build their own completely independent implementations from the published definition.

The reference implementation contained within this release candidate is currently a placeholder. It defines the API, the inputs, the reserved domain‑separation label, and the documentation, but it does not yet contain the complete final hash‑binding calculation. This is entirely deliberate. We are putting the skeleton out first, so that sceptical engineers can inspect the boundaries, the definitions, and the intent, long before any finished cryptographic calculation is ever claimed to be correct.

## What OpenFlowers actually is

OpenFlowers is a standalone, non‑AM(V)‑dependent, dual‑pillar hybrid post‑quantum binding layer designed to sit alongside established TLS 1.3, X25519, and ML‑KEM‑768.

Its core mathematical definition is:

\(F = H(L_F \parallel E_{\text{classical}} \parallel E_{\text{PQC}} \parallel T)\)

Where:

- \(L_F\) is the fixed, reserved OpenFlowers domain‑separation label
- \(E_{\text{classical}}\) is the classical shared secret, for example X25519 / ECDH
- \(E_{\text{PQC}}\) is the post‑quantum KEM shared secret, for example ML‑KEM‑768
- T is the exact, unmodified, canonical TLS 1.3 handshake transcript
- F is the final dual‑pillar bound secret

The most important security property is genuine dual‑pillar protection. For an adversary to recover the final bound secret F, they would need to successfully compromise **both** the classical pillar **and** the post‑quantum pillar. Breaking only one pillar is insufficient. This is the fundamental difference between a true hybrid construction and simply deploying two separate algorithms independently.

OpenFlowers does not attempt to replace the existing TLS handshake. It does not attempt to replace X25519. It does not attempt to replace ML‑KEM‑768. It does not invent a completely new handshake protocol. It adds an additional, independent final binding layer that takes the secrets already negotiated by the established TLS machinery and combines them, together with the canonical transcript, into a new bound value.

This is an extremely important design decision, and it was taken specifically for sceptical engineers. Many engineers are naturally very wary of any new cryptographic project that claims to replace everything that has already been audited and deployed. OpenFlowers deliberately avoids that. It sits on top of the existing, well‑understood, well‑established TLS 1.3 negotiation, rather than trying to reinvent it.

## What OpenFlowers is NOT

It is just as important to be very clear about what OpenFlowers is not. This is one of the most frequently asked questions that we expect from engineers, auditors, and procurement teams.

OpenFlowers is **not** a replacement for X25519. X25519 remains an extremely fast, extremely well‑audited, extremely widely deployed elliptic‑curve key exchange. It has decades of real‑world scrutiny behind it, and it continues to be the workhorse of modern TLS. OpenFlowers does not ask anyone to stop using X25519. Instead, it takes the X25519 shared secret as one of its two essential input pillars.

OpenFlowers is **not** a replacement for ML‑KEM‑768. ML‑KEM‑768 is the NIST‑standardised post‑quantum KEM, selected after an enormous global multi‑year standardisation competition. It is the primary recommended path for post‑quantum migration across government, defence, financial, and critical‑infrastructure estates. OpenFlowers does not seek to compete with ML‑KEM‑768, nor does it seek to persuade organisations to abandon it. Instead, it takes the ML‑KEM‑768 shared secret as the second essential input pillar.

OpenFlowers is **not** a replacement for TLS 1.3. The TLS 1.3 handshake, cipher‑suite negotiation, transcript construction, and session‑establishment machinery remain completely unchanged. OpenFlowers must only receive the exact canonical TLS transcript. It must never alter, reorder, or reinterpret the handshake. Any implementation that modifies the underlying TLS handshake is not a valid OpenFlowers implementation.

OpenFlowers is **not** a complete standalone handshake protocol. It has no network logic, no packet framing, no handshake state machine, no certificate validation, and no cipher‑suite negotiation of its own. All of that remains the responsibility of the underlying TLS stack.

OpenFlowers is **not** Flowers KEX‑AM(V). Flowers KEX‑AM(V) is the fully hardened, commercially supported production variant, which includes mandatory pre‑handshake AM(V) manifold validation, continuous CDA drift monitoring, PBG trust‑pressure adjustment, Chasm‑based trust‑expansion throttling, and Visor boundary enforcement. OpenFlowers has zero dependency on AM(V), CDA, PBG, Chasm, Redoubt, or LAC. It is deliberately lightweight, standalone, and immediately integrable into existing TLS stacks today.

## Why dual‑pillar hybrid protection matters

The world is currently facing a very serious harvest‑now‑decrypt‑later exposure problem.

Today, many organisations transmit sensitive data over TLS using classical key exchanges such as X25519. An adversary can record that encrypted traffic now, store it, and then, once a sufficiently powerful fault‑tolerant quantum computer becomes available, decrypt it many years in the future. This is called harvest‑now‑decrypt‑later, and it is one of the primary drivers of the enormous global post‑quantum migration programme now underway across governments, defence establishments, banks, telecommunications companies, energy operators, railway operators, and industrial control organisations.

The obvious response is to deploy post‑quantum KEMs such as ML‑KEM‑768. But migration is not simple. There are millions, possibly billions, of existing systems, libraries, embedded devices, industrial controllers, and long‑lived infrastructure components that cannot be replaced overnight. Many organisations are forced to run hybrid environments for many years, where classical and post‑quantum mechanisms exist side by side.

A poorly designed hybrid deployment simply runs both mechanisms independently. If an adversary can break one of them, they may still be able to recover the session secret. A genuine dual‑pillar hybrid construction, by contrast, ensures that both pillars must be compromised. This is the security property that OpenFlowers is designed to deliver.

## The transcript‑binding requirement

The canonical TLS transcript T is an absolutely essential part of the construction, and it must never be omitted, shortened, or modified.

Transcript binding prevents a whole family of man‑in‑the‑middle, downgrade, and re‑association attacks. It ensures that the bound secret is cryptographically tied to the exact handshake that actually occurred. An attacker cannot take the shared secrets from one handshake and reuse them in a different handshake, with different cipher suites, different certificates, or different negotiated parameters.

This is why the documentation repeatedly emphasises that T must be the exact, unmodified canonical TLS 1.3 handshake transcript. Any implementation that replaces the real transcript with a simplified, truncated, or locally invented transcript is not compliant, and it will lose a very large part of the intended security property.

## The reserved domain‑separation label

The fixed OpenFlowers domain‑separation label \(L_F\) is explicitly reserved.

Cryptographic collision and cross‑protocol contamination are very real dangers. If two different cryptographic derivation functions accidentally use the same input material without a clear, unique domain separator, it can sometimes create unexpected and dangerous attack surfaces.

By defining a fixed, visible, documented, reserved domain‑separation label, OpenFlowers ensures that its binding calculation is clearly distinguished from every other TLS derivation function. No other standard or proprietary TLS derivation should use this exact reserved label. This deliberate separation is an important part of the design.

## Distro independence

The OpenFlowers v0.5rc1 source tree is deliberately written for pure POSIX userspace.

It builds cleanly, without distribution‑specific patches, on Red Hat / RHEL, Rocky, Arch, Ubuntu, and Debian. There are no hard‑coded distribution paths, no vendor‑locked build systems, no kernel‑version‑dependent syscalls, and no non‑standard library dependencies.

This distro independence is very important for real‑world adoption. Many organisations run a heterogeneous Linux estate. Some systems are modern cloud servers. Some are long‑lived industrial controllers. Some are embedded gateways. Some are developer workstations running Arch. A cryptographic reference that only builds on one particular distribution would be of very limited use to the broader community.

The build script uses standard POSIX shell and standard C99 compiler flags:

```
CC="${CC:-gcc}"
CFLAGS="${CFLAGS:‑Wall -Wextra -Wpedantic -std=c99 -O2}"
```

The compiler flags are deliberately strict: `-Wall`, `-Wextra`, and `-Wpedantic` are all enabled. This is to encourage any engineer building the code to see every possible warning, rather than silently hiding them.

## Scrutinisability as the primary design goal

For this release candidate, scrutinisability beats raw performance.

The reference source is written to be easy for a human being to read, trace, and understand. Variable names are descriptive. Control flow is linear. There are no clever, compact, obfuscated tricks. Aggressive optimisations, hand‑written assembly, and compiler‑specific acceleration are deliberately excluded from the primary reference implementation.

This is almost the opposite of the way many cryptographic libraries are often written. Many crypto libraries prioritise speed above everything else, and they can become extremely difficult for a non‑specialist engineer to follow. OpenFlowers takes the opposite approach. The first priority is that an engineer can sit down, read the code, and trace every single input back to the published specification.

Independent re‑implementation is the most powerful form of cryptographic audit. If ten different teams, from ten different backgrounds, can read the specification and then write ten completely separate implementations that all produce exactly the same output against the official test vectors, that gives far greater confidence than any single internal review.

## The conservative, phased adoption path

The documentation strongly recommends a very cautious, phased adoption path for any organisation considering OpenFlowers.

### Phase One: Audit

In phase one, the organisation simply reads the specification, reads the source, traces every definition, and studies the API. Engineers should ask every possible sceptical question. They should look for ambiguities, missing definitions, unclear wording, and logical gaps. They should raise issues, send feedback, and challenge every assumption.

### Phase Two: Independent re‑implementation

In phase two, the organisation writes its own completely separate implementation from the published specification, without simply copying the provided reference code. This is the most important audit step. If an engineer can independently interpret the mathematics and produce a correct implementation, that demonstrates that the specification is clear and unambiguous.

### Phase Three: Offline parallel calculation

In phase three, the organisation runs its independent OpenFlowers implementation in parallel with its existing standard TLS derivation. The OpenFlowers bound secret is calculated, logged, compared, and verified, but it is **not** yet used as the actual active session material. This parallel‑running period should continue for as long as the engineering team considers necessary.

### Phase Four: Controlled pilot

Only after a sustained, successful parallel‑running period should an organisation even begin to consider a controlled pilot deployment. Even then, it should be limited to non‑critical systems, and it should be closely monitored.

### Phase Five: Wider deployment

Wider deployment across production, banking, defence, or critical‑infrastructure systems should only be considered after extensive independent scrutiny, multiple independent re‑implementations, sustained parallel testing, and full community review.

## The difference between OpenFlowers and Flowers KEX‑AM(V)

It is very important to keep these two variants completely separate.

OpenFlowers is the standalone, MIT‑licensed, openly scrutinisable skeleton. It is designed for worldwide audit, independent re‑implementation, and offline parallel testing. It has no AM(V), CDA, PBG, Chasm, Redoubt, or LAC dependency.

Flowers KEX‑AM(V) is the fully hardened, commercially supported production variant. It includes mandatory pre‑handshake manifold validation, continuous cryptographic‑stack drift monitoring, and full Redoubt / LAC manifold governance. It is designed for critical‑infrastructure, banking, defence, and long‑lived industrial estates.

Both variants share the same core mathematical binding definition, but they have very different deployment preconditions.

## Licensing

OpenFlowers v0.5rc1 is released under the MIT Licence.

The MIT Licence was chosen specifically because it is permissive, widely understood, and it removes every possible barrier to inspection, forking, porting, and independent re‑implementation.

Many proprietary TLS stacks, closed‑source embedded systems, commercial cryptographic products, and high‑security environments cannot safely touch GPL‑licensed code, because of concerns about copyleft contamination. MIT avoids that friction entirely.

The licence text also includes the critical pre‑release warning, reminding every user that this release candidate is for audit and parallel testing only, and must not be used for live production secret establishment.

## How to build

OpenFlowers v0.5rc1 can be built using the provided portable self‑generating `install.sh` script.

From the command line:

```
sh install.sh
```

This will create a clean build directory, write out the complete source tree, documentation, licence file, and test‑vector placeholder, and then invoke the compiler to build the test harness executable.

The build process uses standard, widely available POSIX shell and standard C99. It does not require any special build tools, meson, cmake, ninja, or distribution‑specific packaging systems. This is deliberate. We wanted any engineer, on any standard Linux system, to be able to generate and inspect the complete source tree without installing complex build infrastructure first.

Once the build completes, the test harness executable can be run:

```
./test_openflowers
```

At this v0.5rc1 stage, the test harness does not yet perform real cryptographic binding. Its primary purpose is simply to confirm that the source compiles cleanly, and to print the critical release‑status warning so that every engineer who runs it sees the non‑negotiable restriction: this is for audit, re‑implementation, and offline parallel testing only.

## Test vectors and independent verification

The test‑vector file bundled within this release is currently a placeholder. The full, complete, independently reviewed official test vectors will be finalised once the worldwide community has had sufficient time to examine the skeleton, the API, the domain label, and the mathematical definition.

Test vectors are one of the most important parts of any cryptographic specification. They are the shared, objective reference point that allows completely separate engineering teams, working in completely different languages, on completely different operating systems, to confirm that their interpretation of the specification produces exactly the same output as every other team’s interpretation.

When the full test vectors are published, an engineer should be able to take the mathematical definition:

\(F = H(L_F \parallel E_{\text{classical}} \parallel E_{\text{PQC}} \parallel T)\)
implement it from scratch in C, Rust, Go, Python, or any other suitable language, feed in the published test inputs, and verify that the output exactly matches the published expected value.

If two independent implementations produce different outputs for the same published test vector, that is not a minor bug. That is a specification ambiguity, an implementation error, or a misunderstanding that must be resolved before any real‑world deployment can ever be considered. This is why we are taking the time to release the skeleton first, rather than rushing out supposedly “finished” test vectors before the community has had the chance to examine the boundaries of the design.

## Common misunderstandings we expect to see

There are several misunderstandings that we fully expect sceptical engineers to raise, and we want to address them openly within this README.

The first common misunderstanding is: *“Is OpenFlowers a replacement for ML‑KEM‑768?”* The answer is clearly no. ML‑KEM‑768 remains the primary NIST‑standardised post‑quantum KEM. OpenFlowers takes the ML‑KEM‑768 shared secret as one of its two input pillars. It is an additional binding layer, not a competitor.

The second common misunderstanding is: *“Does OpenFlowers modify the TLS 1.3 handshake?”* The answer is no. The underlying TLS handshake, cipher‑suite negotiation, certificate validation, and transcript construction must remain completely unchanged. OpenFlowers only receives the final canonical transcript as one of its inputs. It must never alter, reorder, or reinterpret the handshake itself.

The third common misunderstanding is: *“Does OpenFlowers remove the need for secure random‑number generation, constant‑time code, memory locking, or all the other standard cryptographic hardening disciplines?”* Absolutely not. OpenFlowers is one small component within a much larger secure TLS stack. All of the normal, well‑established security hardening rules still apply. OpenFlowers does not magically fix every other vulnerability in the surrounding software stack.

The fourth common misunderstanding is: *“Can I deploy OpenFlowers tomorrow across my entire production estate?”* No, not in this v0.5rc1 release. This release candidate is for audit, re‑implementation, and offline parallel testing only.

## How to contribute feedback

Feedback, criticism, questions, and challenge are extremely welcome. In fact, they are the whole reason for releasing this skeleton publicly.

There are several ways an engineer can provide feedback:

First, they can raise a GitHub issue. This is the primary public discussion channel, and it allows the entire community to see the question, the challenge, and the response. Public, traceable discussion is one of the most powerful ways to build collective confidence in a cryptographic design.

Second, they can fork the repository and publish their own completely independent implementation. If an engineer writes their own version of OpenFlowers from the specification, and publishes it, that is an enormous contribution to the worldwide audit process.

Third, they can send private, responsible‑disclosure feedback if they believe they have discovered a serious security‑relevant ambiguity or potential flaw. We maintain a responsible‑disclosure channel so that critical potential issues can be discussed carefully before public disclosure.

We want to be absolutely clear: we do not view critical feedback as an attack. We view it as the most valuable part of the entire audit process. Every sceptical question, every challenge, every careful examination makes the design stronger.

## The long‑term vision

The long‑term vision for OpenFlowers is to become a widely scrutinisable, independently re‑implementable dual‑pillar hybrid binding layer that organisations can choose to deploy alongside established TLS 1.3, X25519, and ML‑KEM‑768.

For many organisations, the path to full post‑quantum readiness will be long, complex, and multi‑year. They cannot simply switch everything overnight. They will be running mixed environments, where classical and post‑quantum cryptographic mechanisms exist side by side, for a very long time.

A genuine dual‑pillar binding, where both cryptographic pillars must be compromised to recover the final bound secret, provides a much stronger security property than simply running two separate algorithms in parallel. That is the specific gap that OpenFlowers is intended to fill.

## Final closing statement

OpenFlowers v0.5rc1 is not the finished cryptographic product. It is the beginning of the public audit journey.

We are putting the skeleton, the API, the reserved domain‑separation label, the mathematical definition, the documentation, and the build foundation out into the world now, so that sceptical engineers everywhere can read it, trace it, criticise it, fork it, port it, and build their own independent implementations.

Cryptographic trust is not built by claiming something is secure. It is built by allowing the whole world to examine it, challenge it, and verify it for themselves.

---

*For Christopher, William and Kate, without whom....*
