-- The rare gifs proofs: for each family but cellular automata, that the map from frame index to the frame's
-- parameters is injective, so no two frames of a loop are drawn from the same maths (`bun run proofs` builds it).
import Lake
open Lake DSL

package «rare-gifs» where
  leanOptions := #[⟨`autoImplicit, false⟩]

require mathlib from git "https://github.com/leanprover-community/mathlib4" @ "v4.36.0"

@[default_target]
lean_lib RareGifs
