public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveType: Hashable, Sendable, JSON.Coded {
        @Named("IsQualifyingEarnings")
        public var isQualifyingEarnings: Bool
        @Named("Name")
        public var name: String?
        @Named("TypeOfUnits")
        public var typeOfUnits: String?
        @Named("LeaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("NormalEntitlement")
        public var normalEntitlement: Double?
        @Named("LeaveLoadingRate")
        public var leaveLoadingRate: Double?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("IsPaidLeave")
        public var isPaidLeave: Bool?
        @Named("ShowOnPayslip")
        public var showOnPayslip: Bool?
        @Named("CurrentRecord")
        public var currentRecord: Bool?
        @Named("LeaveCategoryCode")
        public var leaveCategoryCode: Xero.Payroll.AU.LeaveType.LeaveCategoryCode?
        @Named("SGCExempt")
        public var sgcExempt: Bool?

        public init(
            isQualifyingEarnings: Bool,
            name: String? = nil,
            typeOfUnits: String? = nil,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            normalEntitlement: Double? = nil,
            leaveLoadingRate: Double? = nil,
            updatedDateUtc: String? = nil,
            isPaidLeave: Bool? = nil,
            showOnPayslip: Bool? = nil,
            currentRecord: Bool? = nil,
            leaveCategoryCode: Xero.Payroll.AU.LeaveType.LeaveCategoryCode? = nil,
            sgcExempt: Bool? = nil
        ) {
            self.isQualifyingEarnings = isQualifyingEarnings
            self.name = name
            self.typeOfUnits = typeOfUnits
            self.leaveTypeId = leaveTypeId
            self.normalEntitlement = normalEntitlement
            self.leaveLoadingRate = leaveLoadingRate
            self.updatedDateUtc = updatedDateUtc
            self.isPaidLeave = isPaidLeave
            self.showOnPayslip = showOnPayslip
            self.currentRecord = currentRecord
            self.leaveCategoryCode = leaveCategoryCode
            self.sgcExempt = sgcExempt
        }
    }
}

extension Xero.Payroll.AU.LeaveType.LeaveCategoryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNUALLEAVE": .annualleave
            case "LONGSERVICELEAVE": .longserviceleave
            case "PERSONALSICKCARERSLEAVE": .personalsickcarersleave
            case "ROSTEREDDAYOFF": .rostereddayoff
            case "TIMEOFFINLIEU": .timeoffinlieu
            case "COMPASSIONATEANDBEREAVEMENTLEAVE": .compassionateandbereavementleave
            case "STUDYLEAVE": .studyleave
            case "FAMILYANDDOMESTICVIOLENCELEAVE": .familyanddomesticviolenceleave
            case "SPECIALPAIDLEAVE": .specialpaidleave
            case "COMMUNITYSERVICELEAVE": .communityserviceleave
            case "JURYDUTYLEAVE": .jurydutyleave
            case "DEFENCERESERVELEAVE": .defencereserveleave
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annualleave: "ANNUALLEAVE"
        case .longserviceleave: "LONGSERVICELEAVE"
        case .personalsickcarersleave: "PERSONALSICKCARERSLEAVE"
        case .rostereddayoff: "ROSTEREDDAYOFF"
        case .timeoffinlieu: "TIMEOFFINLIEU"
        case .compassionateandbereavementleave: "COMPASSIONATEANDBEREAVEMENTLEAVE"
        case .studyleave: "STUDYLEAVE"
        case .familyanddomesticviolenceleave: "FAMILYANDDOMESTICVIOLENCELEAVE"
        case .specialpaidleave: "SPECIALPAIDLEAVE"
        case .communityserviceleave: "COMMUNITYSERVICELEAVE"
        case .jurydutyleave: "JURYDUTYLEAVE"
        case .defencereserveleave: "DEFENCERESERVELEAVE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveType {
    public enum LeaveCategoryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annualleave
        case longserviceleave
        case personalsickcarersleave
        case rostereddayoff
        case timeoffinlieu
        case compassionateandbereavementleave
        case studyleave
        case familyanddomesticviolenceleave
        case specialpaidleave
        case communityserviceleave
        case jurydutyleave
        case defencereserveleave
        case other(String)
    }
}
