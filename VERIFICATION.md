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
