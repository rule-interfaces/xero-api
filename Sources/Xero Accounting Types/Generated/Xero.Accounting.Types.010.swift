public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransaction: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Accounting.BankTransaction.TypeValue
        @Named("LineItems")
        public var lineItems: [Xero.Accounting.LineItem]
        @Named("BankAccount")
        public var bankAccount: Xero.Accounting.Account
        @Named("Contact")
        public var contact: Xero.Accounting.Contact?
        @Named("IsReconciled")
        public var isReconciled: Bool?
        @Named("Date")
        public var date: String?
        @Named("Reference")
        public var reference: String?
        @Named("CurrencyCode")
        public var currencyCode: Xero.Accounting.BankTransaction.CurrencyCode?
        @Named("CurrencyRate")
        public var currencyRate: Double?
        @Named("Url")
        public var url: String?
        @Named("Status")
        public var status: Xero.Accounting.BankTransaction.Status?
        @Named("LineAmountTypes")
        public var lineAmountTypes: Xero.Accounting.BankTransaction.LineAmountTypes?
        @Named("SubTotal")
        public var subTotal: Double?
        @Named("TotalTax")
        public var totalTax: Double?
        @Named("Total")
        public var total: Double?
        @Named("BankTransactionID")
        public var bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PrepaymentID")
        public var prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("OverpaymentID")
        public var overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        @inline(never)
        public init(
            type: Xero.Accounting.BankTransaction.TypeValue,
            lineItems: [Xero.Accounting.LineItem],
            bankAccount: Xero.Accounting.Account,
            contact: Xero.Accounting.Contact? = nil,
            isReconciled: Bool? = nil,
            date: String? = nil,
            reference: String? = nil,
            currencyCode: Xero.Accounting.BankTransaction.CurrencyCode? = nil,
            currencyRate: Double? = nil,
            url: String? = nil,
            status: Xero.Accounting.BankTransaction.Status? = nil,
            lineAmountTypes: Xero.Accounting.BankTransaction.LineAmountTypes? = nil,
            subTotal: Double? = nil,
            totalTax: Double? = nil,
            total: Double? = nil,
            bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            prepaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: String? = nil,
            hasAttachments: Bool? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.type = type
            self.lineItems = lineItems
            self.bankAccount = bankAccount
            self.contact = contact
            self.isReconciled = isReconciled
            self.date = date
            self.reference = reference
            self.currencyCode = currencyCode
            self.currencyRate = currencyRate
            self.url = url
            self.status = status
            self.lineAmountTypes = lineAmountTypes
            self.subTotal = subTotal
            self.totalTax = totalTax
            self.total = total
            self.bankTransactionId = bankTransactionId
            self.prepaymentId = prepaymentId
            self.overpaymentId = overpaymentId
            self.updatedDateUtc = updatedDateUtc
            self.hasAttachments = hasAttachments
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Accounting.BankTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECEIVE": .receive
            case "RECEIVE-OVERPAYMENT": .receiveOverpayment
            case "RECEIVE-PREPAYMENT": .receivePrepayment
            case "SPEND": .spend
            case "SPEND-OVERPAYMENT": .spendOverpayment
            case "SPEND-PREPAYMENT": .spendPrepayment
            case "RECEIVE-TRANSFER": .receiveTransfer
            case "SPEND-TRANSFER": .spendTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .receive: "RECEIVE"
        case .receiveOverpayment: "RECEIVE-OVERPAYMENT"
        case .receivePrepayment: "RECEIVE-PREPAYMENT"
        case .spend: "SPEND"
        case .spendOverpayment: "SPEND-OVERPAYMENT"
        case .spendPrepayment: "SPEND-PREPAYMENT"
        case .receiveTransfer: "RECEIVE-TRANSFER"
        case .spendTransfer: "SPEND-TRANSFER"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.BankTransaction.CurrencyCode {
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

extension Xero.Accounting.BankTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORISED": .authorised
            case "DELETED": .deleted
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "AUTHORISED"
        case .deleted: "DELETED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.BankTransaction.LineAmountTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Exclusive": .exclusive
            case "Inclusive": .inclusive
            case "NoTax": .noTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "Exclusive"
        case .inclusive: "Inclusive"
        case .noTax: "NoTax"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.BankTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case receive
        case receiveOverpayment
        case receivePrepayment
        case spend
        case spendOverpayment
        case spendPrepayment
        case receiveTransfer
        case spendTransfer
        case other(String)
    }
}

extension Xero.Accounting.BankTransaction {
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

extension Xero.Accounting.BankTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case deleted
        case voided
        case other(String)
    }
}

extension Xero.Accounting.BankTransaction {
    public enum LineAmountTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case noTax
        case other(String)
    }
}
