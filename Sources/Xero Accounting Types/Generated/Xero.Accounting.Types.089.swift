public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organisation: Hashable, Sendable, JSON.Coded {
        @Named("OrganisationID")
        public var organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("APIKey")
        public var apiKey: String?
        @Named("Name")
        public var name: String?
        @Named("LegalName")
        public var legalName: String?
        @Named("PaysTax")
        public var paysTax: Bool?
        @Named("Version")
        public var version: Xero.Accounting.Organisation.Version?
        @Named("OrganisationType")
        public var organisationType: Xero.Accounting.Organisation.OrganisationType?
        @Named("BaseCurrency")
        public var baseCurrency: Xero.Accounting.Organisation.BaseCurrency?
        @Named("CountryCode")
        public var countryCode: Xero.Accounting.Organisation.CountryCode?
        @Named("IsDemoCompany")
        public var isDemoCompany: Bool?
        @Named("OrganisationStatus")
        public var organisationStatus: String?
        @Named("RegistrationNumber")
        public var registrationNumber: String?
        @Named("EmployerIdentificationNumber")
        public var employerIdentificationNumber: String?
        @Named("TaxNumber")
        public var taxNumber: String?
        @Named("FinancialYearEndDay")
        public var financialYearEndDay: Int64?
        @Named("FinancialYearEndMonth")
        public var financialYearEndMonth: Int64?
        @Named("SalesTaxBasis")
        public var salesTaxBasis: Xero.Accounting.Organisation.SalesTaxBasis?
        @Named("SalesTaxPeriod")
        public var salesTaxPeriod: Xero.Accounting.Organisation.SalesTaxPeriod?
        @Named("DefaultSalesTax")
        public var defaultSalesTax: String?
        @Named("DefaultPurchasesTax")
        public var defaultPurchasesTax: String?
        @Named("PeriodLockDate")
        public var periodLockDate: String?
        @Named("EndOfYearLockDate")
        public var endOfYearLockDate: String?
        @Named("CreatedDateUTC")
        public var createdDateUtc: String?
        @Named("Timezone")
        public var timezone: Xero.Accounting.Organisation.Timezone?
        @Named("OrganisationEntityType")
        public var organisationEntityType: Xero.Accounting.Organisation.OrganisationEntityType?
        @Named("ShortCode")
        public var shortCode: String?
        @Named("Class")
        public var `class`: String?
        @Named("Edition")
        public var edition: Xero.Accounting.Organisation.Edition?
        @Named("LineOfBusiness")
        public var lineOfBusiness: String?
        @Named("Addresses")
        public var addresses: [Xero.Accounting.AddressForOrganisation]?
        @Named("Phones")
        public var phones: [Xero.Accounting.Phone]?
        @Named("ExternalLinks")
        public var externalLinks: [Xero.Accounting.ExternalLink]?
        @Named("PaymentTerms")
        public var paymentTerms: Xero.Accounting.PaymentTerm?

        public init(
            organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            apiKey: String? = nil,
            name: String? = nil,
            legalName: String? = nil,
            paysTax: Bool? = nil,
            version: Xero.Accounting.Organisation.Version? = nil,
            organisationType: Xero.Accounting.Organisation.OrganisationType? = nil,
            baseCurrency: Xero.Accounting.Organisation.BaseCurrency? = nil,
            countryCode: Xero.Accounting.Organisation.CountryCode? = nil,
            isDemoCompany: Bool? = nil,
            organisationStatus: String? = nil,
            registrationNumber: String? = nil,
            employerIdentificationNumber: String? = nil,
            taxNumber: String? = nil,
            financialYearEndDay: Int64? = nil,
            financialYearEndMonth: Int64? = nil,
            salesTaxBasis: Xero.Accounting.Organisation.SalesTaxBasis? = nil,
            salesTaxPeriod: Xero.Accounting.Organisation.SalesTaxPeriod? = nil,
            defaultSalesTax: String? = nil,
            defaultPurchasesTax: String? = nil,
            periodLockDate: String? = nil,
            endOfYearLockDate: String? = nil,
            createdDateUtc: String? = nil,
            timezone: Xero.Accounting.Organisation.Timezone? = nil,
            organisationEntityType: Xero.Accounting.Organisation.OrganisationEntityType? = nil,
            shortCode: String? = nil,
            class: String? = nil,
            edition: Xero.Accounting.Organisation.Edition? = nil,
            lineOfBusiness: String? = nil,
            addresses: [Xero.Accounting.AddressForOrganisation]? = nil,
            phones: [Xero.Accounting.Phone]? = nil,
            externalLinks: [Xero.Accounting.ExternalLink]? = nil,
            paymentTerms: Xero.Accounting.PaymentTerm? = nil
        ) {
            self.organisationId = organisationId
            self.apiKey = apiKey
            self.name = name
            self.legalName = legalName
            self.paysTax = paysTax
            self.version = version
            self.organisationType = organisationType
            self.baseCurrency = baseCurrency
            self.countryCode = countryCode
            self.isDemoCompany = isDemoCompany
            self.organisationStatus = organisationStatus
            self.registrationNumber = registrationNumber
            self.employerIdentificationNumber = employerIdentificationNumber
            self.taxNumber = taxNumber
            self.financialYearEndDay = financialYearEndDay
            self.financialYearEndMonth = financialYearEndMonth
            self.salesTaxBasis = salesTaxBasis
            self.salesTaxPeriod = salesTaxPeriod
            self.defaultSalesTax = defaultSalesTax
            self.defaultPurchasesTax = defaultPurchasesTax
            self.periodLockDate = periodLockDate
            self.endOfYearLockDate = endOfYearLockDate
            self.createdDateUtc = createdDateUtc
            self.timezone = timezone
            self.organisationEntityType = organisationEntityType
            self.shortCode = shortCode
            self.`class` = `class`
            self.edition = edition
            self.lineOfBusiness = lineOfBusiness
            self.addresses = addresses
            self.phones = phones
            self.externalLinks = externalLinks
            self.paymentTerms = paymentTerms
        }
    }
}

