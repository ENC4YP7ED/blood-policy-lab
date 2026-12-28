# Verification record

The original independent fixture revision was recorded on 2026-12-26. Its six-file source manifest SHA-256 was `3b95ff5c195eff91f60b59097fd896f4d212c2e8ec1fec4cc2d64b14294b4b9a`. The source-only release preserves all five implementation, test, package, replay and ignore file byte hashes.

| Historical development check | Recorded result |
|---|---|
| Compiler | Blood 0.0.23, Linux x86-64, SHA-256 `94a976eface5c6d2aa6e47ecc67791e0efbd041c6cc01b56c430428855e3d654` |
| Package check and lint | Pass, zero lint findings |
| Fresh VM tests | 11/11 named groups |
| Native tests (Clang 21.1.8) | 11/11 same test groups |
| Deterministic program entry | Pass |
| Independent temporary mutation | Removal of interrupt gate rejected; original source unchanged |

These were historical development results, not tests rerun during the public packaging step. The test corpus is synthetic, and the VM/native counts are not additive unique coverage. No real desktop, model, voice, storage, credential, hosted service, user account, network or production integration was tested. The package declares no capabilities; state-machine checks are not a real authenticated security enforcement boundary.

## 0.2.0-rc.1 candidate replay

Public v0.1.0 and main were resolved to commit
`7ad4a30b8482ff96e624a7234dc46632e20fbeb2` at review time. Original
source hashes were independently compared with that pinned manifest. The
release candidate keeps the previously tested projection and both new tests
byte-identical. The README attribution block, MIT notice, package declaration,
original tests, and replay script are unchanged in content.

The pinned Blood 0.0.23 compiler (SHA-256 recorded above) was used on a
clean cloud copy with Clang 19.1.7. Baseline: all 11 groups passed on each
engine. Candidate: all 13 groups passed on each engine, with zero lint
findings and a successful deterministic entry point. The new groups include
972 exhaustive small-value fixture combinations (16 shown, 956 hidden)
and four full-width boundary cases. Temporary label-collapsing and
identifier-swapping changes separately failed both new groups in each
engine. The original implementation and tests remained unaffected.
Each engine uses the same cases, so the test counts are not additive
unique coverage.

This candidate preserves the historical baseline record above rather than
asserting its exact compiler environment was reproduced. The candidate is
not an implementation of trusted real-user provenance or a real UI,
persistent memory, assistant, or OS-control integration.
