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
public import Xero_Accounting_Types

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var history: XeroAccountingContracts2.Payments.History { get }
            func list(
                _ query: XeroAccountingContracts2.Payments.Request.ListQuery,
                _ headers: XeroAccountingContracts2.Payments.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments
            func create(
                _ headers: XeroAccountingContracts2.Payments.Request.CreateHeaders2,
                _ request: XeroAccountingContracts2.Payments.Request.CreateHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments
            func create(
                _ query: XeroAccountingContracts2.Payments.Request.CreateQuery2,
                _ headers: XeroAccountingContracts2.Payments.Request.CreateQueryHeaders,
                _ request: XeroAccountingContracts2.Payments.Request.CreateQuery
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments
            func get(paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments
            func delete(
                paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.Payments.Request.DeleteHeaders,
                _ request: XeroAccountingContracts2.Payments.Request.Delete
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Payments
        }
    }
}

extension XeroAccountingContracts2.Payments: HTTP.Interface {}

extension XeroAccountingContracts2.Payments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Payments"
        HTTP.Query.form(XeroAccountingContracts2.Payments.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Payments.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.Payments.CreateHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Payments"
        HTTP.Header.record(XeroAccountingContracts2.Payments.Request.CreateHeaders2.self)
        HTTP.Body.json(XeroAccountingContracts2.Payments.Request.CreateHeaders.self)
    }
}

extension XeroAccountingContracts2.Payments.CreateQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Payments"
        HTTP.Query.form(XeroAccountingContracts2.Payments.Request.CreateQuery2.self)
        HTTP.Header.record(XeroAccountingContracts2.Payments.Request.CreateQueryHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Payments.Request.CreateQuery.self)
    }
}

extension XeroAccountingContracts2.Payments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.Payments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.Payments.Request.DeleteHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Payments.Request.Delete.self)
    }
}

extension XeroAccountingContracts2.Payments {
    public enum Request {}
}

extension XeroAccountingContracts2.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    public struct CreateHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateHeaders: Hashable, Sendable, JSON.Coded {
        @Named("Invoice")
        public var invoice: Xero.Accounting.Invoice?
        @Named("CreditNote")
        public var creditNote: Xero.Accounting.CreditNote?
        @Named("Prepayment")
        public var prepayment: Xero.Accounting.Prepayment?
        @Named("Overpayment")
        public var overpayment: Xero.Accounting.Overpayment?
        @Named("InvoiceNumber")
        public var invoiceNumber: String?
        @Named("CreditNoteNumber")
        public var creditNoteNumber: String?
        @Named("BatchPayment")
        public var batchPayment: Xero.Accounting.BatchPayment?
        @Named("Account")
        public var account: Xero.Accounting.Account?
        @Named("Code")
        public var code: String?
        @Named("Date")
        public var date: String?
        @Named("CurrencyRate")
        public var currencyRate: Double?
        @Named("Amount")
        public var amount: Double?
        @Named("BankAmount")
        public var bankAmount: Double?
        @Named("Reference")
        public var reference: String?
        @Named("IsReconciled")
        public var isReconciled: Bool?
        @Named("Status")
        public var status: XeroAccountingContracts2.Payments.Request.CreateHeaders.Status?
        @Named("PaymentType")
        public var paymentType: XeroAccountingContracts2.Payments.Request.CreateHeaders.PaymentType?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: String?
        @Named("PaymentID")
        public var paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("BatchPaymentID")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("BankAccountNumber")
        public var bankAccountNumber: String?
        @Named("Particulars")
        public var particulars: String?
        @Named("Details")
        public var details: String?
        @Named("HasAccount")
        public var hasAccount: Bool?
        @Named("HasValidationErrors")
        public var hasValidationErrors: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?

        @inline(never)
        public init(
            invoice: Xero.Accounting.Invoice? = nil,
            creditNote: Xero.Accounting.CreditNote? = nil,
            prepayment: Xero.Accounting.Prepayment? = nil,
            overpayment: Xero.Accounting.Overpayment? = nil,
            invoiceNumber: String? = nil,
            creditNoteNumber: String? = nil,
            batchPayment: Xero.Accounting.BatchPayment? = nil,
            account: Xero.Accounting.Account? = nil,
            code: String? = nil,
            date: String? = nil,
            currencyRate: Double? = nil,
            amount: Double? = nil,
            bankAmount: Double? = nil,
            reference: String? = nil,
            isReconciled: Bool? = nil,
            status: XeroAccountingContracts2.Payments.Request.CreateHeaders.Status? = nil,
            paymentType: XeroAccountingContracts2.Payments.Request.CreateHeaders.PaymentType? = nil,
            updatedDateUtc: String? = nil,
            updatedDateUtcString: String? = nil,
            paymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            bankAccountNumber: String? = nil,
            particulars: String? = nil,
            details: String? = nil,
            hasAccount: Bool? = nil,
            hasValidationErrors: Bool? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            warnings: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.invoice = invoice
            self.creditNote = creditNote
            self.prepayment = prepayment
            self.overpayment = overpayment
            self.invoiceNumber = invoiceNumber
            self.creditNoteNumber = creditNoteNumber
            self.batchPayment = batchPayment
            self.account = account
            self.code = code
            self.date = date
            self.currencyRate = currencyRate
            self.amount = amount
            self.bankAmount = bankAmount
            self.reference = reference
            self.isReconciled = isReconciled
            self.status = status
            self.paymentType = paymentType
            self.updatedDateUtc = updatedDateUtc
            self.updatedDateUtcString = updatedDateUtcString
            self.paymentId = paymentId
            self.batchPaymentId = batchPaymentId
            self.bankAccountNumber = bankAccountNumber
            self.particulars = particulars
            self.details = details
            self.hasAccount = hasAccount
            self.hasValidationErrors = hasValidationErrors
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
            self.warnings = warnings
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery2: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    public struct CreateQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQuery: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Payments")
        public var payments: [Xero.Accounting.Payment]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, payments: [Xero.Accounting.Payment]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.payments = payments
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Payments.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders2 {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORISED": .authorised
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "AUTHORISED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCRECPAYMENT": .accrecpayment
            case "ACCPAYPAYMENT": .accpaypayment
            case "ARCREDITPAYMENT": .arcreditpayment
            case "APCREDITPAYMENT": .apcreditpayment
            case "AROVERPAYMENTPAYMENT": .aroverpaymentpayment
            case "ARPREPAYMENTPAYMENT": .arprepaymentpayment
            case "APPREPAYMENTPAYMENT": .apprepaymentpayment
            case "APOVERPAYMENTPAYMENT": .apoverpaymentpayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accrecpayment: "ACCRECPAYMENT"
        case .accpaypayment: "ACCPAYPAYMENT"
        case .arcreditpayment: "ARCREDITPAYMENT"
        case .apcreditpayment: "APCREDITPAYMENT"
        case .aroverpaymentpayment: "AROVERPAYMENTPAYMENT"
        case .arprepaymentpayment: "ARPREPAYMENTPAYMENT"
        case .apprepaymentpayment: "APPREPAYMENTPAYMENT"
        case .apoverpaymentpayment: "APOVERPAYMENTPAYMENT"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case deleted
        case other(String)
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateHeaders {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accrecpayment
        case accpaypayment
        case arcreditpayment
        case apcreditpayment
        case aroverpaymentpayment
        case arprepaymentpayment
        case apprepaymentpayment
        case apoverpaymentpayment
        case other(String)
    }
}

extension XeroAccountingContracts2.Payments.Request.CreateQueryHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Payments.Request.CreateQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Payments.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Payments.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