extension Xero.Accounting.Organisation.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AU": .au
            case "NZ": .nz
            case "GLOBAL": .global
            case "UK": .uk
            case "US": .us
            case "AUONRAMP": .auonramp
            case "NZONRAMP": .nzonramp
            case "GLOBALONRAMP": .globalonramp
            case "UKONRAMP": .ukonramp
            case "USONRAMP": .usonramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .au: "AU"
        case .nz: "NZ"
        case .global: "GLOBAL"
        case .uk: "UK"
        case .us: "US"
        case .auonramp: "AUONRAMP"
        case .nzonramp: "NZONRAMP"
        case .globalonramp: "GLOBALONRAMP"
        case .ukonramp: "UKONRAMP"
        case .usonramp: "USONRAMP"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.OrganisationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNTING_PRACTICE": .accountingPractice
            case "COMPANY": .company
            case "CHARITY": .charity
            case "CLUB_OR_SOCIETY": .clubOrSociety
            case "INDIVIDUAL": .individual
            case "LOOK_THROUGH_COMPANY": .lookThroughCompany
            case "NOT_FOR_PROFIT": .notForProfit
            case "PARTNERSHIP": .partnership
            case "S_CORPORATION": .sCorporation
            case "SELF_MANAGED_SUPERANNUATION_FUND": .selfManagedSuperannuationFund
            case "SOLE_TRADER": .soleTrader
            case "SUPERANNUATION_FUND": .superannuationFund
            case "TRUST": .trust
            case "PERSONAL": .personal
            case "SINGLEMEMBERLLC": .singlememberllc
            case "CCORPORATIONLLC": .ccorporationllc
            case "PARTNERSHIPLLC": .partnershipllc
            case "SCORPORATIONLLC": .scorporationllc
            case "LLC": .llc
            case "NOTLLC": .notllc
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountingPractice: "ACCOUNTING_PRACTICE"
        case .company: "COMPANY"
        case .charity: "CHARITY"
        case .clubOrSociety: "CLUB_OR_SOCIETY"
        case .individual: "INDIVIDUAL"
        case .lookThroughCompany: "LOOK_THROUGH_COMPANY"
        case .notForProfit: "NOT_FOR_PROFIT"
        case .partnership: "PARTNERSHIP"
        case .sCorporation: "S_CORPORATION"
        case .selfManagedSuperannuationFund: "SELF_MANAGED_SUPERANNUATION_FUND"
        case .soleTrader: "SOLE_TRADER"
        case .superannuationFund: "SUPERANNUATION_FUND"
        case .trust: "TRUST"
        case .personal: "PERSONAL"
        case .singlememberllc: "SINGLEMEMBERLLC"
        case .ccorporationllc: "CCORPORATIONLLC"
        case .partnershipllc: "PARTNERSHIPLLC"
        case .scorporationllc: "SCORPORATIONLLC"
        case .llc: "LLC"
        case .notllc: "NOTLLC"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.BaseCurrency {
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

extension Xero.Accounting.Organisation.CountryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD": .ad
            case "AE": .ae
            case "AF": .af
            case "AG": .ag
            case "AI": .ai
            case "AL": .al
            case "AM": .am
            case "AN": .an
            case "AO": .ao
            case "AQ": .aq
            case "AR": .ar
            case "AS": .`as`
            case "AT": .at
            case "AU": .au
            case "AW": .aw
            case "AZ": .az
            case "BA": .ba
            case "BB": .bb
            case "BD": .bd
            case "BE": .be
            case "BF": .bf
            case "BG": .bg
            case "BH": .bh
            case "BI": .bi
            case "BJ": .bj
            case "BL": .bl
            case "BM": .bm
            case "BN": .bn
            case "BO": .bo
            case "BR": .br
            case "BS": .bs
            case "BT": .bt
            case "BW": .bw
            case "BY": .by
            case "BZ": .bz
            case "CA": .ca
            case "CC": .cc
            case "CD": .cd
            case "CF": .cf
            case "CG": .cg
            case "CH": .ch
            case "CI": .ci
            case "CK": .ck
            case "CL": .cl
            case "CM": .cm
            case "CN": .cn
            case "CO": .co
            case "CR": .cr
            case "CU": .cu
            case "CV": .cv
            case "CW": .cw
            case "CX": .cx
            case "CY": .cy
            case "CZ": .cz
            case "DE": .de
            case "DJ": .dj
            case "DK": .dk
            case "DM": .dm
            case "DO": .`do`
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "EH": .eh
            case "ER": .er
            case "ES": .es
            case "ET": .et
            case "FI": .fi
            case "FJ": .fj
            case "FK": .fk
            case "FM": .fm
            case "FO": .fo
            case "FR": .fr
            case "GA": .ga
            case "GB": .gb
            case "GD": .gd
            case "GE": .ge
            case "GG": .gg
            case "GH": .gh
            case "GI": .gi
            case "GL": .gl
            case "GM": .gm
            case "GN": .gn
            case "GQ": .gq
            case "GR": .gr
            case "GT": .gt
            case "GU": .gu
            case "GW": .gw
            case "GY": .gy
            case "HK": .hk
            case "HN": .hn
            case "HR": .hr
            case "HT": .ht
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IM": .im
            case "IN": .`in`
            case "IO": .io
            case "IQ": .iq
            case "IR": .ir
            case "IS": .`is`
            case "IT": .it
            case "JE": .je
            case "JM": .jm
            case "JO": .jo
            case "JP": .jp
            case "KE": .ke
            case "KG": .kg
            case "KH": .kh
            case "KI": .ki
            case "KM": .km
            case "KN": .kn
            case "KP": .kp
            case "KR": .kr
            case "KW": .kw
            case "KY": .ky
            case "KZ": .kz
            case "LA": .la
            case "LB": .lb
            case "LC": .lc
            case "LI": .li
            case "LK": .lk
            case "LR": .lr
            case "LS": .ls
            case "LT": .lt
            case "LU": .lu
            case "LV": .lv
            case "LY": .ly
            case "MA": .ma
            case "MC": .mc
            case "MD": .md
            case "ME": .me
            case "MF": .mf
            case "MG": .mg
            case "MH": .mh
            case "MK": .mk
            case "ML": .ml
            case "MM": .mm
            case "MN": .mn
            case "MO": .mo
            case "MP": .mp
            case "MR": .mr
            case "MS": .ms
            case "MT": .mt
            case "MU": .mu
            case "MV": .mv
            case "MW": .mw
            case "MX": .mx
            case "MY": .my
            case "MZ": .mz
            case "NA": .na
            case "NC": .nc
            case "NE": .ne
            case "NG": .ng
            case "NI": .ni
            case "NL": .nl
            case "NO": .no
            case "NP": .np
            case "NR": .nr
            case "NU": .nu
            case "NZ": .nz
            case "OM": .om
            case "PA": .pa
            case "PE": .pe
            case "PF": .pf
            case "PG": .pg
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PM": .pm
            case "PN": .pn
            case "PR": .pr
            case "PS": .ps
            case "PT": .pt
            case "PW": .pw
            case "PY": .py
            case "QA": .qa
            case "RE": .re
            case "RO": .ro
            case "RS": .rs
            case "RU": .ru
            case "RW": .rw
            case "SA": .sa
            case "SB": .sb
            case "SC": .sc
            case "SD": .sd
            case "SE": .se
            case "SG": .sg
            case "SH": .sh
            case "SI": .si
            case "SJ": .sj
            case "SK": .sk
            case "SL": .sl
            case "SM": .sm
            case "SN": .sn
            case "SO": .so
            case "SR": .sr
            case "SS": .ss
            case "ST": .st
            case "SV": .sv
            case "SX": .sx
            case "SY": .sy
            case "SZ": .sz
            case "TC": .tc
            case "TD": .td
            case "TG": .tg
            case "TH": .th
            case "TJ": .tj
            case "TK": .tk
            case "TL": .tl
            case "TM": .tm
            case "TN": .tn
            case "TO": .to
            case "TR": .tr
            case "TT": .tt
            case "TV": .tv
            case "TW": .tw
            case "TZ": .tz
            case "UA": .ua
            case "UG": .ug
            case "US": .us
            case "UY": .uy
            case "UZ": .uz
            case "VA": .va
            case "VC": .vc
            case "VE": .ve
            case "VG": .vg
            case "VI": .vi
            case "VN": .vn
            case "VU": .vu
            case "WF": .wf
            case "WS": .ws
            case "XK": .xk
            case "YE": .ye
            case "YT": .yt
            case "ZA": .za
            case "ZM": .zm
            case "ZW": .zw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "AD"
        case .ae: "AE"
        case .af: "AF"
        case .ag: "AG"
        case .ai: "AI"
        case .al: "AL"
        case .am: "AM"
        case .an: "AN"
        case .ao: "AO"
        case .aq: "AQ"
        case .ar: "AR"
        case .`as`: "AS"
        case .at: "AT"
        case .au: "AU"
        case .aw: "AW"
        case .az: "AZ"
        case .ba: "BA"
        case .bb: "BB"
        case .bd: "BD"
        case .be: "BE"
        case .bf: "BF"
        case .bg: "BG"
        case .bh: "BH"
        case .bi: "BI"
        case .bj: "BJ"
        case .bl: "BL"
        case .bm: "BM"
        case .bn: "BN"
        case .bo: "BO"
        case .br: "BR"
        case .bs: "BS"
        case .bt: "BT"
        case .bw: "BW"
        case .by: "BY"
        case .bz: "BZ"
        case .ca: "CA"
        case .cc: "CC"
        case .cd: "CD"
        case .cf: "CF"
        case .cg: "CG"
        case .ch: "CH"
        case .ci: "CI"
        case .ck: "CK"
        case .cl: "CL"
        case .cm: "CM"
        case .cn: "CN"
        case .co: "CO"
        case .cr: "CR"
        case .cu: "CU"
        case .cv: "CV"
        case .cw: "CW"
        case .cx: "CX"
        case .cy: "CY"
        case .cz: "CZ"
        case .de: "DE"
        case .dj: "DJ"
        case .dk: "DK"
        case .dm: "DM"
        case .`do`: "DO"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .eh: "EH"
        case .er: "ER"
        case .es: "ES"
        case .et: "ET"
        case .fi: "FI"
        case .fj: "FJ"
        case .fk: "FK"
        case .fm: "FM"
        case .fo: "FO"
        case .fr: "FR"
        case .ga: "GA"
        case .gb: "GB"
        case .gd: "GD"
        case .ge: "GE"
        case .gg: "GG"
        case .gh: "GH"
        case .gi: "GI"
        case .gl: "GL"
        case .gm: "GM"
        case .gn: "GN"
        case .gq: "GQ"
        case .gr: "GR"
        case .gt: "GT"
        case .gu: "GU"
        case .gw: "GW"
        case .gy: "GY"
        case .hk: "HK"
        case .hn: "HN"
        case .hr: "HR"
        case .ht: "HT"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .im: "IM"
        case .`in`: "IN"
        case .io: "IO"
        case .iq: "IQ"
        case .ir: "IR"
        case .`is`: "IS"
        case .it: "IT"
        case .je: "JE"
        case .jm: "JM"
        case .jo: "JO"
        case .jp: "JP"
        case .ke: "KE"
        case .kg: "KG"
        case .kh: "KH"
        case .ki: "KI"
        case .km: "KM"
        case .kn: "KN"
        case .kp: "KP"
        case .kr: "KR"
        case .kw: "KW"
        case .ky: "KY"
        case .kz: "KZ"
        case .la: "LA"
        case .lb: "LB"
        case .lc: "LC"
        case .li: "LI"
        case .lk: "LK"
        case .lr: "LR"
        case .ls: "LS"
        case .lt: "LT"
        case .lu: "LU"
        case .lv: "LV"
        case .ly: "LY"
        case .ma: "MA"
        case .mc: "MC"
        case .md: "MD"
        case .me: "ME"
        case .mf: "MF"
        case .mg: "MG"
        case .mh: "MH"
        case .mk: "MK"
        case .ml: "ML"
        case .mm: "MM"
        case .mn: "MN"
        case .mo: "MO"
        case .mp: "MP"
        case .mr: "MR"
        case .ms: "MS"
        case .mt: "MT"
        case .mu: "MU"
        case .mv: "MV"
        case .mw: "MW"
        case .mx: "MX"
        case .my: "MY"
        case .mz: "MZ"
        case .na: "NA"
        case .nc: "NC"
        case .ne: "NE"
        case .ng: "NG"
        case .ni: "NI"
        case .nl: "NL"
        case .no: "NO"
        case .np: "NP"
        case .nr: "NR"
        case .nu: "NU"
        case .nz: "NZ"
        case .om: "OM"
        case .pa: "PA"
        case .pe: "PE"
        case .pf: "PF"
        case .pg: "PG"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pm: "PM"
        case .pn: "PN"
        case .pr: "PR"
        case .ps: "PS"
        case .pt: "PT"
        case .pw: "PW"
        case .py: "PY"
        case .qa: "QA"
        case .re: "RE"
        case .ro: "RO"
        case .rs: "RS"
        case .ru: "RU"
        case .rw: "RW"
        case .sa: "SA"
        case .sb: "SB"
        case .sc: "SC"
        case .sd: "SD"
        case .se: "SE"
        case .sg: "SG"
        case .sh: "SH"
        case .si: "SI"
        case .sj: "SJ"
        case .sk: "SK"
        case .sl: "SL"
        case .sm: "SM"
        case .sn: "SN"
        case .so: "SO"
        case .sr: "SR"
        case .ss: "SS"
        case .st: "ST"
        case .sv: "SV"
        case .sx: "SX"
        case .sy: "SY"
        case .sz: "SZ"
        case .tc: "TC"
        case .td: "TD"
        case .tg: "TG"
        case .th: "TH"
        case .tj: "TJ"
        case .tk: "TK"
        case .tl: "TL"
        case .tm: "TM"
        case .tn: "TN"
        case .to: "TO"
        case .tr: "TR"
        case .tt: "TT"
        case .tv: "TV"
        case .tw: "TW"
        case .tz: "TZ"
        case .ua: "UA"
        case .ug: "UG"
        case .us: "US"
        case .uy: "UY"
        case .uz: "UZ"
        case .va: "VA"
        case .vc: "VC"
        case .ve: "VE"
        case .vg: "VG"
        case .vi: "VI"
        case .vn: "VN"
        case .vu: "VU"
        case .wf: "WF"
        case .ws: "WS"
        case .xk: "XK"
        case .ye: "YE"
        case .yt: "YT"
        case .za: "ZA"
        case .zm: "ZM"
        case .zw: "ZW"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.SalesTaxBasis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYMENTS": .payments
            case "INVOICE": .invoice
            case "NONE": .none
            case "CASH": .cash
            case "ACCRUAL": .accrual
            case "FLATRATECASH": .flatratecash
            case "FLATRATEACCRUAL": .flatrateaccrual
            case "ACCRUALS": .accruals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payments: "PAYMENTS"
        case .invoice: "INVOICE"
        case .none: "NONE"
        case .cash: "CASH"
        case .accrual: "ACCRUAL"
        case .flatratecash: "FLATRATECASH"
        case .flatrateaccrual: "FLATRATEACCRUAL"
        case .accruals: "ACCRUALS"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.SalesTaxPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONTHLY": .monthly
            case "QUARTERLY1": .quarterly1
            case "QUARTERLY2": .quarterly2
            case "QUARTERLY3": .quarterly3
            case "ANNUALLY": .annually
            case "ONEMONTHS": .onemonths
            case "TWOMONTHS": .twomonths
            case "SIXMONTHS": .sixmonths
            case "1MONTHLY": ._1Monthly
            case "2MONTHLY": ._2Monthly
            case "3MONTHLY": ._3Monthly
            case "6MONTHLY": ._6Monthly
            case "QUARTERLY": .quarterly
            case "YEARLY": .yearly
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "MONTHLY"
        case .quarterly1: "QUARTERLY1"
        case .quarterly2: "QUARTERLY2"
        case .quarterly3: "QUARTERLY3"
        case .annually: "ANNUALLY"
        case .onemonths: "ONEMONTHS"
        case .twomonths: "TWOMONTHS"
        case .sixmonths: "SIXMONTHS"
        case ._1Monthly: "1MONTHLY"
        case ._2Monthly: "2MONTHLY"
        case ._3Monthly: "3MONTHLY"
        case ._6Monthly: "6MONTHLY"
        case .quarterly: "QUARTERLY"
        case .yearly: "YEARLY"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.Timezone {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFGHANISTANSTANDARDTIME": .afghanistanstandardtime
            case "ALASKANSTANDARDTIME": .alaskanstandardtime
            case "ALEUTIANSTANDARDTIME": .aleutianstandardtime
            case "ALTAISTANDARDTIME": .altaistandardtime
            case "ARABIANSTANDARDTIME": .arabianstandardtime
            case "ARABICSTANDARDTIME": .arabicstandardtime
            case "ARABSTANDARDTIME": .arabstandardtime
            case "ARGENTINASTANDARDTIME": .argentinastandardtime
            case "ASTRAKHANSTANDARDTIME": .astrakhanstandardtime
            case "ATLANTICSTANDARDTIME": .atlanticstandardtime
            case "AUSCENTRALSTANDARDTIME": .auscentralstandardtime
            case "AUSCENTRALWSTANDARDTIME": .auscentralwstandardtime
            case "AUSEASTERNSTANDARDTIME": .auseasternstandardtime
            case "AZERBAIJANSTANDARDTIME": .azerbaijanstandardtime
            case "AZORESSTANDARDTIME": .azoresstandardtime
            case "BAHIASTANDARDTIME": .bahiastandardtime
            case "BANGLADESHSTANDARDTIME": .bangladeshstandardtime
            case "BELARUSSTANDARDTIME": .belarusstandardtime
            case "BOUGAINVILLESTANDARDTIME": .bougainvillestandardtime
            case "CANADACENTRALSTANDARDTIME": .canadacentralstandardtime
            case "CAPEVERDESTANDARDTIME": .capeverdestandardtime
            case "CAUCASUSSTANDARDTIME": .caucasusstandardtime
            case "CENAUSTRALIASTANDARDTIME": .cenaustraliastandardtime
            case "CENTRALAMERICASTANDARDTIME": .centralamericastandardtime
            case "CENTRALASIASTANDARDTIME": .centralasiastandardtime
            case "CENTRALBRAZILIANSTANDARDTIME": .centralbrazilianstandardtime
            case "CENTRALEUROPEANSTANDARDTIME": .centraleuropeanstandardtime
            case "CENTRALEUROPESTANDARDTIME": .centraleuropestandardtime
            case "CENTRALPACIFICSTANDARDTIME": .centralpacificstandardtime
            case "CENTRALSTANDARDTIME": .centralstandardtime
            case "CENTRALSTANDARDTIME(MEXICO)": .centralstandardtimeMexico
            case "CHATHAMISLANDSSTANDARDTIME": .chathamislandsstandardtime
            case "CHINASTANDARDTIME": .chinastandardtime
            case "CUBASTANDARDTIME": .cubastandardtime
            case "DATELINESTANDARDTIME": .datelinestandardtime
            case "EAFRICASTANDARDTIME": .eafricastandardtime
            case "EASTERISLANDSTANDARDTIME": .easterislandstandardtime
            case "EASTERNSTANDARDTIME": .easternstandardtime
            case "EASTERNSTANDARDTIME(MEXICO)": .easternstandardtimeMexico
            case "EAUSTRALIASTANDARDTIME": .eaustraliastandardtime
            case "EEUROPESTANDARDTIME": .eeuropestandardtime
            case "EGYPTSTANDARDTIME": .egyptstandardtime
            case "EKATERINBURGSTANDARDTIME": .ekaterinburgstandardtime
            case "ESOUTHAMERICASTANDARDTIME": .esouthamericastandardtime
            case "FIJISTANDARDTIME": .fijistandardtime
            case "FLESTANDARDTIME": .flestandardtime
            case "GEORGIANSTANDARDTIME": .georgianstandardtime
            case "GMTSTANDARDTIME": .gmtstandardtime
            case "GREENLANDSTANDARDTIME": .greenlandstandardtime
            case "GREENWICHSTANDARDTIME": .greenwichstandardtime
            case "GTBSTANDARDTIME": .gtbstandardtime
            case "HAITISTANDARDTIME": .haitistandardtime
            case "HAWAIIANSTANDARDTIME": .hawaiianstandardtime
            case "INDIASTANDARDTIME": .indiastandardtime
            case "IRANSTANDARDTIME": .iranstandardtime
            case "ISRAELSTANDARDTIME": .israelstandardtime
            case "JORDANSTANDARDTIME": .jordanstandardtime
            case "KALININGRADSTANDARDTIME": .kaliningradstandardtime
            case "KAMCHATKASTANDARDTIME": .kamchatkastandardtime
            case "KOREASTANDARDTIME": .koreastandardtime
            case "LIBYASTANDARDTIME": .libyastandardtime
            case "LINEISLANDSSTANDARDTIME": .lineislandsstandardtime
            case "LORDHOWESTANDARDTIME": .lordhowestandardtime
            case "MAGADANSTANDARDTIME": .magadanstandardtime
            case "MAGALLANESSTANDARDTIME": .magallanesstandardtime
            case "MARQUESASSTANDARDTIME": .marquesasstandardtime
            case "MAURITIUSSTANDARDTIME": .mauritiusstandardtime
            case "MIDATLANTICSTANDARDTIME": .midatlanticstandardtime
            case "MIDDLEEASTSTANDARDTIME": .middleeaststandardtime
            case "MONTEVIDEOSTANDARDTIME": .montevideostandardtime
            case "MOROCCOSTANDARDTIME": .moroccostandardtime
            case "MOUNTAINSTANDARDTIME": .mountainstandardtime
            case "MOUNTAINSTANDARDTIME(MEXICO)": .mountainstandardtimeMexico
            case "MYANMARSTANDARDTIME": .myanmarstandardtime
            case "NAMIBIASTANDARDTIME": .namibiastandardtime
            case "NCENTRALASIASTANDARDTIME": .ncentralasiastandardtime
            case "NEPALSTANDARDTIME": .nepalstandardtime
            case "NEWFOUNDLANDSTANDARDTIME": .newfoundlandstandardtime
            case "NEWZEALANDSTANDARDTIME": .newzealandstandardtime
            case "NORFOLKSTANDARDTIME": .norfolkstandardtime
            case "NORTHASIAEASTSTANDARDTIME": .northasiaeaststandardtime
            case "NORTHASIASTANDARDTIME": .northasiastandardtime
            case "NORTHKOREASTANDARDTIME": .northkoreastandardtime
            case "OMSKSTANDARDTIME": .omskstandardtime
            case "PACIFICSASTANDARDTIME": .pacificsastandardtime
            case "PACIFICSTANDARDTIME": .pacificstandardtime
            case "PACIFICSTANDARDTIME(MEXICO)": .pacificstandardtimeMexico
            case "PAKISTANSTANDARDTIME": .pakistanstandardtime
            case "PARAGUAYSTANDARDTIME": .paraguaystandardtime
            case "QYZYLORDASTANDARDTIME": .qyzylordastandardtime
            case "ROMANCESTANDARDTIME": .romancestandardtime
            case "RUSSIANSTANDARDTIME": .russianstandardtime
            case "RUSSIATIMEZONE10": .russiatimezone10
            case "RUSSIATIMEZONE11": .russiatimezone11
            case "RUSSIATIMEZONE3": .russiatimezone3
            case "SAEASTERNSTANDARDTIME": .saeasternstandardtime
            case "SAINTPIERRESTANDARDTIME": .saintpierrestandardtime
            case "SAKHALINSTANDARDTIME": .sakhalinstandardtime
            case "SAMOASTANDARDTIME": .samoastandardtime
            case "SAOTOMESTANDARDTIME": .saotomestandardtime
            case "SAPACIFICSTANDARDTIME": .sapacificstandardtime
            case "SARATOVSTANDARDTIME": .saratovstandardtime
            case "SAWESTERNSTANDARDTIME": .sawesternstandardtime
            case "SEASIASTANDARDTIME": .seasiastandardtime
            case "SINGAPORESTANDARDTIME": .singaporestandardtime
            case "SOUTHAFRICASTANDARDTIME": .southafricastandardtime
            case "SOUTHSUDANSTANDARDTIME": .southsudanstandardtime
            case "SRILANKASTANDARDTIME": .srilankastandardtime
            case "SUDANSTANDARDTIME": .sudanstandardtime
            case "SYRIASTANDARDTIME": .syriastandardtime
            case "TAIPEISTANDARDTIME": .taipeistandardtime
            case "TASMANIASTANDARDTIME": .tasmaniastandardtime
            case "TOCANTINSSTANDARDTIME": .tocantinsstandardtime
            case "TOKYOSTANDARDTIME": .tokyostandardtime
            case "TOMSKSTANDARDTIME": .tomskstandardtime
            case "TONGASTANDARDTIME": .tongastandardtime
            case "TRANSBAIKALSTANDARDTIME": .transbaikalstandardtime
            case "TURKEYSTANDARDTIME": .turkeystandardtime
            case "TURKSANDCAICOSSTANDARDTIME": .turksandcaicosstandardtime
            case "ULAANBAATARSTANDARDTIME": .ulaanbaatarstandardtime
            case "USEASTERNSTANDARDTIME": .useasternstandardtime
            case "USMOUNTAINSTANDARDTIME": .usmountainstandardtime
            case "UTC": .utc
            case "UTC+12": .utcPlusOne2
            case "UTC+13": .utcPlusOne3
            case "UTC02": .utc02
            case "UTC08": .utc08
            case "UTC09": .utc09
            case "UTC11": .utc11
            case "VENEZUELASTANDARDTIME": .venezuelastandardtime
            case "VLADIVOSTOKSTANDARDTIME": .vladivostokstandardtime
            case "VOLGOGRADSTANDARDTIME": .volgogradstandardtime
            case "WAUSTRALIASTANDARDTIME": .waustraliastandardtime
            case "WCENTRALAFRICASTANDARDTIME": .wcentralafricastandardtime
            case "WESTASIASTANDARDTIME": .westasiastandardtime
            case "WESTBANKSTANDARDTIME": .westbankstandardtime
            case "WESTPACIFICSTANDARDTIME": .westpacificstandardtime
            case "WEUROPESTANDARDTIME": .weuropestandardtime
            case "WMONGOLIASTANDARDTIME": .wmongoliastandardtime
            case "YAKUTSKSTANDARDTIME": .yakutskstandardtime
            case "YUKONSTANDARDTIME": .yukonstandardtime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afghanistanstandardtime: "AFGHANISTANSTANDARDTIME"
        case .alaskanstandardtime: "ALASKANSTANDARDTIME"
        case .aleutianstandardtime: "ALEUTIANSTANDARDTIME"
        case .altaistandardtime: "ALTAISTANDARDTIME"
        case .arabianstandardtime: "ARABIANSTANDARDTIME"
        case .arabicstandardtime: "ARABICSTANDARDTIME"
        case .arabstandardtime: "ARABSTANDARDTIME"
        case .argentinastandardtime: "ARGENTINASTANDARDTIME"
        case .astrakhanstandardtime: "ASTRAKHANSTANDARDTIME"
        case .atlanticstandardtime: "ATLANTICSTANDARDTIME"
        case .auscentralstandardtime: "AUSCENTRALSTANDARDTIME"
        case .auscentralwstandardtime: "AUSCENTRALWSTANDARDTIME"
        case .auseasternstandardtime: "AUSEASTERNSTANDARDTIME"
        case .azerbaijanstandardtime: "AZERBAIJANSTANDARDTIME"
        case .azoresstandardtime: "AZORESSTANDARDTIME"
        case .bahiastandardtime: "BAHIASTANDARDTIME"
        case .bangladeshstandardtime: "BANGLADESHSTANDARDTIME"
        case .belarusstandardtime: "BELARUSSTANDARDTIME"
        case .bougainvillestandardtime: "BOUGAINVILLESTANDARDTIME"
        case .canadacentralstandardtime: "CANADACENTRALSTANDARDTIME"
        case .capeverdestandardtime: "CAPEVERDESTANDARDTIME"
        case .caucasusstandardtime: "CAUCASUSSTANDARDTIME"
        case .cenaustraliastandardtime: "CENAUSTRALIASTANDARDTIME"
        case .centralamericastandardtime: "CENTRALAMERICASTANDARDTIME"
        case .centralasiastandardtime: "CENTRALASIASTANDARDTIME"
        case .centralbrazilianstandardtime: "CENTRALBRAZILIANSTANDARDTIME"
        case .centraleuropeanstandardtime: "CENTRALEUROPEANSTANDARDTIME"
        case .centraleuropestandardtime: "CENTRALEUROPESTANDARDTIME"
        case .centralpacificstandardtime: "CENTRALPACIFICSTANDARDTIME"
        case .centralstandardtime: "CENTRALSTANDARDTIME"
        case .centralstandardtimeMexico: "CENTRALSTANDARDTIME(MEXICO)"
        case .chathamislandsstandardtime: "CHATHAMISLANDSSTANDARDTIME"
        case .chinastandardtime: "CHINASTANDARDTIME"
        case .cubastandardtime: "CUBASTANDARDTIME"
        case .datelinestandardtime: "DATELINESTANDARDTIME"
        case .eafricastandardtime: "EAFRICASTANDARDTIME"
        case .easterislandstandardtime: "EASTERISLANDSTANDARDTIME"
        case .easternstandardtime: "EASTERNSTANDARDTIME"
        case .easternstandardtimeMexico: "EASTERNSTANDARDTIME(MEXICO)"
        case .eaustraliastandardtime: "EAUSTRALIASTANDARDTIME"
        case .eeuropestandardtime: "EEUROPESTANDARDTIME"
        case .egyptstandardtime: "EGYPTSTANDARDTIME"
        case .ekaterinburgstandardtime: "EKATERINBURGSTANDARDTIME"
        case .esouthamericastandardtime: "ESOUTHAMERICASTANDARDTIME"
        case .fijistandardtime: "FIJISTANDARDTIME"
        case .flestandardtime: "FLESTANDARDTIME"
        case .georgianstandardtime: "GEORGIANSTANDARDTIME"
        case .gmtstandardtime: "GMTSTANDARDTIME"
        case .greenlandstandardtime: "GREENLANDSTANDARDTIME"
        case .greenwichstandardtime: "GREENWICHSTANDARDTIME"
        case .gtbstandardtime: "GTBSTANDARDTIME"
        case .haitistandardtime: "HAITISTANDARDTIME"
        case .hawaiianstandardtime: "HAWAIIANSTANDARDTIME"
        case .indiastandardtime: "INDIASTANDARDTIME"
        case .iranstandardtime: "IRANSTANDARDTIME"
        case .israelstandardtime: "ISRAELSTANDARDTIME"
        case .jordanstandardtime: "JORDANSTANDARDTIME"
        case .kaliningradstandardtime: "KALININGRADSTANDARDTIME"
        case .kamchatkastandardtime: "KAMCHATKASTANDARDTIME"
        case .koreastandardtime: "KOREASTANDARDTIME"
        case .libyastandardtime: "LIBYASTANDARDTIME"
        case .lineislandsstandardtime: "LINEISLANDSSTANDARDTIME"
        case .lordhowestandardtime: "LORDHOWESTANDARDTIME"
        case .magadanstandardtime: "MAGADANSTANDARDTIME"
        case .magallanesstandardtime: "MAGALLANESSTANDARDTIME"
        case .marquesasstandardtime: "MARQUESASSTANDARDTIME"
        case .mauritiusstandardtime: "MAURITIUSSTANDARDTIME"
        case .midatlanticstandardtime: "MIDATLANTICSTANDARDTIME"
        case .middleeaststandardtime: "MIDDLEEASTSTANDARDTIME"
        case .montevideostandardtime: "MONTEVIDEOSTANDARDTIME"
        case .moroccostandardtime: "MOROCCOSTANDARDTIME"
        case .mountainstandardtime: "MOUNTAINSTANDARDTIME"
        case .mountainstandardtimeMexico: "MOUNTAINSTANDARDTIME(MEXICO)"
        case .myanmarstandardtime: "MYANMARSTANDARDTIME"
        case .namibiastandardtime: "NAMIBIASTANDARDTIME"
        case .ncentralasiastandardtime: "NCENTRALASIASTANDARDTIME"
        case .nepalstandardtime: "NEPALSTANDARDTIME"
        case .newfoundlandstandardtime: "NEWFOUNDLANDSTANDARDTIME"
        case .newzealandstandardtime: "NEWZEALANDSTANDARDTIME"
        case .norfolkstandardtime: "NORFOLKSTANDARDTIME"
        case .northasiaeaststandardtime: "NORTHASIAEASTSTANDARDTIME"
        case .northasiastandardtime: "NORTHASIASTANDARDTIME"
        case .northkoreastandardtime: "NORTHKOREASTANDARDTIME"
        case .omskstandardtime: "OMSKSTANDARDTIME"
        case .pacificsastandardtime: "PACIFICSASTANDARDTIME"
        case .pacificstandardtime: "PACIFICSTANDARDTIME"
        case .pacificstandardtimeMexico: "PACIFICSTANDARDTIME(MEXICO)"
        case .pakistanstandardtime: "PAKISTANSTANDARDTIME"
        case .paraguaystandardtime: "PARAGUAYSTANDARDTIME"
        case .qyzylordastandardtime: "QYZYLORDASTANDARDTIME"
        case .romancestandardtime: "ROMANCESTANDARDTIME"
        case .russianstandardtime: "RUSSIANSTANDARDTIME"
        case .russiatimezone10: "RUSSIATIMEZONE10"
        case .russiatimezone11: "RUSSIATIMEZONE11"
        case .russiatimezone3: "RUSSIATIMEZONE3"
        case .saeasternstandardtime: "SAEASTERNSTANDARDTIME"
        case .saintpierrestandardtime: "SAINTPIERRESTANDARDTIME"
        case .sakhalinstandardtime: "SAKHALINSTANDARDTIME"
        case .samoastandardtime: "SAMOASTANDARDTIME"
        case .saotomestandardtime: "SAOTOMESTANDARDTIME"
        case .sapacificstandardtime: "SAPACIFICSTANDARDTIME"
        case .saratovstandardtime: "SARATOVSTANDARDTIME"
        case .sawesternstandardtime: "SAWESTERNSTANDARDTIME"
        case .seasiastandardtime: "SEASIASTANDARDTIME"
        case .singaporestandardtime: "SINGAPORESTANDARDTIME"
        case .southafricastandardtime: "SOUTHAFRICASTANDARDTIME"
        case .southsudanstandardtime: "SOUTHSUDANSTANDARDTIME"
        case .srilankastandardtime: "SRILANKASTANDARDTIME"
        case .sudanstandardtime: "SUDANSTANDARDTIME"
        case .syriastandardtime: "SYRIASTANDARDTIME"
        case .taipeistandardtime: "TAIPEISTANDARDTIME"
        case .tasmaniastandardtime: "TASMANIASTANDARDTIME"
        case .tocantinsstandardtime: "TOCANTINSSTANDARDTIME"
        case .tokyostandardtime: "TOKYOSTANDARDTIME"
        case .tomskstandardtime: "TOMSKSTANDARDTIME"
        case .tongastandardtime: "TONGASTANDARDTIME"
        case .transbaikalstandardtime: "TRANSBAIKALSTANDARDTIME"
        case .turkeystandardtime: "TURKEYSTANDARDTIME"
        case .turksandcaicosstandardtime: "TURKSANDCAICOSSTANDARDTIME"
        case .ulaanbaatarstandardtime: "ULAANBAATARSTANDARDTIME"
        case .useasternstandardtime: "USEASTERNSTANDARDTIME"
        case .usmountainstandardtime: "USMOUNTAINSTANDARDTIME"
        case .utc: "UTC"
        case .utcPlusOne2: "UTC+12"
        case .utcPlusOne3: "UTC+13"
        case .utc02: "UTC02"
        case .utc08: "UTC08"
        case .utc09: "UTC09"
        case .utc11: "UTC11"
        case .venezuelastandardtime: "VENEZUELASTANDARDTIME"
        case .vladivostokstandardtime: "VLADIVOSTOKSTANDARDTIME"
        case .volgogradstandardtime: "VOLGOGRADSTANDARDTIME"
        case .waustraliastandardtime: "WAUSTRALIASTANDARDTIME"
        case .wcentralafricastandardtime: "WCENTRALAFRICASTANDARDTIME"
        case .westasiastandardtime: "WESTASIASTANDARDTIME"
        case .westbankstandardtime: "WESTBANKSTANDARDTIME"
        case .westpacificstandardtime: "WESTPACIFICSTANDARDTIME"
        case .weuropestandardtime: "WEUROPESTANDARDTIME"
        case .wmongoliastandardtime: "WMONGOLIASTANDARDTIME"
        case .yakutskstandardtime: "YAKUTSKSTANDARDTIME"
        case .yukonstandardtime: "YUKONSTANDARDTIME"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.OrganisationEntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNTING_PRACTICE": .accountingPractice
            case "COMPANY": .company
            case "CHARITY": .charity
            case "CLUB_OR_SOCIETY": .clubOrSociety
            case "INDIVIDUAL": .individual
            case "LOOK_THROUGH_COMPANY": .lookThroughCompany
            case "NOT_FOR_PROFIT": .notForProfit
            case "PARTNERSHIP": .partnership
            case "S_CORPORATION": .sCorporation
            case "SELF_MANAGED_SUPERANNUATION_FUND": .selfManagedSuperannuationFund
            case "SOLE_TRADER": .soleTrader
            case "SUPERANNUATION_FUND": .superannuationFund
            case "TRUST": .trust
            case "PERSONAL": .personal
            case "SINGLEMEMBERLLC": .singlememberllc
            case "CCORPORATIONLLC": .ccorporationllc
            case "PARTNERSHIPLLC": .partnershipllc
            case "SCORPORATIONLLC": .scorporationllc
            case "LLC": .llc
            case "NOTLLC": .notllc
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountingPractice: "ACCOUNTING_PRACTICE"
        case .company: "COMPANY"
        case .charity: "CHARITY"
        case .clubOrSociety: "CLUB_OR_SOCIETY"
        case .individual: "INDIVIDUAL"
        case .lookThroughCompany: "LOOK_THROUGH_COMPANY"
        case .notForProfit: "NOT_FOR_PROFIT"
        case .partnership: "PARTNERSHIP"
        case .sCorporation: "S_CORPORATION"
        case .selfManagedSuperannuationFund: "SELF_MANAGED_SUPERANNUATION_FUND"
        case .soleTrader: "SOLE_TRADER"
        case .superannuationFund: "SUPERANNUATION_FUND"
        case .trust: "TRUST"
        case .personal: "PERSONAL"
        case .singlememberllc: "SINGLEMEMBERLLC"
        case .ccorporationllc: "CCORPORATIONLLC"
        case .partnershipllc: "PARTNERSHIPLLC"
        case .scorporationllc: "SCORPORATIONLLC"
        case .llc: "LLC"
        case .notllc: "NOTLLC"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation.Edition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS": .business
            case "PARTNER": .partner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "BUSINESS"
        case .partner: "PARTNER"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Organisation {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case au
        case nz
        case global
        case uk
        case us
        case auonramp
        case nzonramp
        case globalonramp
        case ukonramp
        case usonramp
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum OrganisationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountingPractice
        case company
        case charity
        case clubOrSociety
        case individual
        case lookThroughCompany
        case notForProfit
        case partnership
        case sCorporation
        case selfManagedSuperannuationFund
        case soleTrader
        case superannuationFund
        case trust
        case personal
        case singlememberllc
        case ccorporationllc
        case partnershipllc
        case scorporationllc
        case llc
        case notllc
        case unspecified
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum BaseCurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Xero.Accounting.Organisation {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case ae
        case af
        case ag
        case ai
        case al
        case am
        case an
        case ao
        case aq
        case ar
        case `as`
        case at
        case au
        case aw
        case az
        case ba
        case bb
        case bd
        case be
        case bf
        case bg
        case bh
        case bi
        case bj
        case bl
        case bm
        case bn
        case bo
        case br
        case bs
        case bt
        case bw
        case by
        case bz
        case ca
        case cc
        case cd
        case cf
        case cg
        case ch
        case ci
        case ck
        case cl
        case cm
        case cn
        case co
        case cr
        case cu
        case cv
        case cw
        case cx
        case cy
        case cz
        case de
        case dj
        case dk
        case dm
        case `do`
        case dz
        case ec
        case ee
        case eg
        case eh
        case er
        case es
        case et
        case fi
        case fj
        case fk
        case fm
        case fo
        case fr
        case ga
        case gb
        case gd
        case ge
        case gg
        case gh
        case gi
        case gl
        case gm
        case gn
        case gq
        case gr
        case gt
        case gu
        case gw
        case gy
        case hk
        case hn
        case hr
        case ht
        case hu
        case id
        case ie
        case il
        case im
        case `in`
        case io
        case iq
        case ir
        case `is`
        case it
        case je
        case jm
        case jo
        case jp
        case ke
        case kg
        case kh
        case ki
        case km
        case kn
        case kp
        case kr
        case kw
        case ky
        case kz
        case la
        case lb
        case lc
        case li
        case lk
        case lr
        case ls
        case lt
        case lu
        case lv
        case ly
        case ma
        case mc
        case md
        case me
        case mf
        case mg
        case mh
        case mk
        case ml
        case mm
        case mn
        case mo
        case mp
        case mr
        case ms
        case mt
        case mu
        case mv
        case mw
        case mx
        case my
        case mz
        case na
        case nc
        case ne
        case ng
        case ni
        case nl
        case no
        case np
        case nr
        case nu
        case nz
        case om
        case pa
        case pe
        case pf
        case pg
        case ph
        case pk
        case pl
        case pm
        case pn
        case pr
        case ps
        case pt
        case pw
        case py
        case qa
        case re
        case ro
        case rs
        case ru
        case rw
        case sa
        case sb
        case sc
        case sd
        case se
        case sg
        case sh
        case si
        case sj
        case sk
        case sl
        case sm
        case sn
        case so
        case sr
        case ss
        case st
        case sv
        case sx
        case sy
        case sz
        case tc
        case td
        case tg
        case th
        case tj
        case tk
        case tl
        case tm
        case tn
        case to
        case tr
        case tt
        case tv
        case tw
        case tz
        case ua
        case ug
        case us
        case uy
        case uz
        case va
        case vc
        case ve
        case vg
        case vi
        case vn
        case vu
        case wf
        case ws
        case xk
        case ye
        case yt
        case za
        case zm
        case zw
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum SalesTaxBasis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payments
        case invoice
        case none
        case cash
        case accrual
        case flatratecash
        case flatrateaccrual
        case accruals
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum SalesTaxPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case quarterly1
        case quarterly2
        case quarterly3
        case annually
        case onemonths
        case twomonths
        case sixmonths
        case _1Monthly
        case _2Monthly
        case _3Monthly
        case _6Monthly
        case quarterly
        case yearly
        case none
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum Timezone: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afghanistanstandardtime
        case alaskanstandardtime
        case aleutianstandardtime
        case altaistandardtime
        case arabianstandardtime
        case arabicstandardtime
        case arabstandardtime
        case argentinastandardtime
        case astrakhanstandardtime
        case atlanticstandardtime
        case auscentralstandardtime
        case auscentralwstandardtime
        case auseasternstandardtime
        case azerbaijanstandardtime
        case azoresstandardtime
        case bahiastandardtime
        case bangladeshstandardtime
        case belarusstandardtime
        case bougainvillestandardtime
        case canadacentralstandardtime
        case capeverdestandardtime
        case caucasusstandardtime
        case cenaustraliastandardtime
        case centralamericastandardtime
        case centralasiastandardtime
        case centralbrazilianstandardtime
        case centraleuropeanstandardtime
        case centraleuropestandardtime
        case centralpacificstandardtime
        case centralstandardtime
        case centralstandardtimeMexico
        case chathamislandsstandardtime
        case chinastandardtime
        case cubastandardtime
        case datelinestandardtime
        case eafricastandardtime
        case easterislandstandardtime
        case easternstandardtime
        case easternstandardtimeMexico
        case eaustraliastandardtime
        case eeuropestandardtime
        case egyptstandardtime
        case ekaterinburgstandardtime
        case esouthamericastandardtime
        case fijistandardtime
        case flestandardtime
        case georgianstandardtime
        case gmtstandardtime
        case greenlandstandardtime
        case greenwichstandardtime
        case gtbstandardtime
        case haitistandardtime
        case hawaiianstandardtime
        case indiastandardtime
        case iranstandardtime
        case israelstandardtime
        case jordanstandardtime
        case kaliningradstandardtime
        case kamchatkastandardtime
        case koreastandardtime
        case libyastandardtime
        case lineislandsstandardtime
        case lordhowestandardtime
        case magadanstandardtime
        case magallanesstandardtime
        case marquesasstandardtime
        case mauritiusstandardtime
        case midatlanticstandardtime
        case middleeaststandardtime
        case montevideostandardtime
        case moroccostandardtime
        case mountainstandardtime
        case mountainstandardtimeMexico
        case myanmarstandardtime
        case namibiastandardtime
        case ncentralasiastandardtime
        case nepalstandardtime
        case newfoundlandstandardtime
        case newzealandstandardtime
        case norfolkstandardtime
        case northasiaeaststandardtime
        case northasiastandardtime
        case northkoreastandardtime
        case omskstandardtime
        case pacificsastandardtime
        case pacificstandardtime
        case pacificstandardtimeMexico
        case pakistanstandardtime
        case paraguaystandardtime
        case qyzylordastandardtime
        case romancestandardtime
        case russianstandardtime
        case russiatimezone10
        case russiatimezone11
        case russiatimezone3
        case saeasternstandardtime
        case saintpierrestandardtime
        case sakhalinstandardtime
        case samoastandardtime
        case saotomestandardtime
        case sapacificstandardtime
        case saratovstandardtime
        case sawesternstandardtime
        case seasiastandardtime
        case singaporestandardtime
        case southafricastandardtime
        case southsudanstandardtime
        case srilankastandardtime
        case sudanstandardtime
        case syriastandardtime
        case taipeistandardtime
        case tasmaniastandardtime
        case tocantinsstandardtime
        case tokyostandardtime
        case tomskstandardtime
        case tongastandardtime
        case transbaikalstandardtime
        case turkeystandardtime
        case turksandcaicosstandardtime
        case ulaanbaatarstandardtime
        case useasternstandardtime
        case usmountainstandardtime
        case utc
        case utcPlusOne2
        case utcPlusOne3
        case utc02
        case utc08
        case utc09
        case utc11
        case venezuelastandardtime
        case vladivostokstandardtime
        case volgogradstandardtime
        case waustraliastandardtime
        case wcentralafricastandardtime
        case westasiastandardtime
        case westbankstandardtime
        case westpacificstandardtime
        case weuropestandardtime
        case wmongoliastandardtime
        case yakutskstandardtime
        case yukonstandardtime
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum OrganisationEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountingPractice
        case company
        case charity
        case clubOrSociety
        case individual
        case lookThroughCompany
        case notForProfit
        case partnership
        case sCorporation
        case selfManagedSuperannuationFund
        case soleTrader
        case superannuationFund
        case trust
        case personal
        case singlememberllc
        case ccorporationllc
        case partnershipllc
        case scorporationllc
        case llc
        case notllc
        case unspecified
        case other(String)
    }
}

extension Xero.Accounting.Organisation {
    public enum Edition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case partner
        case other(String)
    }
}
