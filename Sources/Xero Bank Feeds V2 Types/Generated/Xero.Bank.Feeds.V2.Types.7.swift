public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkFeedConnectionResult: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountToken")
        public var accountToken: String?
        public var status: Xero.Bank.Feeds.V2.BulkFeedConnectionResult.Status?
        @Named("statusCode")
        public var statusCode: Int32?
        public var error: Xero.Bank.Feeds.V2.ItemError?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: String? = nil,
            status: Xero.Bank.Feeds.V2.BulkFeedConnectionResult.Status? = nil,
            statusCode: Int32? = nil,
            error: Xero.Bank.Feeds.V2.ItemError? = nil
        ) {
            self.id = id
            self.accountToken = accountToken
            self.status = status
            self.statusCode = statusCode
            self.error = error
        }
    }
}

extension Xero.Bank.Feeds.V2.BulkFeedConnectionResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "REJECTED": .rejected
            case "PARTIAL_FAILURE": .partialFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .rejected: "REJECTED"
        case .partialFailure: "PARTIAL_FAILURE"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.V2.BulkFeedConnectionResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case rejected
        case partialFailure
        case other(String)
    }
}
