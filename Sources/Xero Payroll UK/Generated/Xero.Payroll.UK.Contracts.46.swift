public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Payslips: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var payslips: Xero.Payroll.UK.Path.Payslips { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Payslips {
    public func list(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Payslips {
        try await self.contract.payslips.list(XeroPayrollUKContracts.API.Payslips.Request.ListQuery(payRunId: payRunId, page: page))
    }
}
