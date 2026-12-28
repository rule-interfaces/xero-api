public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statement: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("feedConnectionId")
        public var feedConnectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: Xero.Bank.Feeds.Statement.Status?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("startBalance")
        public var startBalance: Xero.Bank.Feeds.StartBalance?
        @Named("endBalance")
        public var endBalance: Xero.Bank.Feeds.EndBalance?
        @Named("statementLines")
        public var statementLines: [Xero.Bank.Feeds.StatementLine]?
        public var errors: [Xero.Bank.Feeds.Error]?
        @Named("statementLineCount")
        public var statementLineCount: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feedConnectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: Xero.Bank.Feeds.Statement.Status? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            startBalance: Xero.Bank.Feeds.StartBalance? = nil,
            endBalance: Xero.Bank.Feeds.EndBalance? = nil,
            statementLines: [Xero.Bank.Feeds.StatementLine]? = nil,
            errors: [Xero.Bank.Feeds.Error]? = nil,
            statementLineCount: Int64? = nil
        ) {
            self.id = id
            self.feedConnectionId = feedConnectionId
            self.status = status
            self.startDate = startDate
            self.endDate = endDate
            self.startBalance = startBalance
            self.endBalance = endBalance
            self.statementLines = statementLines
            self.errors = errors
            self.statementLineCount = statementLineCount
        }
    }
}

extension Xero.Bank.Feeds.Statement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "REJECTED": .rejected
            case "DELIVERED": .delivered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .delivered: "DELIVERED"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.Statement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case rejected
        case delivered
        case other(String)
    }
}
