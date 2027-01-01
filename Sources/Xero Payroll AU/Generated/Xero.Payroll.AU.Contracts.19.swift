public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayRuns: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var payRuns: Xero.Payroll.AU.Path.PayRuns { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.PayRuns {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns {
        try await self.contract.payRuns.list(
            XeroPayrollAUContracts.API.PayRuns.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.PayRuns.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(_ headers: XeroPayrollAUContracts.API.PayRuns.Request.CreateHeaders, _ request: [Xero.Payroll.AU.PayRun]) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns {
        try await self.contract.payRuns.create(headers, request)
    }
}
