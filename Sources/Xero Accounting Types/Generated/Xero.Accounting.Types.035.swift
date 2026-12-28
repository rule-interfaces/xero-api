public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedTransaction: Hashable, Sendable, JSON.Coded {
        @Named("SourceTransactionID")
        public var sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("SourceLineItemID")
        public var sourceLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ContactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TargetTransactionID")
        public var targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TargetLineItemID")
        public var targetLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("LinkedTransactionID")
        public var linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Status")
        public var status: Xero.Accounting.LinkedTransaction.Status?
        @Named("Type")
        public var type: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("SourceTransactionTypeCode")
        public var sourceTransactionTypeCode: Xero.Accounting.LinkedTransaction.SourceTransactionTypeCode?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            sourceTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetLineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            linkedTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: Xero.Accounting.LinkedTransaction.Status? = nil,
            type: String? = nil,
            updatedDateUtc: String? = nil,
            sourceTransactionTypeCode: Xero.Accounting.LinkedTransaction.SourceTransactionTypeCode? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.sourceTransactionId = sourceTransactionId
            self.sourceLineItemId = sourceLineItemId
            self.contactId = contactId
            self.targetTransactionId = targetTransactionId
            self.targetLineItemId = targetLineItemId
            self.linkedTransactionId = linkedTransactionId
            self.status = status
            self.type = type
            self.updatedDateUtc = updatedDateUtc
            self.sourceTransactionTypeCode = sourceTransactionTypeCode
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Accounting.LinkedTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DRAFT": .draft
            case "ONDRAFT": .ondraft
            case "BILLED": .billed
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .draft: "DRAFT"
        case .ondraft: "ONDRAFT"
        case .billed: "BILLED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.LinkedTransaction.SourceTransactionTypeCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCPAY": .accpay
            case "SPEND": .spend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accpay: "ACCPAY"
        case .spend: "SPEND"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.LinkedTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case draft
        case ondraft
        case billed
        case voided
        case other(String)
    }
}

extension Xero.Accounting.LinkedTransaction {
    public enum SourceTransactionTypeCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accpay
        case spend
        case other(String)
    }
}
