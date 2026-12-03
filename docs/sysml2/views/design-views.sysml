// Views rendered by SysML2Tools into docs/design/generated/ (one SVG per view, named after the
// view) and embedded in the Software Design Document. `expose` scopes what each diagram shows;
// the view definition or `render` member only selects the drawing style.
//
// The OTS tools in model/tools.sysml build, test, and document the wrapper but never ship, so they are
// parts of the Toolchain, which ToolchainView draws, rather than of the system.
package DotnetToolWrapperDesignViews {
    private import StandardViewDefinitions::*;
    private import Views::*;
    private import DotnetToolWrapper::*;

    view SoftwareStructureView : InterconnectionView {
        expose DotnetToolWrapper::DotnetToolWrapperSystem;
        filter not (@SysML::Documentation);
    }

    view DotnetToolWrapperView {
        expose DotnetToolWrapperSystem;
        expose DotnetToolWrapperSystem::*;
        render asInterconnectionDiagram;
    }

    view ToolchainView : InterconnectionView {
        expose OtsTools::Toolchain;
        filter not (@SysML::Documentation);
    }
}
