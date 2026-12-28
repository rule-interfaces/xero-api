public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee.PayTemplates {
    public struct Earnings: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee.PayTemplates {
    public var earnings: Xero.Payroll.NZ.Path.Employee.PayTemplates.Earnings { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.PayTemplates.Earnings {
    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject {
        try await self.contract.employees.payTemplates.earnings.create(employeeId: self.employeeId, headers, request)
    }
}
