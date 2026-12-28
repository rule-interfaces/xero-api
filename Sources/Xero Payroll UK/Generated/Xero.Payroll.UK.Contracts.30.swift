public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK {
    public struct Path: Sendable {
        package let contract: XeroPayrollUKContracts.API

        public init(_ api: XeroPayrollUKContracts.API) { contract = api }
    }
}
