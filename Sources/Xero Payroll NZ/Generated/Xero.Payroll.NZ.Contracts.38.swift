public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PaySlips: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var paySlips: Xero.Payroll.NZ.Path.PaySlips { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.PaySlips {
    public func list(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlips {
        try await self.contract.paySlips.list(XeroPayrollNZContracts.API.PaySlips.Request.ListQuery(payRunId: payRunId, page: page))
    }
}
