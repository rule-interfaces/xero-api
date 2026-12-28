public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemError: Hashable, Sendable, JSON.Coded {
        public var type: Xero.Bank.Feeds.V2.ItemError.TypeValue?
        public var subtype: Xero.Bank.Feeds.V2.ItemError.Subtype?
        public var title: String?
        public var detail: String?
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountName")
        public var accountName: String?
        @Named("connectionId")
        public var connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            type: Xero.Bank.Feeds.V2.ItemError.TypeValue? = nil,
            subtype: Xero.Bank.Feeds.V2.ItemError.Subtype? = nil,
            title: String? = nil,
            detail: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountName: String? = nil,
            connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.type = type
            self.subtype = subtype
            self.title = title
            self.detail = detail
            self.accountId = accountId
            self.accountName = accountName
            self.connectionId = connectionId
        }
    }
}

extension Xero.Bank.Feeds.V2.ItemError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid-request": .invalidRequest
            case "invalid-application": .invalidApplication
            case "suspended-or-terminated-application": .suspendedOrTerminatedApplication
            case "invalid-organisation-bank-feeds": .invalidOrganisationBankFeeds
            case "invalid-organisation-multi-currency": .invalidOrganisationMultiCurrency
            case "invalid-feed-connection-for-organisation": .invalidFeedConnectionForOrganisation
            case "invalid-user-role": .invalidUserRole
            case "invalid-account-token": .invalidAccountToken
            case "missing-identifying-fields": .missingIdentifyingFields
            case "invalid-country-specified": .invalidCountrySpecified
            case "account-not-valid": .accountNotValid
            case "feed-already-connected-in-current-organisation": .feedAlreadyConnectedInCurrentOrganisation
            case "account-name-already-exists": .accountNameAlreadyExists
            case "bank-feed-not-found": .bankFeedNotFound
            case "feed-not-found-or-already-deleted": .feedNotFoundOrAlreadyDeleted
            case "partial-failure-new-account-creation": .partialFailureNewAccountCreation
            case "partial-failure-previous-connection-deletion": .partialFailurePreviousConnectionDeletion
            case "partial-failure-connection-creation": .partialFailureConnectionCreation
            case "partial-failure-connection-deletion": .partialFailureConnectionDeletion
            case "partial-failure-new-account-existence-not-confirmed": .partialFailureNewAccountExistenceNotConfirmed
            case "too-many-requests": .tooManyRequests
            case "internal-error": .internalError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidRequest: "invalid-request"
        case .invalidApplication: "invalid-application"
        case .suspendedOrTerminatedApplication: "suspended-or-terminated-application"
        case .invalidOrganisationBankFeeds: "invalid-organisation-bank-feeds"
        case .invalidOrganisationMultiCurrency: "invalid-organisation-multi-currency"
        case .invalidFeedConnectionForOrganisation: "invalid-feed-connection-for-organisation"
        case .invalidUserRole: "invalid-user-role"
        case .invalidAccountToken: "invalid-account-token"
        case .missingIdentifyingFields: "missing-identifying-fields"
        case .invalidCountrySpecified: "invalid-country-specified"
        case .accountNotValid: "account-not-valid"
        case .feedAlreadyConnectedInCurrentOrganisation: "feed-already-connected-in-current-organisation"
        case .accountNameAlreadyExists: "account-name-already-exists"
        case .bankFeedNotFound: "bank-feed-not-found"
        case .feedNotFoundOrAlreadyDeleted: "feed-not-found-or-already-deleted"
        case .partialFailureNewAccountCreation: "partial-failure-new-account-creation"
        case .partialFailurePreviousConnectionDeletion: "partial-failure-previous-connection-deletion"
        case .partialFailureConnectionCreation: "partial-failure-connection-creation"
        case .partialFailureConnectionDeletion: "partial-failure-connection-deletion"
        case .partialFailureNewAccountExistenceNotConfirmed: "partial-failure-new-account-existence-not-confirmed"
        case .tooManyRequests: "too-many-requests"
        case .internalError: "internal-error"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.V2.ItemError.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connection-phase-failed": .connectionPhaseFailed
            case "deletion-phase-failed": .deletionPhaseFailed
            case "deletion-phase-not-confirmed": .deletionPhaseNotConfirmed
            case "connection-existence-not-confirmed": .connectionExistenceNotConfirmed
            case "connection-exists-without-feed-connection": .connectionExistsWithoutFeedConnection
            case "feed-connection-existence-not-confirmed-can-check-or-retry": .feedConnectionExistenceNotConfirmedCanCheckOrRetry
            case "check-accounts-or-prompt-user-retry": .checkAccountsOrPromptUserRetry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connectionPhaseFailed: "connection-phase-failed"
        case .deletionPhaseFailed: "deletion-phase-failed"
        case .deletionPhaseNotConfirmed: "deletion-phase-not-confirmed"
        case .connectionExistenceNotConfirmed: "connection-existence-not-confirmed"
        case .connectionExistsWithoutFeedConnection: "connection-exists-without-feed-connection"
        case .feedConnectionExistenceNotConfirmedCanCheckOrRetry: "feed-connection-existence-not-confirmed-can-check-or-retry"
        case .checkAccountsOrPromptUserRetry: "check-accounts-or-prompt-user-retry"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.V2.ItemError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidRequest
        case invalidApplication
        case suspendedOrTerminatedApplication
        case invalidOrganisationBankFeeds
        case invalidOrganisationMultiCurrency
        case invalidFeedConnectionForOrganisation
        case invalidUserRole
        case invalidAccountToken
        case missingIdentifyingFields
        case invalidCountrySpecified
        case accountNotValid
        case feedAlreadyConnectedInCurrentOrganisation
        case accountNameAlreadyExists
        case bankFeedNotFound
        case feedNotFoundOrAlreadyDeleted
        case partialFailureNewAccountCreation
        case partialFailurePreviousConnectionDeletion
        case partialFailureConnectionCreation
        case partialFailureConnectionDeletion
        case partialFailureNewAccountExistenceNotConfirmed
        case tooManyRequests
        case internalError
        case other(String)
    }
}

extension Xero.Bank.Feeds.V2.ItemError {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectionPhaseFailed
        case deletionPhaseFailed
        case deletionPhaseNotConfirmed
        case connectionExistenceNotConfirmed
        case connectionExistsWithoutFeedConnection
        case feedConnectionExistenceNotConfirmedCanCheckOrRetry
        case checkAccountsOrPromptUserRetry
        case other(String)
    }
}
