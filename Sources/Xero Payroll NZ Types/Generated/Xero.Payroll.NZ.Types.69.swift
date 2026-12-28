public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveType: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("scheduleOfAccrual")
        public var scheduleOfAccrual: Xero.Payroll.NZ.EmployeeLeaveType.ScheduleOfAccrual?
        @Named("unitsAccruedAnnually")
        public var unitsAccruedAnnually: Double?
        @Named("typeOfUnitsToAccrue")
        public var typeOfUnitsToAccrue: String?
        @Named("maximumToAccrue")
        public var maximumToAccrue: Double?
        @Named("openingBalance")
        public var openingBalance: Double?
        @Named("openingBalanceTypeOfUnits")
        public var openingBalanceTypeOfUnits: String?
        @Named("rateAccruedHourly")
        public var rateAccruedHourly: Double?
        @Named("percentageOfGrossEarnings")
        public var percentageOfGrossEarnings: Double?
        @Named("includeHolidayPayEveryPay")
        public var includeHolidayPayEveryPay: Bool?
        @Named("showAnnualLeaveInAdvance")
        public var showAnnualLeaveInAdvance: Bool?
        @Named("annualLeaveTotalAmountPaid")
        public var annualLeaveTotalAmountPaid: Double?
        @Named("scheduleOfAccrualDate")
        public var scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scheduleOfAccrual: Xero.Payroll.NZ.EmployeeLeaveType.ScheduleOfAccrual? = nil,
            unitsAccruedAnnually: Double? = nil,
            typeOfUnitsToAccrue: String? = nil,
            maximumToAccrue: Double? = nil,
            openingBalance: Double? = nil,
            openingBalanceTypeOfUnits: String? = nil,
            rateAccruedHourly: Double? = nil,
            percentageOfGrossEarnings: Double? = nil,
            includeHolidayPayEveryPay: Bool? = nil,
            showAnnualLeaveInAdvance: Bool? = nil,
            annualLeaveTotalAmountPaid: Double? = nil,
            scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.scheduleOfAccrual = scheduleOfAccrual
            self.unitsAccruedAnnually = unitsAccruedAnnually
            self.typeOfUnitsToAccrue = typeOfUnitsToAccrue
            self.maximumToAccrue = maximumToAccrue
            self.openingBalance = openingBalance
            self.openingBalanceTypeOfUnits = openingBalanceTypeOfUnits
            self.rateAccruedHourly = rateAccruedHourly
            self.percentageOfGrossEarnings = percentageOfGrossEarnings
            self.includeHolidayPayEveryPay = includeHolidayPayEveryPay
            self.showAnnualLeaveInAdvance = showAnnualLeaveInAdvance
            self.annualLeaveTotalAmountPaid = annualLeaveTotalAmountPaid
            self.scheduleOfAccrualDate = scheduleOfAccrualDate
        }
    }
}

extension Xero.Payroll.NZ.EmployeeLeaveType.ScheduleOfAccrual {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AnnuallyAfter6Months": .annuallyAfter6Months
            case "OnAnniversaryDate": .onAnniversaryDate
            case "PercentageOfGrossEarnings": .percentageOfGrossEarnings
            case "NoAccruals": .noAccruals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annuallyAfter6Months: "AnnuallyAfter6Months"
        case .onAnniversaryDate: "OnAnniversaryDate"
        case .percentageOfGrossEarnings: "PercentageOfGrossEarnings"
        case .noAccruals: "NoAccruals"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.EmployeeLeaveType {
    public enum ScheduleOfAccrual: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annuallyAfter6Months
        case onAnniversaryDate
        case percentageOfGrossEarnings
        case noAccruals
        case other(String)
    }
}
