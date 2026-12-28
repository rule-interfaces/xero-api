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
        _ query: XeroPayrollAUContracts.API.PayItems.Request.GetQuery,
        _ headers: XeroPayrollAUContracts.API.PayItems.Request.GetHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems {
        try await self.contract.payItems.get(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders,
        _ request: XeroPayrollAUContracts.API.PayItems.Request.Create
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems {
        try await self.contract.payItems.create(headers, request)
    }
}
