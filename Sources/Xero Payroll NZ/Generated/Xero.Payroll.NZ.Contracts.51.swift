public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee.PayTemplates {
    public struct PayTemplateEarning: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee.PayTemplates {
    public func payTemplateEarning(_ payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee.PayTemplates.PayTemplateEarning {
        .init(contract: contract, employeeId: employeeId, payTemplateEarningId: payTemplateEarningId)
    }
}

extension Xero.Payroll.NZ.Path.Employee.PayTemplates.PayTemplateEarning {
    public func update(
        _ headers: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.PayTemplates.Earnings.Request.Update
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject {
        try await self.contract.employees.payTemplates.earnings.update(employeeId: self.employeeId, payTemplateEarningId: self.payTemplateEarningId, headers, request)
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsTemplateObject {
        try await self.contract.employees.payTemplates.earnings.delete(employeeId: self.employeeId, payTemplateEarningId: self.payTemplateEarningId)
    }
}
