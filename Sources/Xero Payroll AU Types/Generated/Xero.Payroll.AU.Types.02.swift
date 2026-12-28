public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employee: Hashable, Sendable, JSON.Coded {
        @Named("FirstName")
        public var firstName: String
        @Named("LastName")
        public var lastName: String
        @Named("DateOfBirth")
        public var dateOfBirth: String
        @Named("HomeAddress")
        public var homeAddress: Xero.Payroll.AU.HomeAddress?
        @Named("StartDate")
        public var startDate: String?
        @Named("Title")
        public var title: String?
        @Named("MiddleNames")
        public var middleNames: String?
        @Named("Email")
        public var email: String?
        @Named("Gender")
        public var gender: Xero.Payroll.AU.Employee.Gender?
        @Named("Phone")
        public var phone: String?
        @Named("Mobile")
        public var mobile: String?
        @Named("TwitterUserName")
        public var twitterUserName: String?
        @Named("IsAuthorisedToApproveLeave")
        public var isAuthorisedToApproveLeave: Bool?
        @Named("IsAuthorisedToApproveTimesheets")
        public var isAuthorisedToApproveTimesheets: Bool?
        @Named("JobTitle")
        public var jobTitle: String?
        @Named("Classification")
        public var classification: String?
        @Named("OrdinaryEarningsRateID")
        public var ordinaryEarningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PayrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("EmployeeGroupName")
        public var employeeGroupName: String?
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TerminationDate")
        public var terminationDate: String?
        @Named("TerminationReason")
        public var terminationReason: Xero.Payroll.AU.Employee.TerminationReason?
        @Named("BankAccounts")
        public var bankAccounts: [Xero.Payroll.AU.BankAccount]?
        @Named("PayTemplate")
        public var payTemplate: Xero.Payroll.AU.PayTemplate?
        @Named("OpeningBalances")
        public var openingBalances: Xero.Payroll.AU.OpeningBalances?
        @Named("TaxDeclaration")
        public var taxDeclaration: Xero.Payroll.AU.TaxDeclaration?
        @Named("IncomeType")
        public var incomeType: Xero.Payroll.AU.Employee.IncomeType?
        @Named("EmploymentType")
        public var employmentType: Xero.Payroll.AU.Employee.EmploymentType?
        @Named("CountryOfResidence")
        public var countryOfResidence: Xero.Payroll.AU.Employee.CountryOfResidence?
        @Named("IsSTP2Qualified")
        public var isStp2Qualified: Bool?
        @Named("LeaveBalances")
        public var leaveBalances: [Xero.Payroll.AU.LeaveBalance]?
        @Named("SuperMemberships")
        public var superMemberships: [Xero.Payroll.AU.SuperMembership]?
        @Named("Status")
        public var status: Xero.Payroll.AU.Employee.Status?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        @inline(never)
        public init(
            firstName: String,
            lastName: String,
            dateOfBirth: String,
            homeAddress: Xero.Payroll.AU.HomeAddress? = nil,
            startDate: String? = nil,
            title: String? = nil,
            middleNames: String? = nil,
            email: String? = nil,
            gender: Xero.Payroll.AU.Employee.Gender? = nil,
            phone: String? = nil,
            mobile: String? = nil,
            twitterUserName: String? = nil,
            isAuthorisedToApproveLeave: Bool? = nil,
            isAuthorisedToApproveTimesheets: Bool? = nil,
            jobTitle: String? = nil,
            classification: String? = nil,
            ordinaryEarningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            employeeGroupName: String? = nil,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            terminationDate: String? = nil,
            terminationReason: Xero.Payroll.AU.Employee.TerminationReason? = nil,
            bankAccounts: [Xero.Payroll.AU.BankAccount]? = nil,
            payTemplate: Xero.Payroll.AU.PayTemplate? = nil,
            openingBalances: Xero.Payroll.AU.OpeningBalances? = nil,
            taxDeclaration: Xero.Payroll.AU.TaxDeclaration? = nil,
            incomeType: Xero.Payroll.AU.Employee.IncomeType? = nil,
            employmentType: Xero.Payroll.AU.Employee.EmploymentType? = nil,
            countryOfResidence: Xero.Payroll.AU.Employee.CountryOfResidence? = nil,
            isStp2Qualified: Bool? = nil,
            leaveBalances: [Xero.Payroll.AU.LeaveBalance]? = nil,
            superMemberships: [Xero.Payroll.AU.SuperMembership]? = nil,
            status: Xero.Payroll.AU.Employee.Status? = nil,
            updatedDateUtc: String? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.homeAddress = homeAddress
            self.startDate = startDate
            self.title = title
            self.middleNames = middleNames
            self.email = email
            self.gender = gender
            self.phone = phone
            self.mobile = mobile
            self.twitterUserName = twitterUserName
            self.isAuthorisedToApproveLeave = isAuthorisedToApproveLeave
            self.isAuthorisedToApproveTimesheets = isAuthorisedToApproveTimesheets
            self.jobTitle = jobTitle
            self.classification = classification
            self.ordinaryEarningsRateId = ordinaryEarningsRateId
            self.payrollCalendarId = payrollCalendarId
            self.employeeGroupName = employeeGroupName
            self.employeeId = employeeId
            self.terminationDate = terminationDate
            self.terminationReason = terminationReason
            self.bankAccounts = bankAccounts
            self.payTemplate = payTemplate
            self.openingBalances = openingBalances
            self.taxDeclaration = taxDeclaration
            self.incomeType = incomeType
            self.employmentType = employmentType
            self.countryOfResidence = countryOfResidence
            self.isStp2Qualified = isStp2Qualified
            self.leaveBalances = leaveBalances
            self.superMemberships = superMemberships
            self.status = status
            self.updatedDateUtc = updatedDateUtc
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.Employee.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N": .n
            case "M": .m
            case "F": .f
            case "I": .i
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .n: "N"
        case .m: "M"
        case .f: "F"
        case .i: "I"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee.TerminationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "V": .v
            case "I": .i
            case "D": .d
            case "R": .r
            case "F": .f
            case "C": .c
            case "T": .t
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v: "V"
        case .i: "I"
        case .d: "D"
        case .r: "R"
        case .f: "F"
        case .c: "C"
        case .t: "T"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee.IncomeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SALARYANDWAGES": .salaryandwages
            case "WORKINGHOLIDAYMAKER": .workingholidaymaker
            case "NONEMPLOYEE": .nonemployee
            case "CLOSELYHELDPAYEES": .closelyheldpayees
            case "LABOURHIRE": .labourhire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salaryandwages: "SALARYANDWAGES"
        case .workingholidaymaker: "WORKINGHOLIDAYMAKER"
        case .nonemployee: "NONEMPLOYEE"
        case .closelyheldpayees: "CLOSELYHELDPAYEES"
        case .labourhire: "LABOURHIRE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee.EmploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMPLOYEE": .employee
            case "CONTRACTOR": .contractor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .employee: "EMPLOYEE"
        case .contractor: "CONTRACTOR"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee.CountryOfResidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AF": .af
            case "AX": .ax
            case "AL": .al
            case "DZ": .dz
            case "AS": .`as`
            case "AD": .ad
            case "AO": .ao
            case "AI": .ai
            case "AQ": .aq
            case "AG": .ag
            case "AR": .ar
            case "AM": .am
            case "AW": .aw
            case "AU": .au
            case "AT": .at
            case "AZ": .az
            case "BS": .bs
            case "BH": .bh
            case "BD": .bd
            case "BB": .bb
            case "BY": .by
            case "BE": .be
            case "BZ": .bz
            case "BJ": .bj
            case "BM": .bm
            case "BT": .bt
            case "BO": .bo
            case "BA": .ba
            case "BW": .bw
            case "BV": .bv
            case "BR": .br
            case "IO": .io
            case "BN": .bn
            case "BG": .bg
            case "BF": .bf
            case "BI": .bi
            case "KH": .kh
            case "CM": .cm
            case "CA": .ca
            case "CV": .cv
            case "KY": .ky
            case "CF": .cf
            case "TD": .td
            case "CL": .cl
            case "CN": .cn
            case "CX": .cx
            case "CC": .cc
            case "CO": .co
            case "KM": .km
            case "CG": .cg
            case "CD": .cd
            case "CK": .ck
            case "CR": .cr
            case "CI": .ci
            case "HR": .hr
            case "CU": .cu
            case "CY": .cy
            case "CZ": .cz
            case "DK": .dk
            case "DJ": .dj
            case "DM": .dm
            case "DO": .`do`
            case "EC": .ec
            case "EG": .eg
            case "SV": .sv
            case "GQ": .gq
            case "ER": .er
            case "EE": .ee
            case "ET": .et
            case "FK": .fk
            case "FO": .fo
            case "FJ": .fj
            case "FI": .fi
            case "FR": .fr
            case "GF": .gf
            case "PF": .pf
            case "TF": .tf
            case "GA": .ga
            case "GM": .gm
            case "GE": .ge
            case "DE": .de
            case "GH": .gh
            case "GI": .gi
            case "GR": .gr
            case "GL": .gl
            case "GD": .gd
            case "GP": .gp
            case "GU": .gu
            case "GT": .gt
            case "GG": .gg
            case "GN": .gn
            case "GW": .gw
            case "GY": .gy
            case "HT": .ht
            case "HM": .hm
            case "VA": .va
            case "HN": .hn
            case "HK": .hk
            case "HU": .hu
            case "IS": .`is`
            case "IN": .`in`
            case "ID": .id
            case "IR": .ir
            case "IQ": .iq
            case "IE": .ie
            case "IM": .im
            case "IL": .il
            case "IT": .it
            case "JM": .jm
            case "JP": .jp
            case "JE": .je
            case "JO": .jo
            case "KZ": .kz
            case "KE": .ke
            case "KI": .ki
            case "KP": .kp
            case "KR": .kr
            case "KW": .kw
            case "KG": .kg
            case "LA": .la
            case "LV": .lv
            case "LB": .lb
            case "LS": .ls
            case "LR": .lr
            case "LY": .ly
            case "LI": .li
            case "LT": .lt
            case "LU": .lu
            case "MO": .mo
            case "MK": .mk
            case "MG": .mg
            case "MW": .mw
            case "MY": .my
            case "MV": .mv
            case "ML": .ml
            case "MT": .mt
            case "MH": .mh
            case "MQ": .mq
            case "MR": .mr
            case "MU": .mu
            case "YT": .yt
            case "MX": .mx
            case "FM": .fm
            case "MD": .md
            case "MC": .mc
            case "MN": .mn
            case "ME": .me
            case "MS": .ms
            case "MA": .ma
            case "MZ": .mz
            case "MM": .mm
            case "NA": .na
            case "NR": .nr
            case "NP": .np
            case "NL": .nl
            case "AN": .an
            case "NC": .nc
            case "NZ": .nz
            case "NI": .ni
            case "NE": .ne
            case "NG": .ng
            case "NU": .nu
            case "NF": .nf
            case "MP": .mp
            case "NO": .no
            case "OM": .om
            case "PK": .pk
            case "PW": .pw
            case "PS": .ps
            case "PA": .pa
            case "PG": .pg
            case "PY": .py
            case "PE": .pe
            case "PH": .ph
            case "PN": .pn
            case "PL": .pl
            case "PT": .pt
            case "PR": .pr
            case "QA": .qa
            case "RE": .re
            case "RO": .ro
            case "RU": .ru
            case "RW": .rw
            case "BL": .bl
            case "SH": .sh
            case "KN": .kn
            case "LC": .lc
            case "MF": .mf
            case "PM": .pm
            case "VC": .vc
            case "WS": .ws
            case "SM": .sm
            case "ST": .st
            case "SA": .sa
            case "SN": .sn
            case "RS": .rs
            case "SC": .sc
            case "SL": .sl
            case "SG": .sg
            case "SK": .sk
            case "SI": .si
            case "SB": .sb
            case "SO": .so
            case "ZA": .za
            case "GS": .gs
            case "ES": .es
            case "LK": .lk
            case "SD": .sd
            case "SR": .sr
            case "SJ": .sj
            case "SZ": .sz
            case "SE": .se
            case "CH": .ch
            case "SY": .sy
            case "TW": .tw
            case "TJ": .tj
            case "TZ": .tz
            case "TH": .th
            case "TL": .tl
            case "TG": .tg
            case "TK": .tk
            case "TO": .to
            case "TT": .tt
            case "TN": .tn
            case "TR": .tr
            case "TM": .tm
            case "TC": .tc
            case "TV": .tv
            case "UG": .ug
            case "UA": .ua
            case "AE": .ae
            case "GB": .gb
            case "US": .us
            case "UM": .um
            case "UY": .uy
            case "UZ": .uz
            case "VU": .vu
            case "VE": .ve
            case "VN": .vn
            case "VG": .vg
            case "VI": .vi
            case "WF": .wf
            case "EH": .eh
            case "YE": .ye
            case "ZM": .zm
            case "ZW": .zw
            case "BQ": .bq
            case "CW": .cw
            case "SX": .sx
            case "SS": .ss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .af: "AF"
        case .ax: "AX"
        case .al: "AL"
        case .dz: "DZ"
        case .`as`: "AS"
        case .ad: "AD"
        case .ao: "AO"
        case .ai: "AI"
        case .aq: "AQ"
        case .ag: "AG"
        case .ar: "AR"
        case .am: "AM"
        case .aw: "AW"
        case .au: "AU"
        case .at: "AT"
        case .az: "AZ"
        case .bs: "BS"
        case .bh: "BH"
        case .bd: "BD"
        case .bb: "BB"
        case .by: "BY"
        case .be: "BE"
        case .bz: "BZ"
        case .bj: "BJ"
        case .bm: "BM"
        case .bt: "BT"
        case .bo: "BO"
        case .ba: "BA"
        case .bw: "BW"
        case .bv: "BV"
        case .br: "BR"
        case .io: "IO"
        case .bn: "BN"
        case .bg: "BG"
        case .bf: "BF"
        case .bi: "BI"
        case .kh: "KH"
        case .cm: "CM"
        case .ca: "CA"
        case .cv: "CV"
        case .ky: "KY"
        case .cf: "CF"
        case .td: "TD"
        case .cl: "CL"
        case .cn: "CN"
        case .cx: "CX"
        case .cc: "CC"
        case .co: "CO"
        case .km: "KM"
        case .cg: "CG"
        case .cd: "CD"
        case .ck: "CK"
        case .cr: "CR"
        case .ci: "CI"
        case .hr: "HR"
        case .cu: "CU"
        case .cy: "CY"
        case .cz: "CZ"
        case .dk: "DK"
        case .dj: "DJ"
        case .dm: "DM"
        case .`do`: "DO"
        case .ec: "EC"
        case .eg: "EG"
        case .sv: "SV"
        case .gq: "GQ"
        case .er: "ER"
        case .ee: "EE"
        case .et: "ET"
        case .fk: "FK"
        case .fo: "FO"
        case .fj: "FJ"
        case .fi: "FI"
        case .fr: "FR"
        case .gf: "GF"
        case .pf: "PF"
        case .tf: "TF"
        case .ga: "GA"
        case .gm: "GM"
        case .ge: "GE"
        case .de: "DE"
        case .gh: "GH"
        case .gi: "GI"
        case .gr: "GR"
        case .gl: "GL"
        case .gd: "GD"
        case .gp: "GP"
        case .gu: "GU"
        case .gt: "GT"
        case .gg: "GG"
        case .gn: "GN"
        case .gw: "GW"
        case .gy: "GY"
        case .ht: "HT"
        case .hm: "HM"
        case .va: "VA"
        case .hn: "HN"
        case .hk: "HK"
        case .hu: "HU"
        case .`is`: "IS"
        case .`in`: "IN"
        case .id: "ID"
        case .ir: "IR"
        case .iq: "IQ"
        case .ie: "IE"
        case .im: "IM"
        case .il: "IL"
        case .it: "IT"
        case .jm: "JM"
        case .jp: "JP"
        case .je: "JE"
        case .jo: "JO"
        case .kz: "KZ"
        case .ke: "KE"
        case .ki: "KI"
        case .kp: "KP"
        case .kr: "KR"
        case .kw: "KW"
        case .kg: "KG"
        case .la: "LA"
        case .lv: "LV"
        case .lb: "LB"
        case .ls: "LS"
        case .lr: "LR"
        case .ly: "LY"
        case .li: "LI"
        case .lt: "LT"
        case .lu: "LU"
        case .mo: "MO"
        case .mk: "MK"
        case .mg: "MG"
        case .mw: "MW"
        case .my: "MY"
        case .mv: "MV"
        case .ml: "ML"
        case .mt: "MT"
        case .mh: "MH"
        case .mq: "MQ"
        case .mr: "MR"
        case .mu: "MU"
        case .yt: "YT"
        case .mx: "MX"
        case .fm: "FM"
        case .md: "MD"
        case .mc: "MC"
        case .mn: "MN"
        case .me: "ME"
        case .ms: "MS"
        case .ma: "MA"
        case .mz: "MZ"
        case .mm: "MM"
        case .na: "NA"
        case .nr: "NR"
        case .np: "NP"
        case .nl: "NL"
        case .an: "AN"
        case .nc: "NC"
        case .nz: "NZ"
        case .ni: "NI"
        case .ne: "NE"
        case .ng: "NG"
        case .nu: "NU"
        case .nf: "NF"
        case .mp: "MP"
        case .no: "NO"
        case .om: "OM"
        case .pk: "PK"
        case .pw: "PW"
        case .ps: "PS"
        case .pa: "PA"
        case .pg: "PG"
        case .py: "PY"
        case .pe: "PE"
        case .ph: "PH"
        case .pn: "PN"
        case .pl: "PL"
        case .pt: "PT"
        case .pr: "PR"
        case .qa: "QA"
        case .re: "RE"
        case .ro: "RO"
        case .ru: "RU"
        case .rw: "RW"
        case .bl: "BL"
        case .sh: "SH"
        case .kn: "KN"
        case .lc: "LC"
        case .mf: "MF"
        case .pm: "PM"
        case .vc: "VC"
        case .ws: "WS"
        case .sm: "SM"
        case .st: "ST"
        case .sa: "SA"
        case .sn: "SN"
        case .rs: "RS"
        case .sc: "SC"
        case .sl: "SL"
        case .sg: "SG"
        case .sk: "SK"
        case .si: "SI"
        case .sb: "SB"
        case .so: "SO"
        case .za: "ZA"
        case .gs: "GS"
        case .es: "ES"
        case .lk: "LK"
        case .sd: "SD"
        case .sr: "SR"
        case .sj: "SJ"
        case .sz: "SZ"
        case .se: "SE"
        case .ch: "CH"
        case .sy: "SY"
        case .tw: "TW"
        case .tj: "TJ"
        case .tz: "TZ"
        case .th: "TH"
        case .tl: "TL"
        case .tg: "TG"
        case .tk: "TK"
        case .to: "TO"
        case .tt: "TT"
        case .tn: "TN"
        case .tr: "TR"
        case .tm: "TM"
        case .tc: "TC"
        case .tv: "TV"
        case .ug: "UG"
        case .ua: "UA"
        case .ae: "AE"
        case .gb: "GB"
        case .us: "US"
        case .um: "UM"
        case .uy: "UY"
        case .uz: "UZ"
        case .vu: "VU"
        case .ve: "VE"
        case .vn: "VN"
        case .vg: "VG"
        case .vi: "VI"
        case .wf: "WF"
        case .eh: "EH"
        case .ye: "YE"
        case .zm: "ZM"
        case .zw: "ZW"
        case .bq: "BQ"
        case .cw: "CW"
        case .sx: "SX"
        case .ss: "SS"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "TERMINATED": .terminated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .terminated: "TERMINATED"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Employee {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case m
        case f
        case i
        case other(String)
    }
}

extension Xero.Payroll.AU.Employee {
    public enum TerminationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v
        case i
        case d
        case r
        case f
        case c
        case t
        case other(String)
    }
}

