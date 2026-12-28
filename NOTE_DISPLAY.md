# Read-only note projection (synthetic lab)

The older visibility predicate says whether a row can be shown; it does not
tell a display whether the record is verified or externally supplied. The
additional `note_view(record, project, provenance)` preserves
those labels as separate enum variants. Both carry the original unsigned
64-bit note and provenance identifiers. Hidden results carry no fields. An
unknown kind is not displayed. No record carries note text, a command, or
authority; these labels describe the authored fixture, not real trust.

The existing predicate is the single source of visibility policy and is not
changed. The deterministic lab entry now consumes the typed view instead of
the Boolean. This projection does not add a renderer, persistent storage, model,
real memory, or a V8 retrieval integration. It is an additive companion to
the pinned public synthetic lab; it has no capabilities or I/O.

The new regression groups exercise 972 input/caller combinations with an
independent expected-tag/field oracle (16 visible, 956 hidden), plus
four full-width boundary checks. Run the package replay from this directory.
See VERIFICATION.md for the historical baseline and candidate replay.
