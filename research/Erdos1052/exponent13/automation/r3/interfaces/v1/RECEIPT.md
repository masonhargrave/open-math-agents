# Local Lean verification and integration status

Lean 4.33.1, Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Both registered consequences and the conditional high-side adapter compiled from source. Their exact axiom reports appear next to the sources. Check the pinned archive and replay-from-fork.sh to rebuild the two historical environments.

The minimal failed source is DirectImportProbe.lean. Its complete first diagnostic is:
DirectImportProbe.lean:1:0: error: import Erdos1052OddExponentStructure failed, environment already contains 'OMA.ChainCertificate.costAux._unsafe_rec' from Base

Local checks were bash check.sh RawBoundary, bash check.sh StrongAbsence, bash check.sh RegisteredBoundary, bash check.sh HighBoundary, and bash check.sh DirectImportProbe. The first four returned 0. The last returned 1. An unprocessed attempt to load these two historically overlapping proof environments in the same module cannot be counted as the registered proof.

The new common Mathlib-only RawBoundary module introduces a definition of the high-family exclusion and a definition of the desired 23-or-31 divisibility conclusion solely in terms of Mathlib naturals, finite sets, divisibility and valuations. The registered-side types are definitionally identical; registered_high_iff_raw is Iff.rfl. A proof using no additional hypotheses shows that RawHigh implies the divisibility conclusion and supplies the existential witness 0 for registered R3.H2. The other adapter proves RawHigh from precisely the outstanding rejection of restored 383 support at 260000000000000. Such a rejection has not been assumed as a project fact or claimed proven here.

The literal body of R3.H2 matches the upstream blob 483fbbddf0bf09f95aeae90f4bbe70e8089e5639. SHA256 of the trimmed 1209-character body: e08a312c7b0e0da561c93dd83e71b19d1292029f356262861e6af3948bbbd971. Local object outputs and proof logs are independent of any public checker verdict. To integrate a completed high proof, certify a common-environment proof object or build both sides from sources with all overlapping declarations unified. Before publication, check a standalone solution under the project's actual allowed one-file checker. A matching abstract proposition alone does not discharge that submission requirement.
