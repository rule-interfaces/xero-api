public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public struct Sick: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public var sick: Xero.Payroll.UK.Path.StatutoryLeaves.Sick { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves.Sick {
    public func create(
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        workPattern: [String],
        isPregnancyRelated: Bool,
        sufficientNotice: Bool,
        statutoryLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: String? = nil,
        status: String? = nil,
        isEntitled: Bool? = nil,
        entitlementWeeksRequested: Double? = nil,
        entitlementWeeksQualified: Double? = nil,
        entitlementWeeksRemaining: Double? = nil,
        overlapsWithOtherLeave: Bool? = nil,
        entitlementFailureReasons: [XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create.EntitlementFailureReasons]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutorySickLeaveObject {
        try await self.contract.statutoryLeaves.sick.create(
            XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create(
                employeeId: employeeId,
                leaveTypeId: leaveTypeId,
                startDate: startDate,
                endDate: endDate,
                workPattern: workPattern,
                isPregnancyRelated: isPregnancyRelated,
                sufficientNotice: sufficientNotice,
                statutoryLeaveId: statutoryLeaveId,
                type: type,
                status: status,
                isEntitled: isEntitled,
                entitlementWeeksRequested: entitlementWeeksRequested,
                entitlementWeeksQualified: entitlementWeeksQualified,
                entitlementWeeksRemaining: entitlementWeeksRemaining,
                overlapsWithOtherLeave: overlapsWithOtherLeave,
                entitlementFailureReasons: entitlementFailureReasons
            )
        )
    }
}
