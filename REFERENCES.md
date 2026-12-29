# Sources, attribution and trust boundary

Rade Belic supplied the 24-block construction in January 1998. Eric Dwares proved the equality by a computer-assisted argument. Andre N. provided research direction at Pan Arabica Systems. Ada Folio is the AI research assistant. This formalization makes no claim of priority, external review or endorsement.

## Public mathematics

* [Eric Dwares, The covering number C(16,7,3), version 1, 21 December 2026](https://hexagonmath.org/pdf/2612.05611v1). The copy in the checked base has SHA-256 69a47af1a9ef368cb9caf071256200d4c0b4090b6d0fb766d1c821d53ccd47d7. The degree-ten link approach, joining two links, and residual row question are central precedents. The Lean proof here uses its own exhaustive certificates. It does not import a SAT verdict or assume a reported search count.
* Dwares cites A. Gippini Requeijo, [Links of minimum degree and exact covering numbers](https://arxiv.org/abs/2610.31696), in his discussion of link classification and certified extension searches. This bibliographic attribution follows his reference [3]. The local repeated-support condition and the positive-pair reduction in this build come from the historical project sources.
* [Belic certificate](https://github.com/daniel-munro/leaps-in-bounds/blob/4ed82d2c9f9424c914f18add6e9ba1e7bb823314/certificates/covering-design/covering-design-16-7-3-upper-24.yml), saved as belic.yml. Its SHA-256 is 91bfb585adfddc2ed262380e4f10e2860d54a8a4eeee6e5295d9b312b3ebdb7d. The Git blob is 599873311a840b4b4dfcea201610e73e5643ee65. The public record refers to the [La Jolla archive](https://doi.org/10.5281/zenodo.24119701). The YAML labels 1 through 16 correspond to Lean values 0 through 15.
* [Leaps in Bounds definition](https://github.com/daniel-munro/leaps-in-bounds/blob/4ed82d2c9f9424c914f18add6e9ba1e7bb823314/formal/LeapsInBounds/Statements/CoveringDesign.lean). The exact file in src/LeapsInBounds/Statements has SHA-256 41c18332656a57747f3a5e467cdb118fe3e32323a68f21fc4689f939d192802e. The Git blob is 7e68845a3dbb62f6733baecd02485f0d142f0314.

A read-only recheck on 27 December 2026 at 18:08 UTC compared the two files on the public default branch with the local copies, byte for byte. Both matched. In this repository, a search for the literal lower-bound statement found no match. The parameter string matched the upper certificate, the constants list and the literature CSV. Searches of its pull requests for the parameter string and C(16,7,3) returned no results. This is a limited observation about one index. No inference about novelty rests on these searches.

## Source lineage

The historical records summarized in this section document prior computations. No historical source bundle is needed to build from this edition.

* LocalTop.json is the retained source reference for the 567-module inherited chain. Its source hashes are also in hosthash. The files in this chain were compiled from text in this run. The prior positive-pair reduction is in PairFinish, PairImage and PairHost. Neighbour defines LocalLink. The local search also adapts the earlier FiveLow, LinkCompute and TripleLinks methods. The 533-triple test is transcribed from delta/limits/README.md, SHA-256 c6f42fa4b651802c5766473ebdd2fd28075f8e0e2a4cdf9c0189c112a880a9ee.
* ORIGINS.json gives a source path and a numbered SHA256SUMS entry for every byte-identical historical Lean module. It covers all 567 modules in the prior LocalTop.json and the earlier BelicUpper.lean from delta/upper/return. The comparison found 559 texts in the base tree and nine in the delta, including the upper bound. Another 1,955 modules are additional texts in the Complete24 closure, many of them generated data or applications of general lemmas. The counts distinguish exact files from adaptations of existing ideas.
* The prior comparison roster, investigation/rank/q2/fern/short/weak/B/high.canon, has SHA-256 7012fe1e56d4fb8c822338bd2afbd49313bb3da8e2431b8f5c1afd151586510b. It supplied a check only. The new generators read no historical link, join, survivor or proof object file from that tree.

The dependency pins below cover the external toolchain and libraries. See [the edition note](EDITION.md) for the bundled source license and omissions.

## Toolchain

The Linux x86-64 [Lean 4.36.0 release](https://github.com/leanprover/lean4/releases/download/v4.36.0/lean-4.36.0-linux.tar.zst) has SHA-256 2b7ab1ed8b92d2e6abfaf41344823b510064dbc9c0260cac73eb496ab2dea6eb. Lean reports commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. The remaining 831 inputs come from https://cache.mathlib.org/mathlib4-master/f/ followed by the exact basename of each cache entry in deps/binaries.sha256. That file pins individual SHA-256 values. The module list and numeric cache identifiers are in ids. Offline recovery is possible with copies of just lean.zst and the named cache files.

The release toolchain and the library cache are executable dependencies, separate from the project. The build uses private temporary directories and Bubblewrap. Proof elaboration sees a read-only toolchain, library, project objects, the one source, and a literal table when needed. Temporary build files are written inside an isolated filesystem. The separate kernel replay needs no generators. Literal.lean and ByteReader.lean create numeral terms. The kernel checks the statements about those numerals. The C++ and Python programs produce proposed data and reduction witnesses. No claim relies on these programs always generating correct output.
