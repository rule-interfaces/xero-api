public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayItems: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var payItems: Xero.Payroll.AU.Path.PayItems { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.PayItems {
    public func get(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems {
        try await self.contract.payItems.get(
            XeroPayrollAUContracts.API.PayItems.Request.GetQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.PayItems.Request.GetHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        earningsRates: [Xero.Payroll.AU.EarningsRate]? = nil,
        deductionTypes: [Xero.Payroll.AU.DeductionType]? = nil,
        leaveTypes: [Xero.Payroll.AU.LeaveType]? = nil,
        reimbursementTypes: [Xero.Payroll.AU.ReimbursementType]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems {
        try await self.contract.payItems.create(
            XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollAUContracts.API.PayItems.Request.Create(earningsRates: earningsRates, deductionTypes: deductionTypes, leaveTypes: leaveTypes, reimbursementTypes: reimbursementTypes)
        )
    }
}
