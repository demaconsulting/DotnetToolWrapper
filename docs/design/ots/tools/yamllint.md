## YamlLint

YamlLint (`DemaConsulting.YamlLint.Tool`) is a .NET local tool that checks and fixes the formatting of YAML files.

### Purpose

The YAML files are the CI workflows and the requirements, review, and tool configuration, so a malformed or
inconsistently formatted file must fail the build before it is consumed. YamlLint is chosen because it reads the
existing `.yamllint.yaml` rules unchanged, checks and fixes the same rules, ships as a .NET tool like the rest of
the toolchain, so no Python environment is needed, and provides a self-validation for qualification.

### Features Used

- **Lint** - `dotnet yamllint .` reports every violation of the rules configured in `.yamllint.yaml` and exits with
  a non-zero code.
- **Fix** - `dotnet yamllint --fix` repairs fixable problems in place, with LF line endings.
- **Ignore list** - the `ignore` globs of `.yamllint.yaml` exclude build output (`generated/`) and other folders
  that are not project sources, even for files named on the command line.
- **Self-validation** - `--validate --results` writes the qualification evidence.

### Integration Pattern

YamlLint is restored from the local tool manifest. `fix.ps1` runs `dotnet yamllint --fix` on the changed YAML files
or on the whole repository, and `lint.ps1` runs `dotnet yamllint .`, which fails the quality checks on any finding.
The CI quality-checks job runs the self-validation before `lint.ps1` and uploads its TRX file for ReqStream.
YamlLint reads only the repository files and its configuration file, and keeps no state between runs.
