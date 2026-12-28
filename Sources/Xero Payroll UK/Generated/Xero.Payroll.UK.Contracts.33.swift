public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public struct Summary: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public var summary: Xero.Payroll.UK.Path.StatutoryLeaves.Summary { .init(contract: contract) }
}
