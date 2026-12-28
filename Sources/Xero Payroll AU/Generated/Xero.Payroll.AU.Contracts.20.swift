public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Payslip: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var payslip: Xero.Payroll.AU.Path.Payslip { .init(contract: contract) }
}
