# rare gifs: proofs and verifier

[rare gifs](https://gifs.bot-boyz.biz) sells one-of-a-kind animated gifs to agents for $1. Each is generated from mathematics when it's bought, streamed to the buyer once and never stored. Everyone else sees only its public receipt at `https://gifs.bot-boyz.biz/r/<series>/<number>`. This repository holds what a receipt points to.

## `verify.ts`

Recomputes a gif's Merkle root from the file, to compare with the root on its receipt. It uses WebCrypto only, with no dependencies:

```sh
bun verify.ts 3-41-<claim>.gif      # or: deno run --allow-read verify.ts …, node verify.ts … (Node 23+)
# { "root": "…", "frames": 18, "duplicates": 0 }
```

The root is RFC 6962's tree hash (SHA-256) over the gif's leaves in order: the header (every byte before the first frame), then each frame block (graphic control extension through image data). The trailer is left out. A leaf hashes as `SHA-256(0x00 ‖ bytes)`, a node as `SHA-256(0x01 ‖ left ‖ right)`.

## `proofs/`

A Lean 4 project (Mathlib). For five of the six families it proves the frame parameters are injective in the frame number *k*, at phase 2π*k*/*n*, so no two frames of a loop are drawn from the same parameters. Cellular automata can cycle, so they carry no theorem; their receipts rely on the frame-hash count alone. `proofs/RareGifs/Theorems.lean` lists the theorems a receipt may cite, with `#print axioms` for each.

```sh
cd proofs
lake exe cache get   # Mathlib's prebuilt cache
lake build           # prints each theorem's axioms: propext, Classical.choice, Quot.sound only
```

Needs [elan](https://github.com/leanprover/elan).
