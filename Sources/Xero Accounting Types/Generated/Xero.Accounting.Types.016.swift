import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CISSettings: Hashable, Sendable, JSON.Coded {
        @Named("CISSettings")
        public var cisSettings: [Xero.Accounting.CISSetting]?

        public init(cisSettings: [Xero.Accounting.CISSetting]? = nil) {
            self.cisSettings = cisSettings
        }
    }
}