extension Xero.Payroll.AU.Employee {
    public enum IncomeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salaryandwages
        case workingholidaymaker
        case nonemployee
        case closelyheldpayees
        case labourhire
        case other(String)
    }
}

extension Xero.Payroll.AU.Employee {
    public enum EmploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case employee
        case contractor
        case other(String)
    }
}

extension Xero.Payroll.AU.Employee {
    public enum CountryOfResidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case af
        case ax
        case al
        case dz
        case `as`
        case ad
        case ao
        case ai
        case aq
        case ag
        case ar
        case am
        case aw
        case au
        case at
        case az
        case bs
        case bh
        case bd
        case bb
        case by
        case be
        case bz
        case bj
        case bm
        case bt
        case bo
        case ba
        case bw
        case bv
        case br
        case io
        case bn
        case bg
        case bf
        case bi
        case kh
        case cm
        case ca
        case cv
        case ky
        case cf
        case td
        case cl
        case cn
        case cx
        case cc
        case co
        case km
        case cg
        case cd
        case ck
        case cr
        case ci
        case hr
        case cu
        case cy
        case cz
        case dk
        case dj
        case dm
        case `do`
        case ec
        case eg
        case sv
        case gq
        case er
        case ee
        case et
        case fk
        case fo
        case fj
        case fi
        case fr
        case gf
        case pf
        case tf
        case ga
        case gm
        case ge
        case de
        case gh
        case gi
        case gr
        case gl
        case gd
        case gp
        case gu
        case gt
        case gg
        case gn
        case gw
        case gy
        case ht
        case hm
        case va
        case hn
        case hk
        case hu
        case `is`
        case `in`
        case id
        case ir
        case iq
        case ie
        case im
        case il
        case it
        case jm
        case jp
        case je
        case jo
        case kz
        case ke
        case ki
        case kp
        case kr
        case kw
        case kg
        case la
        case lv
        case lb
        case ls
        case lr
        case ly
        case li
        case lt
        case lu
        case mo
        case mk
        case mg
        case mw
        case my
        case mv
        case ml
        case mt
        case mh
        case mq
        case mr
        case mu
        case yt
        case mx
        case fm
        case md
        case mc
        case mn
        case me
        case ms
        case ma
        case mz
        case mm
        case na
        case nr
        case np
        case nl
        case an
        case nc
        case nz
        case ni
        case ne
        case ng
        case nu
        case nf
        case mp
        case no
        case om
        case pk
        case pw
        case ps
        case pa
        case pg
        case py
        case pe
        case ph
        case pn
        case pl
        case pt
        case pr
        case qa
        case re
        case ro
        case ru
        case rw
        case bl
        case sh
        case kn
        case lc
        case mf
        case pm
        case vc
        case ws
        case sm
        case st
        case sa
        case sn
        case rs
        case sc
        case sl
        case sg
        case sk
        case si
        case sb
        case so
        case za
        case gs
        case es
        case lk
        case sd
        case sr
        case sj
        case sz
        case se
        case ch
        case sy
        case tw
        case tj
        case tz
        case th
        case tl
        case tg
        case tk
        case to
        case tt
        case tn
        case tr
        case tm
        case tc
        case tv
        case ug
        case ua
        case ae
        case gb
        case us
        case um
        case uy
        case uz
        case vu
        case ve
        case vn
        case vg
        case vi
        case wf
        case eh
        case ye
        case zm
        case zw
        case bq
        case cw
        case sx
        case ss
        case other(String)
    }
}

extension Xero.Payroll.AU.Employee {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case terminated
        case other(String)
    }
}
