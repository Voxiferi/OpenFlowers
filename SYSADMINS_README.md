# OpenFlowers v0.5rc1 — Comprehensive User Guide

```
# OpenFlowers v0.5rc1 — Comprehensive User Guide

**Copyright © 2026 Voxiferi Inc — Dick Morrell**
**https://voxiferi.com**
**Email: cloudguy@linux.com**
**MIT Licence**

*For Christopher, William and Kate, without whom....*

## ⚠️ CRITICAL RELEASE STATUS
OpenFlowers v0.5rc1 is a **release candidate for cryptographic audit, independent re‑implementation, and offline parallel testing ONLY**.

**IT MUST NOT be used for live production secret establishment.**

## 0. Preface — To the Sceptical Sysadmin
If you are reading this, there is a very good chance that your natural reaction is:
> *“Right, let’s tear this thing apart.”*

That is **exactly what we want**.

We do not expect blind trust. We expect you to read every single line, trace every definition, challenge every assumption, test every build, check every compiler warning, look for every ambiguity, and try to find every possible way this could be wrong. This entire release has been built specifically to survive exactly that kind of examination.

This guide will hold your hand through every single step, from cloning the repository, to inspecting every source file, to running the build, to reading the compiler output, to understanding exactly what this skeleton is, and exactly what it is not. No step is skipped, no assumption is made, and no detail is hidden.

## 1. Before you download anything — your starting assumptions
Before you even touch the repository, here are the non‑negotiable ground rules:

1. **Nothing in this release is intended to be trusted blindly.**
2. **The reference implementation is a placeholder skeleton. It is not a finished cryptographic module.**
3. **Your job is to audit, question, criticise, fork, and independently re‑implement.**
4. **Under no circumstances should you connect this to live production traffic.**

If you are hoping to download this and immediately drop it into a live TLS stack, stop reading now. This is not that release.

## 2. Step One: Cloning the GitHub repository
The official public repository is hosted on GitHub.

From your Linux command line:
```sh
git clone https://github.com/[your‑repository‑name]/openflowers.git
cd openflowers
```

### What you should immediately check

The very first thing you should do is list every single file:

```
ls -la
```

You should expect to see:

- `README.md`
- `SECURITY.md`
- `CONTRIBUTING.md`
- `MANUAL.md`
- `DEVELOPERS_GUIDE.md`
- `LICENSE.txt`
- `install.sh`
- `src/` directory
- `docs/` directory
- `test‑vectors/` directory

If any of these files are missing, or if there are unexpected binary files, compiled executables, or pre‑built objects already present, **stop**. This is not the clean skeleton release. The official release contains only plain‑text source, documentation, and the self‑generating installer script. There are no pre‑compiled binaries provided.

This is extremely deliberate. We do not want you to run an opaque binary that someone else has built. We want **you** to build it yourself, in front of your own eyes.

## 3. Step Two: Reading the installer script before you execute it

This is the most important rule for any sceptical sysadmin:

> 
> **Never run a shell script before you have read it completely.**

Before you run:

```
sh install.sh
```

You must first read the entire script:

```
cat install.sh
```

You should trace through every single `cat > ...` block. You should verify exactly what files the script is going to write onto your system. You should verify that it creates only the clean build directory, writes only the documented source, header, documentation, licence, and test‑vector placeholder files, and then invokes the compiler.

You should confirm that the script does **not**:

- Download anything from the internet
- Modify any system‑wide directories
- Install anything into `/usr`, `/etc`, or `/lib`
- Create any hidden files
- Execute any pre‑compiled binaries
- Open any network sockets
- Write anything outside of its own dedicated build directory

If you read the script and find anything that looks like it is doing any of those things, you have found a problem, and you should raise it immediately as a GitHub issue.

## 4. Step Three: Executing the installer script

Once you have read the entire script and satisfied yourself that it only creates its own clean build directory, you may run it:

```
sh install.sh
```

The script will create:

```
openflowers‑0.5rc1‑build/
```

Inside that build directory, it will write out:

```
openflowers‑0.5rc1‑build/src/openflowers.h
openflowers‑0.5rc1‑build/src/openflowers.c
openflowers‑0.5rc1‑build/src/test_openflowers.c
openflowers‑0.5rc1‑build/docs/README.md
openflowers‑0.5rc1‑build/docs/MANUAL.md
openflowers‑0.5rc1‑build/docs/DEVELOPERS_GUIDE.md
openflowers‑0.5rc1‑build/LICENSE.txt
openflowers‑0.5rc1‑build/test‑vectors/of‑test‑vectors‑v0.5rc1.txt
```

## 5. Step Four: Examining the build flags

The build uses these exact compiler flags:

```
CC="${CC:-gcc}"
CFLAGS="${CFLAGS:‑Wall -Wextra -Wpedantic -std=c99 -O2}"
```

Let us break every single flag down, one by one:

### `-Wall`

This enables almost all common compiler warnings. The compiler must tell you about every possible questionable construction inside the source.

### `-Wextra`

This enables an additional set of useful warnings that `-Wall` does not cover.

### `-Wpedantic`

This enforces strict ISO C compliance. It rejects any non‑standard compiler extensions. This is absolutely critical for distro independence.

### `-std=c99`

This selects the C99 standard. This is a well‑defined, widely supported, portable standard, not a vendor‑specific extension.

### `-O2`

This is a moderate optimisation level. Aggressive `-O3` optimisations are deliberately avoided in this reference build, because they can sometimes introduce very subtle, hard‑to‑trace compiler‑specific behaviour.

You should run the build yourself, and read every single warning produced by the compiler. If you see any warning that you do not understand, that is a valid thing to raise as an issue.

## 6. Step Five: Inspecting the header file — `openflowers.h`

Open the header file:

```
cat src/openflowers.h
```

You should verify:

- It includes only standard headers: `<stddef.h>` and `<stdint.h>`
- It defines fixed, well‑named constants for all buffer lengths
- It declares the public function signature clearly
- It contains no global mutable variables
- It contains no hidden internal definitions

This header file defines the entire public API contract. There are no secret, private, or undocumented entry points exposed to the user.

## 7. Step Six: Inspecting the implementation file — `openflowers.c`

Open the implementation:

```
cat src/openflowers.c
```

You should trace through every single line:

1. The fixed domain‑separation label is written out explicitly as an array of characters. You can read it directly.
2. The function first performs basic NULL‑pointer input validation.
3. At this v0.5rc1 stage, the implementation deliberately zeroes the output buffer.
4. There are no calls to external libraries, no file I/O, no network calls, no system calls, and no memory‑scraping logic anywhere.

This is the part that will probably make you stop and think:

> 
> *“Wait, this does not actually perform the hash binding yet.”*

You are completely correct. That is entirely deliberate.

We are releasing the skeleton, the API, the domain label, and the documentation **before** the finished cryptographic binding calculation is inserted. This is so that the entire community can audit the boundaries, definitions, and intent first.

## 8. Step Seven: Inspecting the test harness — `test_openflowers.c`

Open the test harness:

```
cat src/test_openflowers.c
```

You will see that it does only one thing: it prints copyright, attribution, and the critical release‑status warning to stdout.

It does **not**:

- Perform any cryptographic calculation
- Read any secret material
- Connect to any network
- Load any external dynamic libraries
- Write anything to disk

Its only real purpose at this stage is to confirm that the source compiles cleanly, and to remind every engineer who runs it that this is for audit only.

## 9. Step Eight: Running the compiled test harness

Once the build has completed, run the executable:

```
./test_openflowers
```

You should see the full release‑status warning printed clearly on your screen.

This is your final, visible reminder:

> 
> **RELEASE CANDIDATE FOR AUDIT, RE‑IMPLEMENTATION AND PARALLEL TESTING ONLY. MUST NOT BE USED FOR LIVE PRODUCTION SECRET ESTABLISHMENT.**

## 10. Step Nine: Checking for distro independence

If you are a sceptical Linux sysadmin, you will naturally want to test this on multiple distributions.

You should try building it on:

- Red Hat / RHEL
- Rocky Linux
- Arch Linux
- Ubuntu
- Debian

You should confirm that it builds cleanly on every one of them, without any distribution‑specific patches.

If it fails to build on any standard POSIX Linux distribution, that is a genuine issue that should be raised publicly.

## 11. Step Ten: Reading every single Markdown document

You should read every one of these documents from start to finish:

- `README.md`
- `SECURITY.md`
- `CONTRIBUTING.md`
- `MANUAL.md`
- `DEVELOPERS_GUIDE.md`

You should look for:

- Ambiguous wording
- Contradictions between documents
- Unstated assumptions
- Places where the documentation says one thing, but the source appears to say another

If you find any ambiguity, that is not a failure on your part. That is exactly the kind of feedback we need. Raise it as a GitHub issue.

## 12. Step Eleven: What you should do next — independent re‑implementation

The most powerful audit you can perform is not simply reading our skeleton.

It is writing your own completely separate implementation from the published mathematical definition:
$$F = H(L_F \parallel E_{\text{classical}} \parallel E_{\text{PQC}} \parallel T)$$

You can write it in C, Rust, Go, Python, or any other suitable language. You should not copy our placeholder skeleton. You should interpret the specification yourself, and build it from scratch.

When the official full test vectors are published, your independent implementation must produce exactly the same output as every other compliant implementation.

## 13. Step Twelve: What you must NOT do

There are several things you absolutely must not do at this v0.5rc1 stage:

1. **You must NOT deploy this into live production.**
2. **You must NOT take the placeholder implementation and attempt to “fix” it, and then claim you have a finished production module.**
3. **You must NOT modify the reserved domain‑separation label.**
4. **You must NOT truncate, shorten, or locally invent your own TLS transcript $T$.**
5. **You must NOT treat OpenFlowers as a replacement for X25519, ML‑KEM‑768, or TLS 1.3.**

## 14. Step Thirteen: How to report your findings

If you find something that looks wrong, ambiguous, or potentially problematic:

- **Most observations, questions, and criticisms should be raised publicly as a GitHub Issue.** Public discussion allows the entire community to follow the audit.
- **Only if you believe you have found a serious security‑relevant ambiguity should you use the private responsible‑disclosure channel.**

We welcome every single sceptical question, every challenge, and every critical observation. That is the whole point of releasing this publicly.

## 15. Final note to the sceptical sysadmin

Your job is to try to tear this apart.
Our job is to provide something robust enough to survive exactly that examination.

Cryptographic trust is not built by saying:

> 
> *“Trust us.”*

It is built by saying:

> 
> *“Read it, build it, test it, criticise it, and re‑implement it yourself.”*

```

```
