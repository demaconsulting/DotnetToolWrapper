package OtsTools {
    private import SoftwareItemMetadata::*;

    doc
    /*
     * Off-the-shelf (OTS) tools used to build, test, check, and document DotnetToolWrapper. None of
     * them ships with the wrapper, so they are parts of the Toolchain, never of the system.
     */

    part def Toolchain {
        doc /* The build, test, documentation, and compliance tools of the repository. */

        part buildMark : BuildMark;
        part canvasNet : CanvasNet;
        part fileAssert : FileAssert;
        part lintMark : LintMark;
        part pandoc : Pandoc;
        part reqStream : ReqStream;
        part reviewMark : ReviewMark;
        part sbomTool : SbomTool;
        part spdxTool : SpdxTool;
        part sysml2Tools : SysML2Tools;
        part textLint : TextLint;
        part versionMark : VersionMark;
        part weasyPrint : WeasyPrint;
        part xunit : XUnit;
        part yamlLint : YamlLint;
    }

    part def BuildMark {
        doc /* OTS tool: BuildMark - generates the build notes from the Git history and the GitHub issues and pull requests. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/buildmark.md");
            verificationFiles = ("docs/verification/ots/tools/buildmark.md");
            requirementFiles = ("docs/reqstream/ots/tools/buildmark.yaml");
        }
    }

    part def CanvasNet {
        doc /* OTS tool: CanvasNet - draws the diagrams referenced by the Pandoc documents and the README picture. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/canvasnet.md");
            verificationFiles = ("docs/verification/ots/tools/canvasnet.md");
            requirementFiles = ("docs/reqstream/ots/tools/canvasnet.yaml");
        }
    }

    part def FileAssert {
        doc /* OTS tool: FileAssert - checks that the generated diagrams and documents exist and hold the expected content. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/fileassert.md");
            verificationFiles = ("docs/verification/ots/tools/fileassert.md");
            requirementFiles = ("docs/reqstream/ots/tools/fileassert.yaml");
        }
    }

    part def LintMark {
        doc /* OTS tool: LintMark - checks and fixes the formatting of the Markdown files. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/lintmark.md");
            verificationFiles = ("docs/verification/ots/tools/lintmark.md");
            requirementFiles = ("docs/reqstream/ots/tools/lintmark.yaml");
        }
    }

    part def Pandoc {
        doc /* OTS tool: Pandoc - converts the Markdown sources of each document collection to HTML. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/pandoc.md");
            verificationFiles = ("docs/verification/ots/tools/pandoc.md");
            requirementFiles = ("docs/reqstream/ots/tools/pandoc.yaml");
        }
    }

    part def ReqStream {
        doc /* OTS tool: ReqStream - checks the requirements files and traces each requirement to passing tests. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/reqstream.md");
            verificationFiles = ("docs/verification/ots/tools/reqstream.md");
            requirementFiles = ("docs/reqstream/ots/tools/reqstream.yaml");
        }
    }

    part def ReviewMark {
        doc /* OTS tool: ReviewMark - checks the review configuration and generates the review plan and review report. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/reviewmark.md");
            verificationFiles = ("docs/verification/ots/tools/reviewmark.md");
            requirementFiles = ("docs/reqstream/ots/tools/reviewmark.yaml");
        }
    }

    part def SbomTool {
        doc /* OTS tool: Microsoft SBOM tool - generates the SPDX software bill of materials of the wrapper drop folder. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/sbom-tool.md");
            verificationFiles = ("docs/verification/ots/tools/sbom-tool.md");
            requirementFiles = ("docs/reqstream/ots/tools/sbom-tool.yaml");
        }
    }

    part def SpdxTool {
        doc /* OTS tool: SpdxTool - enhances, validates, and summarizes the software bill of materials. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/spdx-tool.md");
            verificationFiles = ("docs/verification/ots/tools/spdx-tool.md");
            requirementFiles = ("docs/reqstream/ots/tools/spdx-tool.yaml");
        }
    }

    part def SysML2Tools {
        doc /* OTS tool: SysML2Tools - lints, queries, and renders the SysML2 architecture model. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/sysml2tools.md");
            verificationFiles = ("docs/verification/ots/tools/sysml2tools.md");
            requirementFiles = ("docs/reqstream/ots/tools/sysml2tools.yaml");
        }
    }

    part def TextLint {
        doc /* OTS tool: TextLint - checks the spelling of the repository text. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/textlint.md");
            verificationFiles = ("docs/verification/ots/tools/textlint.md");
            requirementFiles = ("docs/reqstream/ots/tools/textlint.yaml");
        }
    }

    part def VersionMark {
        doc /* OTS tool: VersionMark - captures the versions of the build tools in each CI job and publishes them. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/versionmark.md");
            verificationFiles = ("docs/verification/ots/tools/versionmark.md");
            requirementFiles = ("docs/reqstream/ots/tools/versionmark.yaml");
        }
    }

    part def WeasyPrint {
        doc /* OTS tool: WeasyPrint - renders the HTML of each document collection to a PDF/A document. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/weasyprint.md");
            verificationFiles = ("docs/verification/ots/tools/weasyprint.md");
            requirementFiles = ("docs/reqstream/ots/tools/weasyprint.yaml");
        }
    }

    part def XUnit {
        doc /* OTS tool: xUnit - discovers and runs the automated tests and records their results. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/xunit.md");
            verificationFiles = ("docs/verification/ots/tools/xunit.md");
            requirementFiles = ("docs/reqstream/ots/tools/xunit.yaml");
        }
    }

    part def YamlLint {
        doc /* OTS tool: YamlLint - checks and fixes the formatting of the YAML files. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/tools/yamllint.md");
            verificationFiles = ("docs/verification/ots/tools/yamllint.md");
            requirementFiles = ("docs/reqstream/ots/tools/yamllint.yaml");
        }
    }
}