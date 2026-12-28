public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveSetup: Hashable, Sendable, JSON.Coded {
        @Named("includeHolidayPay")
        public var includeHolidayPay: Bool?
        @Named("holidayPayOpeningBalance")
        public var holidayPayOpeningBalance: Double?
        @Named("annualLeaveOpeningBalance")
        public var annualLeaveOpeningBalance: Double?
        @Named("negativeAnnualLeaveBalancePaidAmount")
        public var negativeAnnualLeaveBalancePaidAmount: Double?
        @Named("SickLeaveToAccrueAnnually")
        public var sickLeaveToAccrueAnnually: Double?
        @Named("SickLeaveMaximumToAccrue")
        public var sickLeaveMaximumToAccrue: Double?
        @Named("sickLeaveOpeningBalance")
        public var sickLeaveOpeningBalance: Double?
        @Named("SickLeaveScheduleOfAccrual")
        public var sickLeaveScheduleOfAccrual: String?
        @Named("SickLeaveAnniversaryDate")
        public var sickLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("AnnualLeaveAnniversaryDate")
        public var annualLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            includeHolidayPay: Bool? = nil,
            holidayPayOpeningBalance: Double? = nil,
            annualLeaveOpeningBalance: Double? = nil,
            negativeAnnualLeaveBalancePaidAmount: Double? = nil,
            sickLeaveToAccrueAnnually: Double? = nil,
            sickLeaveMaximumToAccrue: Double? = nil,
            sickLeaveOpeningBalance: Double? = nil,
            sickLeaveScheduleOfAccrual: String? = nil,
            sickLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            annualLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.includeHolidayPay = includeHolidayPay
            self.holidayPayOpeningBalance = holidayPayOpeningBalance
            self.annualLeaveOpeningBalance = annualLeaveOpeningBalance
            self.negativeAnnualLeaveBalancePaidAmount = negativeAnnualLeaveBalancePaidAmount
            self.sickLeaveToAccrueAnnually = sickLeaveToAccrueAnnually
            self.sickLeaveMaximumToAccrue = sickLeaveMaximumToAccrue
            self.sickLeaveOpeningBalance = sickLeaveOpeningBalance
            self.sickLeaveScheduleOfAccrual = sickLeaveScheduleOfAccrual
            self.sickLeaveAnniversaryDate = sickLeaveAnniversaryDate
            self.annualLeaveAnniversaryDate = annualLeaveAnniversaryDate
        }
    }
}
