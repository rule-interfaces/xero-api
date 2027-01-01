public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Superfunds: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var superfunds: Xero.Payroll.AU.Path.Superfunds { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Superfunds {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds {
        try await self.contract.superfunds.list(
            XeroPayrollAUContracts.API.Superfunds.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.Superfunds.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Superfunds.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.SuperFund]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds {
        try await self.contract.superfunds.create(headers, request)
    }
}
