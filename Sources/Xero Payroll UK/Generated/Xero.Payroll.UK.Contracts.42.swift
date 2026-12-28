public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Reimbursements: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var reimbursements: Xero.Payroll.UK.Path.Reimbursements { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Reimbursements {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Reimbursements {
        try await self.contract.reimbursements.list(XeroPayrollUKContracts.API.Reimbursements.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Reimbursements.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.ReimbursementObject {
        try await self.contract.reimbursements.create(headers, request)
    }
}
