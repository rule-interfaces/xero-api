public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public struct StatutorySickLeave: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let statutorySickLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public func statutorySickLeave(_ statutorySickLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.StatutoryLeaves.StatutorySickLeave {
        .init(contract: contract, statutorySickLeaveId: statutorySickLeaveId)
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves.StatutorySickLeave {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutorySickLeaveObject {
        try await self.contract.statutoryLeaves.sick.get(statutorySickLeaveId: self.statutorySickLeaveId)
    }
}
