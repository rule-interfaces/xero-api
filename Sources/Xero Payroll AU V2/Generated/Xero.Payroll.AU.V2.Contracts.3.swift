public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroPayrollAUV2Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var timesheets: XeroPayrollAUV2Contracts.API.Timesheets { get }
        }
    }
}

extension XeroPayrollAUV2Contracts.API: HTTP.Interface {}
