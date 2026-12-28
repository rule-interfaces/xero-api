public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StatutoryLeaves: StatutoryLeaves.Interface, Sendable {
        public protocol Interface {
            var summary: XeroPayrollUKContracts.API.StatutoryLeaves.Summary { get }
            var sick: XeroPayrollUKContracts.API.StatutoryLeaves.Sick { get }
        }
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves: HTTP.Interface {}
