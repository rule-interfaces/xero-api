public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ {
    public struct Path: Sendable {
        package let contract: XeroPayrollNZContracts.API

        public init(_ api: XeroPayrollNZContracts.API) { contract = api }
    }
}
