public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategory: Hashable, Sendable, JSON.Coded {
        @Named("employeeGroupsTrackingCategoryID")
        public var employeeGroupsTrackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("timesheetTrackingCategoryID")
        public var timesheetTrackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(employeeGroupsTrackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, timesheetTrackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.employeeGroupsTrackingCategoryId = employeeGroupsTrackingCategoryId
            self.timesheetTrackingCategoryId = timesheetTrackingCategoryId
        }
    }
}
