public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeEntry: Hashable, Sendable, JSON.Coded {
        @Named("timeEntryId")
        public var timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("userId")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("projectId")
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("taskId")
        public var taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("dateUtc")
        public var dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnteredUtc")
        public var dateEnteredUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var description: String?
        public var status: Xero.Projects.TimeEntry.Status?

        public init(
            timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnteredUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            description: String? = nil,
            status: Xero.Projects.TimeEntry.Status? = nil
        ) {
            self.timeEntryId = timeEntryId
            self.userId = userId
            self.projectId = projectId
            self.taskId = taskId
            self.dateUtc = dateUtc
            self.dateEnteredUtc = dateEnteredUtc
            self.duration = duration
            self.description = description
            self.status = status
        }
    }
}

extension Xero.Projects.TimeEntry.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "LOCKED": .locked
            case "INVOICED": .invoiced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .locked: "LOCKED"
        case .invoiced: "INVOICED"
        case .other(let value): value
        }
    }
}

extension Xero.Projects.TimeEntry {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case locked
        case invoiced
        case other(String)
    }
}
