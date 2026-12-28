public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        @Named("ContactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("MergedToContactID")
        public var mergedToContactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ContactNumber")
        public var contactNumber: String?
        @Named("AccountNumber")
        public var accountNumber: String?
        @Named("ContactStatus")
        public var contactStatus: Xero.Accounting.Contact.ContactStatus?
        @Named("Name")
        public var name: String?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("CompanyNumber")
        public var companyNumber: String?
        @Named("EmailAddress")
        public var emailAddress: String?
        @Named("ContactPersons")
        public var contactPersons: [Xero.Accounting.ContactPerson]?
        @Named("BankAccountDetails")
        public var bankAccountDetails: String?
        @Named("TaxNumber")
        public var taxNumber: String?
        @Named("TaxNumberType")
        public var taxNumberType: Xero.Accounting.Contact.TaxNumberType?
        @Named("AccountsReceivableTaxType")
        public var accountsReceivableTaxType: String?
        @Named("AccountsPayableTaxType")
        public var accountsPayableTaxType: String?
        @Named("Addresses")
        public var addresses: [Xero.Accounting.Address]?
        @Named("Phones")
        public var phones: [Xero.Accounting.Phone]?
        @Named("IsSupplier")
        public var isSupplier: Bool?
        @Named("IsCustomer")
        public var isCustomer: Bool?
        @Named("SalesDefaultLineAmountType")
        public var salesDefaultLineAmountType: Xero.Accounting.Contact.SalesDefaultLineAmountType?
        @Named("PurchasesDefaultLineAmountType")
        public var purchasesDefaultLineAmountType: Xero.Accounting.Contact.PurchasesDefaultLineAmountType?
        @Named("DefaultCurrency")
        public var defaultCurrency: Xero.Accounting.Contact.DefaultCurrency?
        @Named("XeroNetworkKey")
        public var xeroNetworkKey: String?
        @Named("SalesDefaultAccountCode")
        public var salesDefaultAccountCode: String?
        @Named("PurchasesDefaultAccountCode")
        public var purchasesDefaultAccountCode: String?
        @Named("SalesTrackingCategories")
        public var salesTrackingCategories: [Xero.Accounting.SalesTrackingCategory]?
        @Named("PurchasesTrackingCategories")
        public var purchasesTrackingCategories: [Xero.Accounting.SalesTrackingCategory]?
        @Named("TrackingCategoryName")
        public var trackingCategoryName: String?
        @Named("TrackingCategoryOption")
        public var trackingCategoryOption: String?
        @Named("PaymentTerms")
        public var paymentTerms: Xero.Accounting.PaymentTerm?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ContactGroups")
        public var contactGroups: [Xero.Accounting.ContactGroup]?
        @Named("Website")
        public var website: String?
        @Named("BrandingTheme")
        public var brandingTheme: Xero.Accounting.BrandingTheme?
        @Named("BatchPayments")
        public var batchPayments: Xero.Accounting.BatchPaymentDetails?
        @Named("Discount")
        public var discount: Double?
        @Named("Balances")
        public var balances: Xero.Accounting.Balances?
        @Named("Attachments")
        public var attachments: [Xero.Accounting.Attachment]?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?
        @Named("HasValidationErrors")
        public var hasValidationErrors: Bool?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?

        @inline(never)
        public init(
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            mergedToContactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactNumber: String? = nil,
            accountNumber: String? = nil,
            contactStatus: Xero.Accounting.Contact.ContactStatus? = nil,
            name: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            companyNumber: String? = nil,
            emailAddress: String? = nil,
            contactPersons: [Xero.Accounting.ContactPerson]? = nil,
            bankAccountDetails: String? = nil,
            taxNumber: String? = nil,
            taxNumberType: Xero.Accounting.Contact.TaxNumberType? = nil,
            accountsReceivableTaxType: String? = nil,
            accountsPayableTaxType: String? = nil,
            addresses: [Xero.Accounting.Address]? = nil,
            phones: [Xero.Accounting.Phone]? = nil,
            isSupplier: Bool? = nil,
            isCustomer: Bool? = nil,
            salesDefaultLineAmountType: Xero.Accounting.Contact.SalesDefaultLineAmountType? = nil,
            purchasesDefaultLineAmountType: Xero.Accounting.Contact.PurchasesDefaultLineAmountType? = nil,
            defaultCurrency: Xero.Accounting.Contact.DefaultCurrency? = nil,
            xeroNetworkKey: String? = nil,
            salesDefaultAccountCode: String? = nil,
            purchasesDefaultAccountCode: String? = nil,
            salesTrackingCategories: [Xero.Accounting.SalesTrackingCategory]? = nil,
            purchasesTrackingCategories: [Xero.Accounting.SalesTrackingCategory]? = nil,
            trackingCategoryName: String? = nil,
            trackingCategoryOption: String? = nil,
            paymentTerms: Xero.Accounting.PaymentTerm? = nil,
            updatedDateUtc: String? = nil,
            contactGroups: [Xero.Accounting.ContactGroup]? = nil,
            website: String? = nil,
            brandingTheme: Xero.Accounting.BrandingTheme? = nil,
            batchPayments: Xero.Accounting.BatchPaymentDetails? = nil,
            discount: Double? = nil,
            balances: Xero.Accounting.Balances? = nil,
            attachments: [Xero.Accounting.Attachment]? = nil,
            hasAttachments: Bool? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil,
            hasValidationErrors: Bool? = nil,
            statusAttributeString: String? = nil
        ) {
            self.contactId = contactId
            self.mergedToContactId = mergedToContactId
            self.contactNumber = contactNumber
            self.accountNumber = accountNumber
            self.contactStatus = contactStatus
            self.name = name
            self.firstName = firstName
            self.lastName = lastName
            self.companyNumber = companyNumber
            self.emailAddress = emailAddress
            self.contactPersons = contactPersons
            self.bankAccountDetails = bankAccountDetails
            self.taxNumber = taxNumber
            self.taxNumberType = taxNumberType
            self.accountsReceivableTaxType = accountsReceivableTaxType
            self.accountsPayableTaxType = accountsPayableTaxType
            self.addresses = addresses
            self.phones = phones
            self.isSupplier = isSupplier
            self.isCustomer = isCustomer
            self.salesDefaultLineAmountType = salesDefaultLineAmountType
            self.purchasesDefaultLineAmountType = purchasesDefaultLineAmountType
            self.defaultCurrency = defaultCurrency
            self.xeroNetworkKey = xeroNetworkKey
            self.salesDefaultAccountCode = salesDefaultAccountCode
            self.purchasesDefaultAccountCode = purchasesDefaultAccountCode
            self.salesTrackingCategories = salesTrackingCategories
            self.purchasesTrackingCategories = purchasesTrackingCategories
            self.trackingCategoryName = trackingCategoryName
            self.trackingCategoryOption = trackingCategoryOption
            self.paymentTerms = paymentTerms
            self.updatedDateUtc = updatedDateUtc
            self.contactGroups = contactGroups
            self.website = website
            self.brandingTheme = brandingTheme
            self.batchPayments = batchPayments
            self.discount = discount
            self.balances = balances
            self.attachments = attachments
            self.hasAttachments = hasAttachments
            self.validationErrors = validationErrors
            self.hasValidationErrors = hasValidationErrors
            self.statusAttributeString = statusAttributeString
        }
    }
}

