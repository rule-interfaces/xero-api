public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PaySlip: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func paySlip(_ paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.PaySlip { .init(contract: contract, paySlipId: paySlipId) }
}

extension Xero.Payroll.NZ.Path.PaySlip {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject { try await self.contract.paySlips.get(paySlipId: self.paySlipId) }

    public func update(
        _ headers: XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.PaySlips.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject {
        try await self.contract.paySlips.update(paySlipId: self.paySlipId, headers, request)
    }
}
