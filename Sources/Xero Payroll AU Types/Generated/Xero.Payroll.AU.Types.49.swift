public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaidLeaveEarningsLine: Hashable, Sendable, JSON.Coded {
        @Named("LeaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("Amount")
        public var amount: Double
        @Named("SGCAppliedLeaveLoadingAmount")
        public var sgcAppliedLeaveLoadingAmount: Double?
        @Named("SGCExemptedLeaveLoadingAmount")
        public var sgcExemptedLeaveLoadingAmount: Double?
        @Named("ResetSTPCategorisation")
        public var resetStpCategorisation: Bool?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            amount: Double,
            sgcAppliedLeaveLoadingAmount: Double? = nil,
            sgcExemptedLeaveLoadingAmount: Double? = nil,
            resetStpCategorisation: Bool? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.amount = amount
            self.sgcAppliedLeaveLoadingAmount = sgcAppliedLeaveLoadingAmount
            self.sgcExemptedLeaveLoadingAmount = sgcExemptedLeaveLoadingAmount
            self.resetStpCategorisation = resetStpCategorisation
        }
    }
}
