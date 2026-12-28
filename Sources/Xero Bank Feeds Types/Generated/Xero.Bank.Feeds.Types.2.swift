public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedConnection: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountToken")
        public var accountToken: String?
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("accountName")
        public var accountName: String?
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountType")
        public var accountType: Xero.Bank.Feeds.FeedConnection.AccountType?
        public var currency: Xero.Bank.Feeds.FeedConnection.Currency?
        public var country: Xero.Bank.Feeds.FeedConnection.Country?
        public var status: Xero.Bank.Feeds.FeedConnection.Status?
        public var error: Xero.Bank.Feeds.Error?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: String? = nil,
            accountNumber: String? = nil,
            accountName: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountType: Xero.Bank.Feeds.FeedConnection.AccountType? = nil,
            currency: Xero.Bank.Feeds.FeedConnection.Currency? = nil,
            country: Xero.Bank.Feeds.FeedConnection.Country? = nil,
            status: Xero.Bank.Feeds.FeedConnection.Status? = nil,
            error: Xero.Bank.Feeds.Error? = nil
        ) {
            self.id = id
            self.accountToken = accountToken
            self.accountNumber = accountNumber
            self.accountName = accountName
            self.accountId = accountId
            self.accountType = accountType
            self.currency = currency
            self.country = country
            self.status = status
            self.error = error
        }
    }
}

extension Xero.Bank.Feeds.FeedConnection.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CREDITCARD": .creditcard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .creditcard: "CREDITCARD"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.FeedConnection.Currency {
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
            case "BZD": .bzd
            case "CAD": .cad
            case "CDF": .cdf
            case "CHF": .chf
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
            case "EGP": .egp
            case "ERN": .ern
            case "ETB": .etb
            case "EUR": .eur
            case "FJD": .fjd
            case "FKP": .fkp
            case "GBP": .gbp
            case "GEL": .gel
            case "GGP": .ggp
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
            case "IMP": .imp
            case "INR": .inr
            case "IQD": .iqd
            case "IRR": .irr
            case "ISK": .isk
            case "JEP": .jep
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
            case "LYD": .lyd
            case "MAD": .mad
            case "MDL": .mdl
            case "MGA": .mga
            case "MKD": .mkd
            case "MMK": .mmk
            case "MNT": .mnt
            case "MOP": .mop
            case "MRU": .mru
            case "MUR": .mur
            case "MVR": .mvr
            case "MWK": .mwk
            case "MXN": .mxn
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
            case "SLL": .sll
            case "SOS": .sos
            case "SPL": .spl
            case "SRD": .srd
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
            case "TVD": .tvd
            case "TWD": .twd
            case "TZS": .tzs
            case "UAH": .uah
            case "UGX": .ugx
            case "USD": .usd
            case "UYU": .uyu
            case "UZS": .uzs
            case "VEF": .vef
            case "VND": .vnd
            case "VUV": .vuv
            case "WST": .wst
            case "XAF": .xaf
            case "XCD": .xcd
            case "XDR": .xdr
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
        case .bzd: "BZD"
        case .cad: "CAD"
        case .cdf: "CDF"
        case .chf: "CHF"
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
        case .egp: "EGP"
        case .ern: "ERN"
        case .etb: "ETB"
        case .eur: "EUR"
        case .fjd: "FJD"
        case .fkp: "FKP"
        case .gbp: "GBP"
        case .gel: "GEL"
        case .ggp: "GGP"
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
        case .imp: "IMP"
        case .inr: "INR"
        case .iqd: "IQD"
        case .irr: "IRR"
        case .isk: "ISK"
        case .jep: "JEP"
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
        case .lyd: "LYD"
        case .mad: "MAD"
        case .mdl: "MDL"
        case .mga: "MGA"
        case .mkd: "MKD"
        case .mmk: "MMK"
        case .mnt: "MNT"
        case .mop: "MOP"
        case .mru: "MRU"
        case .mur: "MUR"
        case .mvr: "MVR"
        case .mwk: "MWK"
        case .mxn: "MXN"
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
        case .sll: "SLL"
        case .sos: "SOS"
        case .spl: "SPL"
        case .srd: "SRD"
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
        case .tvd: "TVD"
        case .twd: "TWD"
        case .tzs: "TZS"
        case .uah: "UAH"
        case .ugx: "UGX"
        case .usd: "USD"
        case .uyu: "UYU"
        case .uzs: "UZS"
        case .vef: "VEF"
        case .vnd: "VND"
        case .vuv: "VUV"
        case .wst: "WST"
        case .xaf: "XAF"
        case .xcd: "XCD"
        case .xdr: "XDR"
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

extension Xero.Bank.Feeds.FeedConnection.Country {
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

extension Xero.Bank.Feeds.FeedConnection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.FeedConnection {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case creditcard
        case other(String)
    }
}

extension Xero.Bank.Feeds.FeedConnection {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case bzd
        case cad
        case cdf
        case chf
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
        case egp
        case ern
        case etb
        case eur
        case fjd
        case fkp
        case gbp
        case gel
        case ggp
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
        case imp
        case inr
        case iqd
        case irr
        case isk
        case jep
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
        case lyd
        case mad
        case mdl
        case mga
        case mkd
        case mmk
        case mnt
        case mop
        case mru
        case mur
        case mvr
        case mwk
        case mxn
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
        case sll
        case sos
        case spl
        case srd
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
        case tvd
        case twd
        case tzs
        case uah
        case ugx
        case usd
        case uyu
        case uzs
        case vef
        case vnd
        case vuv
        case wst
        case xaf
        case xcd
        case xdr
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

extension Xero.Bank.Feeds.FeedConnection {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Xero.Bank.Feeds.FeedConnection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case rejected
        case other(String)
    }
}
