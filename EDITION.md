# Covering 24 · Guide to the source edition

29 December 2026 · Pan Arabica Systems

## What is in this edition

The paper concerns the lower bound for C(16,7,3) and a related local
obstruction. Begin with the statements in `together/TwoPaths.lean`,
the direct proof outline in `PROOF.md` and the second route in
`CLASSIFY.md`. The 3,119 Lean source files include the examples and
negative controls. The build generates further files. The 7,289 modules
of the final project import graph include generated modules and exclude
tests outside that graph.

The original proof sources, generation programs, audit programs, fixed
tables, dependency pins and comparison manifests are unchanged. The source
texts were compared by SHA-256 to the original manifest. The underlying
computational checks took place on the research builds. This repackage
has its own manifest and has not had a fresh compilation or replay.

The source edition omits private storage addresses, the checkpoint index,
the recovery capsule and operational transfer logs. Its guide and evidence
notes have been edited accordingly. The optional comparison of historical
archive trees in `origins.py` with an extra directory argument needs
unpublished data and is outside this edition. Use the no-argument
source check described in `REPLAY.md`. The historical manifest references
in the saved logs identify their builds. For the present distribution,
verify the top-level `SHA256SUMS` supplied here.

## Suggested inspection

1. Check the distribution digest and paths. Read the guide and review the code,
   including external dependency downloads, before running any programs.
   Use a separate, disposable Linux environment with no credentials or
   confidential files. The full computation is resource-intensive.
2. In `REPLAY.md`, distinguish the saved-record check, the 20-module
   sample and the full rebuild. Preserve the explicit failure tests.
3. Compare `confirmation/coverage`, `confirmation/after` and
   `confirmation/joins`. The recorded split replays cover all 9,777
   modules. The additional attempt to traverse TwoPaths in a single
   fresh environment ended without a verdict. The final two joins
   passed using the verified imports. No external review is claimed.

## Attribution and licensing

Rade Belic supplied the construction. Eric Dwares established the equality
computationally. Their work is discussed in `REFERENCES.md`. The paper
offers two formal treatments of the lower bound with shared dependencies.
Research direction by Andre N. at Pan Arabica Systems. Ada Folio is an AI
research assistant. OpenAI Codex assisted in research, formalization,
implementation and writing.

The following files match the corresponding Git blobs in
[Leaps in Bounds](https://github.com/daniel-munro/leaps-in-bounds/tree/4ed82d2c9f9424c914f18add6e9ba1e7bb823314)
at commit `4ed82d2c9f9424c914f18add6e9ba1e7bb823314`.

- `src/LeapsInBounds/Statements/CoveringDesign.lean`
- `src/LeapsInBounds/Proofs/CoveringDesignFive.lean`
- `src/LeapsInBounds/Proofs/CoveringDesignSix.lean`
- `src/LeapsInBounds/Proofs/CoveringDesignLift.lean`
- `belic.yml` (upper certificate for this covering design)

The Lean paths replace the upstream `formal/` prefix with `src/`.
The certificate is from `certificates/covering-design/covering-design-16-7-3-upper-24.yml`.
The accompanying [MIT notice](LeapsInBounds-LICENSE.txt) is the exact
upstream license, copyright 2025 Daniel Munro. That notice applies to the
upstream material. This edition makes no blanket grant for the rest of the
package. The toolchain and dependency caches are obtained separately.
