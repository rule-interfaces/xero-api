public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Accounting.Invoice.TypeValue?
        @Named("Contact")
        public var contact: Xero.Accounting.Contact?
        @Named("LineItems")
        public var lineItems: [Xero.Accounting.LineItem]?
        @Named("Date")
        public var date: String?
        @Named("DueDate")
        public var dueDate: String?
        @Named("LineAmountTypes")
        public var lineAmountTypes: Xero.Accounting.Invoice.LineAmountTypes?
        @Named("InvoiceNumber")
        public var invoiceNumber: String?
        @Named("Reference")
        public var reference: String?
        @Named("BrandingThemeID")
        public var brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Url")
        public var url: String?
        @Named("CurrencyCode")
        public var currencyCode: Xero.Accounting.Invoice.CurrencyCode?
        @Named("CurrencyRate")
        public var currencyRate: Double?
        @Named("Status")
        public var status: Xero.Accounting.Invoice.Status?
        @Named("SentToContact")
        public var sentToContact: Bool?
        @Named("ExpectedPaymentDate")
        public var expectedPaymentDate: String?
        @Named("PlannedPaymentDate")
        public var plannedPaymentDate: String?
        @Named("CISDeduction")
        public var cisDeduction: Double?
        @Named("CISRate")
        public var cisRate: Double?
        @Named("SubTotal")
        public var subTotal: Double?
        @Named("TotalTax")
        public var totalTax: Double?
        @Named("Total")
        public var total: Double?
        @Named("TotalDiscount")
        public var totalDiscount: Double?
        @Named("RoundingAmount")
        public var roundingAmount: Double?
        @Named("EnteredTotal")
        public var enteredTotal: Double?
        @Named("InvoiceID")
        public var invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("RepeatingInvoiceID")
        public var repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("IsDiscounted")
        public var isDiscounted: Bool?
        @Named("Payments")
        public var payments: [Xero.Accounting.Payment]?
        @Named("Prepayments")
        public var prepayments: [Xero.Accounting.Prepayment]?
        @Named("Overpayments")
        public var overpayments: [Xero.Accounting.Overpayment]?
        @Named("AmountDue")
        public var amountDue: Double?
        @Named("AmountPaid")
        public var amountPaid: Double?
        @Named("FullyPaidOnDate")
        public var fullyPaidOnDate: String?
        @Named("AmountCredited")
        public var amountCredited: Double?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: String?
        @Named("CreditNotes")
        public var creditNotes: [Xero.Accounting.CreditNote]?
        @Named("Attachments")
        public var attachments: [Xero.Accounting.Attachment]?
        @Named("HasErrors")
        public var hasErrors: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("InvoiceAddresses")
        public var invoiceAddresses: [Xero.Accounting.InvoiceAddress]?

        @inline(never)
        public init(
            type: Xero.Accounting.Invoice.TypeValue? = nil,
            contact: Xero.Accounting.Contact? = nil,
            lineItems: [Xero.Accounting.LineItem]? = nil,
            date: String? = nil,
            dueDate: String? = nil,
            lineAmountTypes: Xero.Accounting.Invoice.LineAmountTypes? = nil,
            invoiceNumber: String? = nil,
            reference: String? = nil,
            brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            url: String? = nil,
            currencyCode: Xero.Accounting.Invoice.CurrencyCode? = nil,
            currencyRate: Double? = nil,
            status: Xero.Accounting.Invoice.Status? = nil,
            sentToContact: Bool? = nil,
            expectedPaymentDate: String? = nil,
            plannedPaymentDate: String? = nil,
            cisDeduction: Double? = nil,
            cisRate: Double? = nil,
            subTotal: Double? = nil,
            totalTax: Double? = nil,
            total: Double? = nil,
            totalDiscount: Double? = nil,
            roundingAmount: Double? = nil,
            enteredTotal: Double? = nil,
            invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            hasAttachments: Bool? = nil,
            isDiscounted: Bool? = nil,
            payments: [Xero.Accounting.Payment]? = nil,
            prepayments: [Xero.Accounting.Prepayment]? = nil,
            overpayments: [Xero.Accounting.Overpayment]? = nil,
            amountDue: Double? = nil,
            amountPaid: Double? = nil,
            fullyPaidOnDate: String? = nil,
            amountCredited: Double? = nil,
            updatedDateUtc: String? = nil,
            updatedDateUtcString: String? = nil,
            creditNotes: [Xero.Accounting.CreditNote]? = nil,
            attachments: [Xero.Accounting.Attachment]? = nil,
            hasErrors: Bool? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            warnings: [Xero.Accounting.ValidationError]? = nil,
            invoiceAddresses: [Xero.Accounting.InvoiceAddress]? = nil
        ) {
            self.type = type
            self.contact = contact
            self.lineItems = lineItems
            self.date = date
            self.dueDate = dueDate
            self.lineAmountTypes = lineAmountTypes
            self.invoiceNumber = invoiceNumber
            self.reference = reference
            self.brandingThemeId = brandingThemeId
            self.url = url
            self.currencyCode = currencyCode
            self.currencyRate = currencyRate
            self.status = status
            self.sentToContact = sentToContact
            self.expectedPaymentDate = expectedPaymentDate
            self.plannedPaymentDate = plannedPaymentDate
            self.cisDeduction = cisDeduction
            self.cisRate = cisRate
            self.subTotal = subTotal
            self.totalTax = totalTax
            self.total = total
            self.totalDiscount = totalDiscount
            self.roundingAmount = roundingAmount
            self.enteredTotal = enteredTotal
            self.invoiceId = invoiceId
            self.repeatingInvoiceId = repeatingInvoiceId
            self.hasAttachments = hasAttachments
            self.isDiscounted = isDiscounted
            self.payments = payments
            self.prepayments = prepayments
            self.overpayments = overpayments
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.fullyPaidOnDate = fullyPaidOnDate
            self.amountCredited = amountCredited
            self.updatedDateUtc = updatedDateUtc
            self.updatedDateUtcString = updatedDateUtcString
            self.creditNotes = creditNotes
            self.attachments = attachments
            self.hasErrors = hasErrors
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
            self.warnings = warnings
            self.invoiceAddresses = invoiceAddresses
        }
    }
}

