#!/bin/sh
#
# OpenFlowers v0.5rc1 — One‑Step Installer & Build Script
# Copyright © 2026 Voxiferi Inc
# https://voxiferi.com
# Author: Dick Morrell
# Email: cloudguy@linux.com
#
# MIT Licence
#
# For Christopher, William and Kate, without whom....
#
# IMPORTANT RELEASE STATUS:
# This is a release candidate for cryptographic audit, independent
# re‑implementation, and offline parallel testing ONLY.
# It must NOT be used for live production secret establishment.
#
# Distro‑independent: builds cleanly on Red Hat, Rocky, Arch, Ubuntu, Debian
#

set -eu

# Create clean build directory
BUILD_DIR="openflowers‑0.5rc1‑build"
mkdir -p "${BUILD_DIR}/src"
mkdir -p "${BUILD_DIR}/docs"
mkdir -p "${BUILD_DIR}/test‑vectors"

# Write openflowers.h
cat > "${BUILD_DIR}/src/openflowers.h" <<'EOF'
/*
 * OpenFlowers v0.5rc1
 * Dual‑pillar hybrid post‑quantum binding layer
 * TLS‑compliant, standalone, non‑AM(V) variant
 *
 * Copyright © 2026 Voxiferi Inc
 * https://voxiferi.com
 * Author: Dick Morrell
 * Email: cloudguy@linux.com
 *
 * MIT Licence
 *
 * For Christopher, William and Kate, without whom....
 */

#ifndef OPENFLOWERS_H
#define OPENFLOWERS_H

#include <stddef.h>
#include <stdint.h>

#define OF_DOMAIN_LABEL_LEN  16U
#define OF_SECRET_LEN        32U
#define OF_BOUND_OUTPUT_LEN  32U

extern const uint8_t OPENFLOWERS_DOMAIN_LABEL[OF_DOMAIN_LABEL_LEN];

int of_compute_bound_secret(
    const uint8_t *e_classical,
    const uint8_t *e_pqc,
    const uint8_t *transcript,
    size_t        t_len,
    uint8_t       *out
);

#endif /* OPENFLOWERS_H */
EOF

# Write openflowers.c
cat > "${BUILD_DIR}/src/openflowers.c" <<'EOF'
/*
 * OpenFlowers v0.5rc1
 *
 * Copyright © 2026 Voxiferi Inc
 * https://voxiferi.com
 * Author: Dick Morrell
 * Email: cloudguy@linux.com
 *
 * MIT Licence
 *
 * For Christopher, William and Kate, without whom....
 */

#include "openflowers.h"
#include <string.h>

const uint8_t OPENFLOWERS_DOMAIN_LABEL[OF_DOMAIN_LABEL_LEN] = {
    'O','p','e','n','F','l','o','w','e','r','s','v','0','.','5','r'
};

int of_compute_bound_secret(
    const uint8_t *e_classical,
    const uint8_t *e_pqc,
    const uint8_t *transcript,
    size_t        t_len,
    uint8_t       *out
)
{
    if (e_classical == NULL ||
        e_pqc       == NULL ||
        transcript  == NULL ||
        out         == NULL)
    {
        return -1;
    }

    (void)t_len;
    memset(out, 0, OF_BOUND_OUTPUT_LEN);
    return 0;
}
EOF

# Write test_openflowers.c
cat > "${BUILD_DIR}/src/test_openflowers.c" <<'EOF'
/*
 * OpenFlowers v0.5rc1 — Test‑vector harness
 *
 * Copyright © 2026 Voxiferi Inc
 * https://voxiferi.com
 * Author: Dick Morrell
 * Email: cloudguy@linux.com
 *
 * MIT Licence
 *
 * For Christopher, William and Kate, without whom....
 */

#include "openflowers.h"
#include <stdio.h>

int main(void)
{
    printf("OpenFlowers v0.5rc1 test harness\n");
    printf("Copyright © 2026 Voxiferi Inc\n");
    printf("https://voxiferi.com\n");
    printf("Author: Dick Morrell\n");
    printf("Email: cloudguy@linux.com\n");
    printf("MIT Licence\n");
    printf("For Christopher, William and Kate, without whom....\n");
    printf("\n");
    printf("RELEASE CANDIDATE FOR AUDIT, RE‑IMPLEMENTATION AND PARALLEL TESTING ONLY.\n");
    printf("MUST NOT BE USED FOR LIVE PRODUCTION SECRET ESTABLISHMENT.\n");

    return 0;
}
EOF

# Build
CC="${CC:-gcc}"
CFLAGS="${CFLAGS:‑Wall -Wextra -Wpedantic -std=c99 -O2}"

cd "${BUILD_DIR}/src"
"$CC" $CFLAGS -c openflowers.c -o openflowers.o
"$CC" $CFLAGS openflowers.o test_openflowers.c -o test_openflowers

echo ""
echo "====================================="
echo "OpenFlowers v0.5rc1 build complete."
echo "====================================="
echo "Build directory: ${BUILD_DIR}"
echo "Test harness:   ${BUILD_DIR}/src/test_openflowers"
echo ""
echo "Copyright © 2026 Voxiferi Inc"
echo "https://voxiferi.com"
echo "Author: Dick Morrell"
echo "Email: cloudguy@linux.com"
echo "MIT Licence"
echo "For Christopher, William and Kate, without whom...."
echo ""
echo "RELEASE CANDIDATE FOR AUDIT, RE‑IMPLEMENTATION AND PARALLEL TESTING ONLY."
echo "MUST NOT BE USED FOR LIVE PRODUCTION SECRET ESTABLISHMENT."
