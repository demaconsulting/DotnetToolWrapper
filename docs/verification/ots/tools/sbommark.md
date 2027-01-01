## SbomMark

### Verification Approach

SbomMark is verified by its self-validation and by a FileAssert check of the SBOMs that it generates. The CI build
job runs `dotnet sbommark --validate --results artifacts/sbommark-self-validation.trx` before it builds the wrapper;
the self-validation covers the generation of both SBOM formats, the verification of a package against its SBOM, and
the conformance check, but not the SBOMs of a folder. For those, the job runs
`dotnet fileassert --results artifacts/fileassert-sbommark.trx sbommark` after the SBOMs of the release zip are
generated, verified, and checked. The verify and check steps also fail the build when the zip does not match an
SBOM or an SBOM has an NTIA 2021 finding, so a passing build shows that SbomMark ran on the real release files.

### Test Scenarios

- **SbomMarkTool_GenerateBothFormats**: generates a CycloneDX and an SPDX SBOM of a package, and both load.
- **SbomMarkTool_VerifyPackage**: verifies a package whose files match its SBOM.
- **SbomMarkTool_VerifyDetectsModifiedFile**: fails the verification of a package with a file whose content changed
  after the SBOM was generated.
- **SbomMarkTool_VerifyDetectsRemovedFile**: fails the verification of a package with a file that was removed after
  the SBOM was generated.
- **SbomMarkTool_CheckFailsOnFinding**: `check` reports the finding of a license policy and exits with 1.
- **SbomMarkTool_CheckPassesCleanDocument**: `check` reports no finding on a conforming SBOM and exits with 0.
- **SbomMarkTool_CheckAndReportBothFormats**: `check` reads both a CycloneDX and an SPDX SBOM.
- **SbomMark_ReleaseSboms**: `dist/DotnetToolWrapper.cdx.json` and `dist/DotnetToolWrapper.spdx.json` each exist
  once; the CycloneDX SBOM names CycloneDX, the DotnetToolWrapper subject with the `DEMA Consulting` supplier, the
  `MIT` license as the first license of the subject, and the `pkg:github/demaconsulting/dotnettoolwrapper@` package
  URL, and lists twelve files; the SPDX SBOM declares `SPDX-2.3`, a namespace under
  `https://github.com/demaconsulting/DotnetToolWrapper/sbom/`, at least two creators, the same subject with `MIT` as
  its declared license, the same package URL, and twelve files; both list `DemaConsulting.DotnetToolWrapper.dll` in
  the `net8.0`, `net9.0`, `net10.0`, and `net11.0` folders, and both hold a SHA-256 hash with a 64-digit hexadecimal
  value (`SHA-256` in CycloneDX, `SHA256` in SPDX).