extension Xero.Accounting.Invoice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCPAY": .accpay
            case "ACCPAYCREDIT": .accpaycredit
            case "APOVERPAYMENT": .apoverpayment
            case "APPREPAYMENT": .apprepayment
            case "ACCREC": .accrec
            case "ACCRECCREDIT": .accreccredit
            case "AROVERPAYMENT": .aroverpayment
            case "ARPREPAYMENT": .arprepayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accpay: "ACCPAY"
        case .accpaycredit: "ACCPAYCREDIT"
        case .apoverpayment: "APOVERPAYMENT"
        case .apprepayment: "APPREPAYMENT"
        case .accrec: "ACCREC"
        case .accreccredit: "ACCRECCREDIT"
        case .aroverpayment: "AROVERPAYMENT"
        case .arprepayment: "ARPREPAYMENT"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Invoice.LineAmountTypes {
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

extension Xero.Accounting.Invoice.CurrencyCode {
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

extension Xero.Accounting.Invoice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "SUBMITTED": .submitted
            case "DELETED": .deleted
            case "AUTHORISED": .authorised
            case "PAID": .paid
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .submitted: "SUBMITTED"
        case .deleted: "DELETED"
        case .authorised: "AUTHORISED"
        case .paid: "PAID"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Invoice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accpay
        case accpaycredit
        case apoverpayment
        case apprepayment
        case accrec
        case accreccredit
        case aroverpayment
        case arprepayment
        case other(String)
    }
}

extension Xero.Accounting.Invoice {
    public enum LineAmountTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case noTax
        case other(String)
    }
}

extension Xero.Accounting.Invoice {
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

extension Xero.Accounting.Invoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case deleted
        case authorised
        case paid
        case voided
        case other(String)
    }
}
