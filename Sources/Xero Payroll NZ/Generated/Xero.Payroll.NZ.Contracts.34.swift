public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Reimbursements: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var reimbursements: Xero.Payroll.NZ.Path.Reimbursements { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Reimbursements {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Reimbursements {
        try await self.contract.reimbursements.list(XeroPayrollNZContracts.API.Reimbursements.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Reimbursements.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.ReimbursementObject {
        try await self.contract.reimbursements.create(headers, request)
    }
}