extension Xero.Accounting.Contact.ContactStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            case "GDPRREQUEST": .gdprrequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .gdprrequest: "GDPRREQUEST"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Contact.TaxNumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SSN": .ssn
            case "EIN": .ein
            case "ITIN": .itin
            case "ATIN": .atin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ssn: "SSN"
        case .ein: "EIN"
        case .itin: "ITIN"
        case .atin: "ATIN"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Contact.SalesDefaultLineAmountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUSIVE": .inclusive
            case "EXCLUSIVE": .exclusive
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inclusive: "INCLUSIVE"
        case .exclusive: "EXCLUSIVE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Contact.PurchasesDefaultLineAmountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUSIVE": .inclusive
            case "EXCLUSIVE": .exclusive
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inclusive: "INCLUSIVE"
        case .exclusive: "EXCLUSIVE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Contact.DefaultCurrency {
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

extension Xero.Accounting.Contact {
    public enum ContactStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case gdprrequest
        case other(String)
    }
}

extension Xero.Accounting.Contact {
    public enum TaxNumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ssn
        case ein
        case itin
        case atin
        case other(String)
    }
}

extension Xero.Accounting.Contact {
    public enum SalesDefaultLineAmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inclusive
        case exclusive
        case none
        case other(String)
    }
}

extension Xero.Accounting.Contact {
    public enum PurchasesDefaultLineAmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inclusive
        case exclusive
        case none
        case other(String)
    }
}

extension Xero.Accounting.Contact {
    public enum DefaultCurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
