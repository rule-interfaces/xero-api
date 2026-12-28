public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("Accounts")
        public var accounts: [Xero.Payroll.AU.Account]?
        @Named("TrackingCategories")
        public var trackingCategories: Xero.Payroll.AU.Settings.TrackingCategories?
        @Named("DaysInPayrollYear")
        public var daysInPayrollYear: Int32?
        @Named("EmployeesAreSTP2")
        public var employeesAreStp2: Bool?

        public init(
            accounts: [Xero.Payroll.AU.Account]? = nil,
            trackingCategories: Xero.Payroll.AU.Settings.TrackingCategories? = nil,
            daysInPayrollYear: Int32? = nil,
            employeesAreStp2: Bool? = nil
        ) {
            self.accounts = accounts
            self.trackingCategories = trackingCategories
            self.daysInPayrollYear = daysInPayrollYear
            self.employeesAreStp2 = employeesAreStp2
        }
    }
}

extension Xero.Payroll.AU.Settings.TrackingCategories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeGroups: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingCategoryName")
        public var trackingCategoryName: String?

        public init(trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, trackingCategoryName: String? = nil) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingCategoryName = trackingCategoryName
        }
    }
}

extension Xero.Payroll.AU.Settings.TrackingCategories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetCategories: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingCategoryName")
        public var trackingCategoryName: String?

        public init(trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, trackingCategoryName: String? = nil) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingCategoryName = trackingCategoryName
        }
    }
}

extension Xero.Payroll.AU.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategories: Hashable, Sendable, JSON.Coded {
        @Named("EmployeeGroups")
        public var employeeGroups: Xero.Payroll.AU.Settings.TrackingCategories.EmployeeGroups?
        @Named("TimesheetCategories")
        public var timesheetCategories: Xero.Payroll.AU.Settings.TrackingCategories.TimesheetCategories?

        public init(employeeGroups: Xero.Payroll.AU.Settings.TrackingCategories.EmployeeGroups? = nil, timesheetCategories: Xero.Payroll.AU.Settings.TrackingCategories.TimesheetCategories? = nil) {
            self.employeeGroups = employeeGroups
            self.timesheetCategories = timesheetCategories
        }
    }
}
