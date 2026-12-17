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
 *
 * IMPORTANT RELEASE STATUS:
 * This is a release candidate for cryptographic audit, independent
 * re‑implementation, and offline parallel testing ONLY.
 * It must NOT be used for live production secret establishment.
 */

#ifndef OPENFLOWERS_H
#define OPENFLOWERS_H

#include <stddef.h>
#include <stdint.h>

#define OF_DOMAIN_LABEL_LEN  16U
#define OF_SECRET_LEN        32U
#define OF_BOUND_OUTPUT_LEN  32U

/* Fixed OpenFlowers domain‑separation label L_F */
extern const uint8_t OPENFLOWERS_DOMAIN_LABEL[OF_DOMAIN_LABEL_LEN];

/*
 * of_compute_bound_secret()
 *
 * Inputs:
 *   e_classical  — classical shared secret
 *   e_pqc        — post‑quantum KEM shared secret
 *   transcript   — canonical TLS handshake transcript T
 *   t_len        — byte length of transcript
 *   out          — destination buffer for the final bound secret F
 *
 * Output:
 *   Returns 0 on success, non‑zero on input‑validation failure.
 */
int of_compute_bound_secret(
    const uint8_t *e_classical,
    const uint8_t *e_pqc,
    const uint8_t *transcript,
    size_t        t_len,
    uint8_t       *out
);

#endif /* OPENFLOWERS_H */
