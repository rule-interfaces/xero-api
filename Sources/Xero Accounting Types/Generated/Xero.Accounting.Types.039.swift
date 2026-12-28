import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CISOrgSettings: Hashable, Sendable, JSON.Coded {
        @Named("CISSettings")
        public var cisSettings: [Xero.Accounting.CISOrgSetting]?

        public init(cisSettings: [Xero.Accounting.CISOrgSetting]? = nil) {
            self.cisSettings = cisSettings
        }
    }
}
