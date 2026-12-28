public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var status: Int64?
        public var detail: String?
        public var type: Xero.Bank.Feeds.Error.TypeValue?

        public init(title: String? = nil, status: Int64? = nil, detail: String? = nil, type: Xero.Bank.Feeds.Error.TypeValue? = nil) {
            self.title = title
            self.status = status
            self.detail = detail
            self.type = type
        }
    }
}

extension Xero.Bank.Feeds.Error.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid-request": .invalidRequest
            case "invalid-application": .invalidApplication
            case "invalid-feed-connection": .invalidFeedConnection
            case "duplicate-statement": .duplicateStatement
            case "invalid-end-balance": .invalidEndBalance
            case "invalid-start-and-end-date": .invalidStartAndEndDate
            case "invalid-start-date": .invalidStartDate
            case "internal-error": .internalError
            case "feed-already-connected-in-current-organisation": .feedAlreadyConnectedInCurrentOrganisation
            case "invalid-end-date": .invalidEndDate
            case "statement-not-found": .statementNotFound
            case "feed-connected-in-different-organisation": .feedConnectedInDifferentOrganisation
            case "feed-already-connected-in-different-organisation": .feedAlreadyConnectedInDifferentOrganisation
            case "bank-feed-not-found": .bankFeedNotFound
            case "invalid-country-specified": .invalidCountrySpecified
            case "invalid-organisation-bank-feeds": .invalidOrganisationBankFeeds
            case "invalid-organisation-multi-currency": .invalidOrganisationMultiCurrency
            case "invalid-feed-connection-for-organisation": .invalidFeedConnectionForOrganisation
            case "invalid-user-role": .invalidUserRole
            case "account-not-valid": .accountNotValid
            case "feed-not-found-or-already-deleted": .feedNotFoundOrAlreadyDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidRequest: "invalid-request"
        case .invalidApplication: "invalid-application"
        case .invalidFeedConnection: "invalid-feed-connection"
        case .duplicateStatement: "duplicate-statement"
        case .invalidEndBalance: "invalid-end-balance"
        case .invalidStartAndEndDate: "invalid-start-and-end-date"
        case .invalidStartDate: "invalid-start-date"
        case .internalError: "internal-error"
        case .feedAlreadyConnectedInCurrentOrganisation: "feed-already-connected-in-current-organisation"
        case .invalidEndDate: "invalid-end-date"
        case .statementNotFound: "statement-not-found"
        case .feedConnectedInDifferentOrganisation: "feed-connected-in-different-organisation"
        case .feedAlreadyConnectedInDifferentOrganisation: "feed-already-connected-in-different-organisation"
        case .bankFeedNotFound: "bank-feed-not-found"
        case .invalidCountrySpecified: "invalid-country-specified"
        case .invalidOrganisationBankFeeds: "invalid-organisation-bank-feeds"
        case .invalidOrganisationMultiCurrency: "invalid-organisation-multi-currency"
        case .invalidFeedConnectionForOrganisation: "invalid-feed-connection-for-organisation"
        case .invalidUserRole: "invalid-user-role"
        case .accountNotValid: "account-not-valid"
        case .feedNotFoundOrAlreadyDeleted: "feed-not-found-or-already-deleted"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.Error {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidRequest
        case invalidApplication
        case invalidFeedConnection
        case duplicateStatement
        case invalidEndBalance
        case invalidStartAndEndDate
        case invalidStartDate
        case internalError
        case feedAlreadyConnectedInCurrentOrganisation
        case invalidEndDate
        case statementNotFound
        case feedConnectedInDifferentOrganisation
        case feedAlreadyConnectedInDifferentOrganisation
        case bankFeedNotFound
        case invalidCountrySpecified
        case invalidOrganisationBankFeeds
        case invalidOrganisationMultiCurrency
        case invalidFeedConnectionForOrganisation
        case invalidUserRole
        case accountNotValid
        case feedNotFoundOrAlreadyDeleted
        case other(String)
    }
}
