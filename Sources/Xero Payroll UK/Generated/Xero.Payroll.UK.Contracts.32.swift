public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct StatutoryLeaves: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var statutoryLeaves: Xero.Payroll.UK.Path.StatutoryLeaves { .init(contract: contract) }
}
