public import Xero_Payroll_AU_V2_Types

extension Xero.Payroll.AU.V2 {
    public struct Path: Sendable {
        package let contract: XeroPayrollAUV2Contracts.API

        public init(_ api: XeroPayrollAUV2Contracts.API) { contract = api }
    }
}
