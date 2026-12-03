## YamlLint

### Verification Approach

YamlLint is verified by its self-validation. The CI quality-checks job runs
`dotnet yamllint --validate --results artifacts/yamllint-self-validation.trx` before `lint.ps1` checks the YAML
files of the repository with the rules in `.yamllint.yaml`.

### Test Scenarios

- **YamlLintTool_VersionDisplay** and **YamlLintTool_HelpDisplay**: the tool starts and reports its version and
  usage.
- **YamlLintTool_LintAcceptsCleanFile**: a clean YAML file passes with no findings.
- **YamlLintTool_LintDetectsProblems**: rule violations are reported and the tool exits with a non-zero code.
- **YamlLintTool_LintHonorsConfiguration**: the rule levels of a configuration file are applied.
- **YamlLintTool_FixRepairsProblems**: `--fix` repairs fixable problems in a file, which then lints clean.
