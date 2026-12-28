public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Association: Hashable, Sendable, JSON.Coded {
        @Named("SendWithObject")
        public var sendWithObject: Bool?
        @Named("Name")
        public var name: String?
        @Named("Size")
        public var size: Int64?
        @Named("CreatedDateUtc")
        public var createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("AssociationDateUtc")
        public var associationDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("FileId")
        public var fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ObjectId")
        public var objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ObjectGroup")
        public var objectGroup: Xero.Files.Association.ObjectGroup?
        @Named("ObjectType")
        public var objectType: Xero.Files.Association.ObjectType?

        public init(
            sendWithObject: Bool? = nil,
            name: String? = nil,
            size: Int64? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            associationDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            objectGroup: Xero.Files.Association.ObjectGroup? = nil,
            objectType: Xero.Files.Association.ObjectType? = nil
        ) {
            self.sendWithObject = sendWithObject
            self.name = name
            self.size = size
            self.createdDateUtc = createdDateUtc
            self.associationDateUtc = associationDateUtc
            self.fileId = fileId
            self.objectId = objectId
            self.objectGroup = objectGroup
            self.objectType = objectType
        }
    }
}

extension Xero.Files.Association.ObjectGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Account": .account
            case "BankTransaction": .bankTransaction
            case "Contact": .contact
            case "CreditNote": .creditNote
            case "Invoice": .invoice
            case "Item": .item
            case "ManualJournal": .manualJournal
            case "Overpayment": .overpayment
            case "Payment": .payment
            case "Prepayment": .prepayment
            case "Quote": .quote
            case "Receipt": .receipt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "Account"
        case .bankTransaction: "BankTransaction"
        case .contact: "Contact"
        case .creditNote: "CreditNote"
        case .invoice: "Invoice"
        case .item: "Item"
        case .manualJournal: "ManualJournal"
        case .overpayment: "Overpayment"
        case .payment: "Payment"
        case .prepayment: "Prepayment"
        case .quote: "Quote"
        case .receipt: "Receipt"
        case .other(let value): value
        }
    }
}

