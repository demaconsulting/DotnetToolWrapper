## SbomMark

SbomMark (`DemaConsulting.SbomMark.Tool`) is a .NET local tool that generates, verifies, and checks software bills
of materials (SBOMs) in the CycloneDX and SPDX formats.

### Purpose

Consumers of `DotnetToolWrapper.zip`, including the tool packages that embed the wrapper, need to know which files
and components make up the wrapper, in a form that they can merge into the SBOM of their own package. SbomMark is
chosen because one command describes a folder of files in both formats, a second proves that an archive still
matches its SBOM, a third checks an SBOM against the NTIA minimum elements, and its self-validation writes test
results. The wrapper is not a NuGet package, so SbomMark describes the folder that the zip holds instead of
embedding the SBOMs in a package.

### Features Used

- **Folder SBOMs** - `generate --folder` hashes every file of the drop folder and writes a CycloneDX and an SPDX
  SBOM of it.
- **Subject options** - `--subject-name`, `--subject-version`, `--kind`, `--supplier`, `--subject-license`,
  `--subject-purl`, and `--subject-url` name the wrapper, its supplier, its MIT license, its package URL, and its home
  page, so no decoration file is needed.
- **Restore graph** - `--assets` with the `project.assets.json` of the wrapper project, naming every target
  framework, records the packages used to build the wrapper, the code analyzers, as build tools that do not ship.
- **Identity** - `--namespace-base` and `--random-identity` give each SBOM a unique identity under a namespace base
  that this repository owns.
- **Verification** - `verify {zip} --sbom {file}` compares every file of the zip with the files that the SBOM lists,
  by hash.
- **Conformance** - `--conformance ntia-2021` evaluates the NTIA 2021 profile while generating, and
  `check --profile ntia-2021` fails on any finding.
- **Self-validation** - `--validate --results {file}` writes a TRX file of the built-in tests.

### Integration Pattern

SbomMark is restored from the local tool manifest and started as `dotnet sbommark` in the CI build job. The job runs
the self-validation first and uploads its TRX file for ReqStream. After the wrapper files of each target framework
are copied into the `drop` folder, the job runs `dotnet sbommark generate --folder drop` with the subject options,
the version of the build, and the project assets of `src/DemaConsulting.DotnetToolWrapper` for `net8.0`, `net9.0`,
`net10.0`, and `net11.0`, writing into `dist/`, and renames `DotnetToolWrapper.{version}.cdx.json` and
`DotnetToolWrapper.{version}.spdx.json` to `DotnetToolWrapper.cdx.json` and `DotnetToolWrapper.spdx.json`. It packs
the framework folders of `drop` into `dist/DotnetToolWrapper.zip`, runs `dotnet sbommark verify` on the zip against
each SBOM and `dotnet sbommark check --profile ntia-2021` on each SBOM, where a difference or a finding fails the
build, and then `dotnet fileassert --results artifacts/fileassert-sbommark.trx sbommark` checks the content of the
SBOMs. The zip and both SBOMs are uploaded as the build artifacts, and the release workflow attaches them to the
GitHub release. Each run is a single process with no state.
