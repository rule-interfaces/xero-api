public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU {
    public struct Path: Sendable {
        package let contract: XeroPayrollAUContracts.API

        public init(_ api: XeroPayrollAUContracts.API) { contract = api }
    }
}
