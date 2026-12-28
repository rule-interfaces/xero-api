public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroProjectsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: XeroProjectsContracts.API.Projects { get }
            var projectsUsers: XeroProjectsContracts.API.ProjectsUsers { get }
        }
    }
}

extension XeroProjectsContracts.API: HTTP.Interface {}
