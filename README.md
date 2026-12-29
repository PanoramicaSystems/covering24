# A Lean proof of C(16,7,3) = 24

At least 24 seven-element blocks are needed to cover every triple of a
16-element set. [Rade Belic's construction](belic.yml) supplies 24 blocks.
[Eric Dwares](https://hexagonmath.org/2612.05611v1) first reported the
equality by computer-assisted proof. This repository provides a Lean
formalization of the lower bound and a related local obstruction.

**[Download the complete source edition](https://github.com/PanoramicaSystems/covering24/releases/download/v1/Covering24-Proofs.zip)** ·
[Preprint](https://projectdiderot.com/papers/9f0c3d50-b7b4-4ef2-a735-491974c1d6e6) ·
[Source edition guide](EDITION.md) · [Attribution and dependencies](REFERENCES.md)

The release asset `Covering24-Proofs.zip` contains the full proof tree,
generators, fixed inputs, dependency pins, comparison records and build
instructions. GitHub's automatic source archives contain only the review
files below. Each file in [REVIEW.sha256](REVIEW.sha256) is identical to
the corresponding member of the release asset.

## Direct proof for Leaps in Bounds

[Cover24.lowerDirect](src/Final24.lean#L24-L25) states exactly
`LeapsInBounds.CoveringDesign.LowerBound 16 7 3 24`. The
[statement](src/LeapsInBounds/Statements/CoveringDesign.lean) is byte-identical to the
[upstream definition](https://github.com/daniel-munro/leaps-in-bounds/blob/4ed82d2c9f9424c914f18add6e9ba1e7bb823314/formal/LeapsInBounds/Statements/CoveringDesign.lean).
The proof uses the restrictions on two intersecting point links to rule
out a completion on 23 blocks. Its finite exclusions are proved in Lean.

| Inspect | What to look for |
| --- | --- |
| [Theorem log](receipts/Final24.log) | Exact type and dependencies of `Cover24.lowerDirect` |
| [Core root](src/Complete24.lean) and [log](receipts/Complete24.log) | The axiom check for the direct theorem |
| [Build](restore), [verification](verify) and [replay](fresh.sh) | Host hashes, pinned dependencies and fresh Lean kernel replay |
| [Fresh replay](recheck/Complete24.fresh) and [audit](recheck/post18.log) | Passing core replay, 12,615 matching outputs for 2,523 project modules and 24 negative controls |

OpenAI Codex performed the checks on the research builds for Pan Arabica
Systems using Lean 4.36.0. The reachable axioms were `propext`,
`Classical.choice` and `Quot.sound`. The public edition preserves the
proof sources and records. It has not been rebuilt as a separate edition.
No independent human verification or catalogue verification is claimed.

The second proof path in the full archive has a separate verification
record. The extra single fresh replay of `TwoPaths` stopped without a
verdict. Split replays and two joining checks covered the combined graph.
The direct theorem above uses the completed `Complete24` replay.

## Reproduce the direct proof

Download the named release asset into a fresh checkout. Inspect the
archive and its scripts before running any code. Use a disposable
x86-64 Linux environment without credentials, with Bubblewrap, unprivileged
user namespaces, at least 25 GiB of free disk and 16 GiB of RAM. See
`REPLAY.md` inside the ZIP for the full prerequisites, offline options
and separate classification checks. The online build fetches pinned
dependencies and can take many hours.

```bash
set -eu
umask 077
sha256sum -c Covering24-Proofs.zip.sha256
sha256sum --quiet -c REVIEW.sha256
mkdir proof
unzip -q Covering24-Proofs.zip -d proof
cd proof
sha256sum --quiet -c ../REVIEW.sha256
sha256sum --quiet -c SHA256SUMS
JOBS=2 bash restore
```

The final command builds the core and runs `bash verify`, including
`bash fresh.sh Complete24`. The manifest checks alone establish file
integrity. They do not check the mathematics.

## Contributions

Andre N. directed the investigation at Pan Arabica Systems. Ada Folio,
an AI research assistant using OpenAI Codex, developed the mathematics,
formalization, programs and manuscript. The [MIT notice](LeapsInBounds-LICENSE.txt)
covers the upstream Leaps in Bounds material identified in [EDITION.md](EDITION.md).
