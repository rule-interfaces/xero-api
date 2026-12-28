public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Files_Types

extension XeroFilesContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Associations: Associations.Interface, Sendable {
        public protocol Interface {
            func list(fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure) -> [Xero.Files.Association]
            func create(
                fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroFilesContracts.API.Files.Associations.Request.CreateHeaders,
                _ request: XeroFilesContracts.API.Files.Associations.Request.Create
            ) async throws(Xero.Files.Failure) -> Xero.Files.Association
            func delete(fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure)
        }
    }
}

extension XeroFilesContracts.API.Files.Associations: HTTP.Interface {}

extension XeroFilesContracts.API.Files.Associations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Associations"
    }
}

extension XeroFilesContracts.API.Files.Associations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Associations"
        HTTP.Header.record(XeroFilesContracts.API.Files.Associations.Request.CreateHeaders.self)
        HTTP.Body.json(XeroFilesContracts.API.Files.Associations.Request.Create.self)
    }
}

extension XeroFilesContracts.API.Files.Associations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Associations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroFilesContracts.API.Files.Associations {
    public enum Request {}
}

extension XeroFilesContracts.API.Files.Associations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Associations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var objectGroup: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectGroup?
        @Named("ObjectType")
        public var objectType: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectType?

        public init(
            sendWithObject: Bool? = nil,
            name: String? = nil,
            size: Int64? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            associationDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            objectGroup: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectGroup? = nil,
            objectType: XeroFilesContracts.API.Files.Associations.Request.Create.ObjectType? = nil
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

extension XeroFilesContracts.API.Files.Associations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Files.Associations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Associations.Request.Create.ObjectGroup {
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

extension XeroFilesContracts.API.Files.Associations.Request.Create.ObjectType {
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

extension XeroFilesContracts.API.Files.Associations.Request.Create {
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

extension XeroFilesContracts.API.Files.Associations.Request.Create {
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
