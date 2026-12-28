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

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var attachments: XeroAccountingContracts1.Accounts.Attachments { get }
            func list(
                _ query: XeroAccountingContracts1.Accounts.Request.ListQuery,
                _ headers: XeroAccountingContracts1.Accounts.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts
            func create(
                _ headers: XeroAccountingContracts1.Accounts.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.Accounts.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts
            func get(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts
            func update(
                accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.Accounts.Request.UpdateHeaders,
                _ request: XeroAccountingContracts1.Accounts.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts
            func delete(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Accounts
        }
    }
}

extension XeroAccountingContracts1.Accounts: HTTP.Interface {}

extension XeroAccountingContracts1.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Accounts"
        HTTP.Query.form(XeroAccountingContracts1.Accounts.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts1.Accounts.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts1.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Accounts"
        HTTP.Header.record(XeroAccountingContracts1.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Accounts.Request.Create.self)
    }
}

extension XeroAccountingContracts1.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/Accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts1.Accounts.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.Accounts.Request.Update.self)
    }
}

extension XeroAccountingContracts1.Accounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/Accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts1.Accounts {
    public enum Request {}
}

extension XeroAccountingContracts1.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?

        public init(where: String? = nil, order: String? = nil) {
            self.`where` = `where`
            self.order = order
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Code")
        public var code: String?
        @Named("Name")
        public var name: String?
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Type")
        public var type: XeroAccountingContracts1.Accounts.Request.Create.TypeValue?
        @Named("BankAccountNumber")
        public var bankAccountNumber: String?
        @Named("Status")
        public var status: XeroAccountingContracts1.Accounts.Request.Create.Status?
        @Named("Description")
        public var description: String?
        @Named("BankAccountType")
        public var bankAccountType: XeroAccountingContracts1.Accounts.Request.Create.BankAccountType?
        @Named("CurrencyCode")
        public var currencyCode: XeroAccountingContracts1.Accounts.Request.Create.CurrencyCode?
        @Named("TaxType")
        public var taxType: String?
        @Named("EnablePaymentsToAccount")
        public var enablePaymentsToAccount: Bool?
        @Named("ShowInExpenseClaims")
        public var showInExpenseClaims: Bool?
        @Named("Class")
        public var `class`: XeroAccountingContracts1.Accounts.Request.Create.Class?
        @Named("SystemAccount")
        public var systemAccount: XeroAccountingContracts1.Accounts.Request.Create.SystemAccount?
        @Named("ReportingCode")
        public var reportingCode: String?
        @Named("ReportingCodeName")
        public var reportingCodeName: String?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("CreatedDateUTC")
        public var createdDateUtc: String?
        @Named("AddToWatchlist")
        public var addToWatchlist: Bool?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            code: String? = nil,
            name: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: XeroAccountingContracts1.Accounts.Request.Create.TypeValue? = nil,
            bankAccountNumber: String? = nil,
            status: XeroAccountingContracts1.Accounts.Request.Create.Status? = nil,
            description: String? = nil,
            bankAccountType: XeroAccountingContracts1.Accounts.Request.Create.BankAccountType? = nil,
            currencyCode: XeroAccountingContracts1.Accounts.Request.Create.CurrencyCode? = nil,
            taxType: String? = nil,
            enablePaymentsToAccount: Bool? = nil,
            showInExpenseClaims: Bool? = nil,
            class: XeroAccountingContracts1.Accounts.Request.Create.Class? = nil,
            systemAccount: XeroAccountingContracts1.Accounts.Request.Create.SystemAccount? = nil,
            reportingCode: String? = nil,
            reportingCodeName: String? = nil,
            hasAttachments: Bool? = nil,
            updatedDateUtc: String? = nil,
            createdDateUtc: String? = nil,
            addToWatchlist: Bool? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.code = code
            self.name = name
            self.accountId = accountId
            self.type = type
            self.bankAccountNumber = bankAccountNumber
            self.status = status
            self.description = description
            self.bankAccountType = bankAccountType
            self.currencyCode = currencyCode
            self.taxType = taxType
            self.enablePaymentsToAccount = enablePaymentsToAccount
            self.showInExpenseClaims = showInExpenseClaims
            self.`class` = `class`
            self.systemAccount = systemAccount
            self.reportingCode = reportingCode
            self.reportingCodeName = reportingCodeName
            self.hasAttachments = hasAttachments
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.addToWatchlist = addToWatchlist
            self.validationErrors = validationErrors
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Accounts")
        public var accounts: [Xero.Accounting.Account]?

        public init(accounts: [Xero.Accounting.Account]? = nil) {
            self.accounts = accounts
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Accounts.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Accounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CURRENT": .current
            case "CURRLIAB": .currliab
            case "DEPRECIATN": .depreciatn
            case "DIRECTCOSTS": .directcosts
            case "EQUITY": .equity
            case "EXPENSE": .expense
            case "FIXED": .fixed
            case "INVENTORY": .inventory
            case "LIABILITY": .liability
            case "NONCURRENT": .noncurrent
            case "OTHERINCOME": .otherincome
            case "OVERHEADS": .overheads
            case "PREPAYMENT": .prepayment
            case "REVENUE": .revenue
            case "SALES": .sales
            case "TERMLIAB": .termliab
            case "PAYG": .payg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .current: "CURRENT"
        case .currliab: "CURRLIAB"
        case .depreciatn: "DEPRECIATN"
        case .directcosts: "DIRECTCOSTS"
        case .equity: "EQUITY"
        case .expense: "EXPENSE"
        case .fixed: "FIXED"
        case .inventory: "INVENTORY"
        case .liability: "LIABILITY"
        case .noncurrent: "NONCURRENT"
        case .otherincome: "OTHERINCOME"
        case .overheads: "OVERHEADS"
        case .prepayment: "PREPAYMENT"
        case .revenue: "REVENUE"
        case .sales: "SALES"
        case .termliab: "TERMLIAB"
        case .payg: "PAYG"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.BankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CREDITCARD": .creditcard
            case "PAYPAL": .paypal
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .creditcard: "CREDITCARD"
        case .paypal: "PAYPAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.CurrencyCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AED": .aed
            case "AFN": .afn
            case "ALL": .all
            case "AMD": .amd
            case "ANG": .ang
            case "AOA": .aoa
            case "ARS": .ars
            case "AUD": .aud
            case "AWG": .awg
            case "AZN": .azn
            case "BAM": .bam
            case "BBD": .bbd
            case "BDT": .bdt
            case "BGN": .bgn
            case "BHD": .bhd
            case "BIF": .bif
            case "BMD": .bmd
            case "BND": .bnd
            case "BOB": .bob
            case "BRL": .brl
            case "BSD": .bsd
            case "BTN": .btn
            case "BWP": .bwp
            case "BYN": .byn
            case "BYR": .byr
            case "BZD": .bzd
            case "CAD": .cad
            case "CDF": .cdf
            case "CHF": .chf
            case "CLF": .clf
            case "CLP": .clp
            case "CNY": .cny
            case "COP": .cop
            case "CRC": .crc
            case "CUC": .cuc
            case "CUP": .cup
            case "CVE": .cve
            case "CZK": .czk
            case "DJF": .djf
            case "DKK": .dkk
            case "DOP": .dop
            case "DZD": .dzd
            case "EEK": .eek
            case "EGP": .egp
            case "ERN": .ern
            case "ETB": .etb
            case "EUR": .eur
            case "FJD": .fjd
            case "FKP": .fkp
            case "GBP": .gbp
            case "GEL": .gel
            case "GHS": .ghs
            case "GIP": .gip
            case "GMD": .gmd
            case "GNF": .gnf
            case "GTQ": .gtq
            case "GYD": .gyd
            case "HKD": .hkd
            case "HNL": .hnl
            case "HRK": .hrk
            case "HTG": .htg
            case "HUF": .huf
            case "IDR": .idr
            case "ILS": .ils
            case "INR": .inr
            case "IQD": .iqd
            case "IRR": .irr
            case "ISK": .isk
            case "JMD": .jmd
            case "JOD": .jod
            case "JPY": .jpy
            case "KES": .kes
            case "KGS": .kgs
            case "KHR": .khr
            case "KMF": .kmf
            case "KPW": .kpw
            case "KRW": .krw
            case "KWD": .kwd
            case "KYD": .kyd
            case "KZT": .kzt
            case "LAK": .lak
            case "LBP": .lbp
            case "LKR": .lkr
            case "LRD": .lrd
            case "LSL": .lsl
            case "LTL": .ltl
            case "LVL": .lvl
            case "LYD": .lyd
            case "MAD": .mad
            case "MDL": .mdl
            case "MGA": .mga
            case "MKD": .mkd
            case "MMK": .mmk
            case "MNT": .mnt
            case "MOP": .mop
            case "MRO": .mro
            case "MRU": .mru
            case "MUR": .mur
            case "MVR": .mvr
            case "MWK": .mwk
            case "MXN": .mxn
            case "MXV": .mxv
            case "MYR": .myr
            case "MZN": .mzn
            case "NAD": .nad
            case "NGN": .ngn
            case "NIO": .nio
            case "NOK": .nok
            case "NPR": .npr
            case "NZD": .nzd
            case "OMR": .omr
            case "PAB": .pab
            case "PEN": .pen
            case "PGK": .pgk
            case "PHP": .php
            case "PKR": .pkr
            case "PLN": .pln
            case "PYG": .pyg
            case "QAR": .qar
            case "RON": .ron
            case "RSD": .rsd
            case "RUB": .rub
            case "RWF": .rwf
            case "SAR": .sar
            case "SBD": .sbd
            case "SCR": .scr
            case "SDG": .sdg
            case "SEK": .sek
            case "SGD": .sgd
            case "SHP": .shp
            case "SKK": .skk
            case "SLE": .sle
            case "SLL": .sll
            case "SOS": .sos
            case "SRD": .srd
            case "STD": .std
            case "STN": .stn
            case "SVC": .svc
            case "SYP": .syp
            case "SZL": .szl
            case "THB": .thb
            case "TJS": .tjs
            case "TMT": .tmt
            case "TND": .tnd
            case "TOP": .top
            case "TRY": .`try`
            case "TTD": .ttd
            case "TWD": .twd
            case "TZS": .tzs
            case "UAH": .uah
            case "UGX": .ugx
            case "USD": .usd
            case "UYU": .uyu
            case "UZS": .uzs
            case "VEF": .vef
            case "VES": .ves
            case "VND": .vnd
            case "VUV": .vuv
            case "WST": .wst
            case "XAF": .xaf
            case "XCD": .xcd
            case "XOF": .xof
            case "XPF": .xpf
            case "YER": .yer
            case "ZAR": .zar
            case "ZMW": .zmw
            case "ZMK": .zmk
            case "ZWD": .zwd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aed: "AED"
        case .afn: "AFN"
        case .all: "ALL"
        case .amd: "AMD"
        case .ang: "ANG"
        case .aoa: "AOA"
        case .ars: "ARS"
        case .aud: "AUD"
        case .awg: "AWG"
        case .azn: "AZN"
        case .bam: "BAM"
        case .bbd: "BBD"
        case .bdt: "BDT"
        case .bgn: "BGN"
        case .bhd: "BHD"
        case .bif: "BIF"
        case .bmd: "BMD"
        case .bnd: "BND"
        case .bob: "BOB"
        case .brl: "BRL"
        case .bsd: "BSD"
        case .btn: "BTN"
        case .bwp: "BWP"
        case .byn: "BYN"
        case .byr: "BYR"
        case .bzd: "BZD"
        case .cad: "CAD"
        case .cdf: "CDF"
        case .chf: "CHF"
        case .clf: "CLF"
        case .clp: "CLP"
        case .cny: "CNY"
        case .cop: "COP"
        case .crc: "CRC"
        case .cuc: "CUC"
        case .cup: "CUP"
        case .cve: "CVE"
        case .czk: "CZK"
        case .djf: "DJF"
        case .dkk: "DKK"
        case .dop: "DOP"
        case .dzd: "DZD"
        case .eek: "EEK"
        case .egp: "EGP"
        case .ern: "ERN"
        case .etb: "ETB"
        case .eur: "EUR"
        case .fjd: "FJD"
        case .fkp: "FKP"
        case .gbp: "GBP"
        case .gel: "GEL"
        case .ghs: "GHS"
        case .gip: "GIP"
        case .gmd: "GMD"
        case .gnf: "GNF"
        case .gtq: "GTQ"
        case .gyd: "GYD"
        case .hkd: "HKD"
        case .hnl: "HNL"
        case .hrk: "HRK"
        case .htg: "HTG"
        case .huf: "HUF"
        case .idr: "IDR"
        case .ils: "ILS"
        case .inr: "INR"
        case .iqd: "IQD"
        case .irr: "IRR"
        case .isk: "ISK"
        case .jmd: "JMD"
        case .jod: "JOD"
        case .jpy: "JPY"
        case .kes: "KES"
        case .kgs: "KGS"
        case .khr: "KHR"
        case .kmf: "KMF"
        case .kpw: "KPW"
        case .krw: "KRW"
        case .kwd: "KWD"
        case .kyd: "KYD"
        case .kzt: "KZT"
        case .lak: "LAK"
        case .lbp: "LBP"
        case .lkr: "LKR"
        case .lrd: "LRD"
        case .lsl: "LSL"
        case .ltl: "LTL"
        case .lvl: "LVL"
        case .lyd: "LYD"
        case .mad: "MAD"
        case .mdl: "MDL"
        case .mga: "MGA"
        case .mkd: "MKD"
        case .mmk: "MMK"
        case .mnt: "MNT"
        case .mop: "MOP"
        case .mro: "MRO"
        case .mru: "MRU"
        case .mur: "MUR"
        case .mvr: "MVR"
        case .mwk: "MWK"
        case .mxn: "MXN"
        case .mxv: "MXV"
        case .myr: "MYR"
        case .mzn: "MZN"
        case .nad: "NAD"
        case .ngn: "NGN"
        case .nio: "NIO"
        case .nok: "NOK"
        case .npr: "NPR"
        case .nzd: "NZD"
        case .omr: "OMR"
        case .pab: "PAB"
        case .pen: "PEN"
        case .pgk: "PGK"
        case .php: "PHP"
        case .pkr: "PKR"
        case .pln: "PLN"
        case .pyg: "PYG"
        case .qar: "QAR"
        case .ron: "RON"
        case .rsd: "RSD"
        case .rub: "RUB"
        case .rwf: "RWF"
        case .sar: "SAR"
        case .sbd: "SBD"
        case .scr: "SCR"
        case .sdg: "SDG"
        case .sek: "SEK"
        case .sgd: "SGD"
        case .shp: "SHP"
        case .skk: "SKK"
        case .sle: "SLE"
        case .sll: "SLL"
        case .sos: "SOS"
        case .srd: "SRD"
        case .std: "STD"
        case .stn: "STN"
        case .svc: "SVC"
        case .syp: "SYP"
        case .szl: "SZL"
        case .thb: "THB"
        case .tjs: "TJS"
        case .tmt: "TMT"
        case .tnd: "TND"
        case .top: "TOP"
        case .`try`: "TRY"
        case .ttd: "TTD"
        case .twd: "TWD"
        case .tzs: "TZS"
        case .uah: "UAH"
        case .ugx: "UGX"
        case .usd: "USD"
        case .uyu: "UYU"
        case .uzs: "UZS"
        case .vef: "VEF"
        case .ves: "VES"
        case .vnd: "VND"
        case .vuv: "VUV"
        case .wst: "WST"
        case .xaf: "XAF"
        case .xcd: "XCD"
        case .xof: "XOF"
        case .xpf: "XPF"
        case .yer: "YER"
        case .zar: "ZAR"
        case .zmw: "ZMW"
        case .zmk: "ZMK"
        case .zwd: "ZWD"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.Class {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSET": .asset
            case "EQUITY": .equity
            case "EXPENSE": .expense
            case "LIABILITY": .liability
            case "REVENUE": .revenue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asset: "ASSET"
        case .equity: "EQUITY"
        case .expense: "EXPENSE"
        case .liability: "LIABILITY"
        case .revenue: "REVENUE"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create.SystemAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBTORS": .debtors
            case "CREDITORS": .creditors
            case "BANKCURRENCYGAIN": .bankcurrencygain
            case "GST": .gst
            case "GSTONIMPORTS": .gstonimports
            case "HISTORICAL": .historical
            case "REALISEDCURRENCYGAIN": .realisedcurrencygain
            case "RETAINEDEARNINGS": .retainedearnings
            case "ROUNDING": .rounding
            case "TRACKINGTRANSFERS": .trackingtransfers
            case "UNPAIDEXPCLM": .unpaidexpclm
            case "UNREALISEDCURRENCYGAIN": .unrealisedcurrencygain
            case "WAGEPAYABLES": .wagepayables
            case "CISASSETS": .cisassets
            case "CISASSET": .cisasset
            case "CISLABOUR": .cislabour
            case "CISLABOUREXPENSE": .cislabourexpense
            case "CISLABOURINCOME": .cislabourincome
            case "CISLIABILITY": .cisliability
            case "CISMATERIALS": .cismaterials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debtors: "DEBTORS"
        case .creditors: "CREDITORS"
        case .bankcurrencygain: "BANKCURRENCYGAIN"
        case .gst: "GST"
        case .gstonimports: "GSTONIMPORTS"
        case .historical: "HISTORICAL"
        case .realisedcurrencygain: "REALISEDCURRENCYGAIN"
        case .retainedearnings: "RETAINEDEARNINGS"
        case .rounding: "ROUNDING"
        case .trackingtransfers: "TRACKINGTRANSFERS"
        case .unpaidexpclm: "UNPAIDEXPCLM"
        case .unrealisedcurrencygain: "UNREALISEDCURRENCYGAIN"
        case .wagepayables: "WAGEPAYABLES"
        case .cisassets: "CISASSETS"
        case .cisasset: "CISASSET"
        case .cislabour: "CISLABOUR"
        case .cislabourexpense: "CISLABOUREXPENSE"
        case .cislabourincome: "CISLABOURINCOME"
        case .cisliability: "CISLIABILITY"
        case .cismaterials: "CISMATERIALS"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case current
        case currliab
        case depreciatn
        case directcosts
        case equity
        case expense
        case fixed
        case inventory
        case liability
        case noncurrent
        case otherincome
        case overheads
        case prepayment
        case revenue
        case sales
        case termliab
        case payg
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case creditcard
        case paypal
        case none
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum CurrencyCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aed
        case afn
        case all
        case amd
        case ang
        case aoa
        case ars
        case aud
        case awg
        case azn
        case bam
        case bbd
        case bdt
        case bgn
        case bhd
        case bif
        case bmd
        case bnd
        case bob
        case brl
        case bsd
        case btn
        case bwp
        case byn
        case byr
        case bzd
        case cad
        case cdf
        case chf
        case clf
        case clp
        case cny
        case cop
        case crc
        case cuc
        case cup
        case cve
        case czk
        case djf
        case dkk
        case dop
        case dzd
        case eek
        case egp
        case ern
        case etb
        case eur
        case fjd
        case fkp
        case gbp
        case gel
        case ghs
        case gip
        case gmd
        case gnf
        case gtq
        case gyd
        case hkd
        case hnl
        case hrk
        case htg
        case huf
        case idr
        case ils
        case inr
        case iqd
        case irr
        case isk
        case jmd
        case jod
        case jpy
        case kes
        case kgs
        case khr
        case kmf
        case kpw
        case krw
        case kwd
        case kyd
        case kzt
        case lak
        case lbp
        case lkr
        case lrd
        case lsl
        case ltl
        case lvl
        case lyd
        case mad
        case mdl
        case mga
        case mkd
        case mmk
        case mnt
        case mop
        case mro
        case mru
        case mur
        case mvr
        case mwk
        case mxn
        case mxv
        case myr
        case mzn
        case nad
        case ngn
        case nio
        case nok
        case npr
        case nzd
        case omr
        case pab
        case pen
        case pgk
        case php
        case pkr
        case pln
        case pyg
        case qar
        case ron
        case rsd
        case rub
        case rwf
        case sar
        case sbd
        case scr
        case sdg
        case sek
        case sgd
        case shp
        case skk
        case sle
        case sll
        case sos
        case srd
        case std
        case stn
        case svc
        case syp
        case szl
        case thb
        case tjs
        case tmt
        case tnd
        case top
        case `try`
        case ttd
        case twd
        case tzs
        case uah
        case ugx
        case usd
        case uyu
        case uzs
        case vef
        case ves
        case vnd
        case vuv
        case wst
        case xaf
        case xcd
        case xof
        case xpf
        case yer
        case zar
        case zmw
        case zmk
        case zwd
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum Class: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asset
        case equity
        case expense
        case liability
        case revenue
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.Create {
    public enum SystemAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debtors
        case creditors
        case bankcurrencygain
        case gst
        case gstonimports
        case historical
        case realisedcurrencygain
        case retainedearnings
        case rounding
        case trackingtransfers
        case unpaidexpclm
        case unrealisedcurrencygain
        case wagepayables
        case cisassets
        case cisasset
        case cislabour
        case cislabourexpense
        case cislabourincome
        case cisliability
        case cismaterials
        case other(String)
    }
}

extension XeroAccountingContracts1.Accounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.Accounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