extension Xero.Files.Association.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Unknown": .unknown
            case "Accpay": .accpay
            case "AccPayCredit": .accPayCredit
            case "AccPayPayment": .accPayPayment
            case "AccRec": .accRec
            case "AccRecCredit": .accRecCredit
            case "AccRecPayment": .accRecPayment
            case "Adjustment": .adjustment
            case "ApCreditPayment": .apCreditPayment
            case "ApOverPayment": .apOverPayment
            case "ApOverPaymentPayment": .apOverPaymentPayment
            case "ApOverPaymentSourcePayment": .apOverPaymentSourcePayment
            case "ApPrepayment": .apPrepayment
            case "ApPrepaymentPayment": .apPrepaymentPayment
            case "ApPrepaymentSourcePayment": .apPrepaymentSourcePayment
            case "ArCreditPayment": .arCreditPayment
            case "ArOverPayment": .arOverPayment
            case "ArOverpaymentPayment": .arOverpaymentPayment
            case "ArOverpaymentSourcePayment": .arOverpaymentSourcePayment
            case "ArPrepayment": .arPrepayment
            case "ArPrepaymentPayment": .arPrepaymentPayment
            case "ArPrepaymentSourcePayment": .arPrepaymentSourcePayment
            case "CashPaid": .cashPaid
            case "CashRec": .cashRec
            case "ExpPayment": .expPayment
            case "ManJournal": .manJournal
            case "PurchaseOrder": .purchaseOrder
            case "Receipt": .receipt
            case "Transfer": .transfer
            case "Account": .account
            case "Contact": .contact
            case "Business": .business
            case "Employee": .employee
            case "Person": .person
            case "User": .user
            case "Org": .org
            case "FixedAsset": .fixedAsset
            case "PayRun": .payRun
            case "PriceListItem": .priceListItem
            case "Bank": .bank
            case "Current": .current
            case "Equity": .equity
            case "Expense": .expense
            case "Fixed": .fixed
            case "Liability": .liability
            case "Prepayment": .prepayment
            case "Revenue": .revenue
            case "Sales": .sales
            case "Overheads": .overheads
            case "Depreciatn": .depreciatn
            case "OtherIncome": .otherIncome
            case "DirectCosts": .directCosts
            case "Currliab": .currliab
            case "Termliab": .termliab
            case "NonCurrent": .nonCurrent
            case "SalesQuote": .salesQuote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "Unknown"
        case .accpay: "Accpay"
        case .accPayCredit: "AccPayCredit"
        case .accPayPayment: "AccPayPayment"
        case .accRec: "AccRec"
        case .accRecCredit: "AccRecCredit"
        case .accRecPayment: "AccRecPayment"
        case .adjustment: "Adjustment"
        case .apCreditPayment: "ApCreditPayment"
        case .apOverPayment: "ApOverPayment"
        case .apOverPaymentPayment: "ApOverPaymentPayment"
        case .apOverPaymentSourcePayment: "ApOverPaymentSourcePayment"
        case .apPrepayment: "ApPrepayment"
        case .apPrepaymentPayment: "ApPrepaymentPayment"
        case .apPrepaymentSourcePayment: "ApPrepaymentSourcePayment"
        case .arCreditPayment: "ArCreditPayment"
        case .arOverPayment: "ArOverPayment"
        case .arOverpaymentPayment: "ArOverpaymentPayment"
        case .arOverpaymentSourcePayment: "ArOverpaymentSourcePayment"
        case .arPrepayment: "ArPrepayment"
        case .arPrepaymentPayment: "ArPrepaymentPayment"
        case .arPrepaymentSourcePayment: "ArPrepaymentSourcePayment"
        case .cashPaid: "CashPaid"
        case .cashRec: "CashRec"
        case .expPayment: "ExpPayment"
        case .manJournal: "ManJournal"
        case .purchaseOrder: "PurchaseOrder"
        case .receipt: "Receipt"
        case .transfer: "Transfer"
        case .account: "Account"
        case .contact: "Contact"
        case .business: "Business"
        case .employee: "Employee"
        case .person: "Person"
        case .user: "User"
        case .org: "Org"
        case .fixedAsset: "FixedAsset"
        case .payRun: "PayRun"
        case .priceListItem: "PriceListItem"
        case .bank: "Bank"
        case .current: "Current"
        case .equity: "Equity"
        case .expense: "Expense"
        case .fixed: "Fixed"
        case .liability: "Liability"
        case .prepayment: "Prepayment"
        case .revenue: "Revenue"
        case .sales: "Sales"
        case .overheads: "Overheads"
        case .depreciatn: "Depreciatn"
        case .otherIncome: "OtherIncome"
        case .directCosts: "DirectCosts"
        case .currliab: "Currliab"
        case .termliab: "Termliab"
        case .nonCurrent: "NonCurrent"
        case .salesQuote: "SalesQuote"
        case .other(let value): value
        }
    }
}

extension Xero.Files.Association {
    public enum ObjectGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case bankTransaction
        case contact
        case creditNote
        case invoice
        case item
        case manualJournal
        case overpayment
        case payment
        case prepayment
        case quote
        case receipt
        case other(String)
    }
}

extension Xero.Files.Association {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case accpay
        case accPayCredit
        case accPayPayment
        case accRec
        case accRecCredit
        case accRecPayment
        case adjustment
        case apCreditPayment
        case apOverPayment
        case apOverPaymentPayment
        case apOverPaymentSourcePayment
        case apPrepayment
        case apPrepaymentPayment
        case apPrepaymentSourcePayment
        case arCreditPayment
        case arOverPayment
        case arOverpaymentPayment
        case arOverpaymentSourcePayment
        case arPrepayment
        case arPrepaymentPayment
        case arPrepaymentSourcePayment
        case cashPaid
        case cashRec
        case expPayment
        case manJournal
        case purchaseOrder
        case receipt
        case transfer
        case account
        case contact
        case business
        case employee
        case person
        case user
        case org
        case fixedAsset
        case payRun
        case priceListItem
        case bank
        case current
        case equity
        case expense
        case fixed
        case liability
        case prepayment
        case revenue
        case sales
        case overheads
        case depreciatn
        case otherIncome
        case directCosts
        case currliab
        case termliab
        case nonCurrent
        case salesQuote
        case other(String)
    }
}
