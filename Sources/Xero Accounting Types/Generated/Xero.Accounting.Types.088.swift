import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CISOrgSetting: Hashable, Sendable, JSON.Coded {
        @Named("CISContractorEnabled")
        public var cisContractorEnabled: Bool?
        @Named("CISSubContractorEnabled")
        public var cisSubContractorEnabled: Bool?
        @Named("Rate")
        public var rate: Double?

        public init(cisContractorEnabled: Bool? = nil, cisSubContractorEnabled: Bool? = nil, rate: Double? = nil) {
            self.cisContractorEnabled = cisContractorEnabled
            self.cisSubContractorEnabled = cisSubContractorEnabled
            self.rate = rate
        }
    }
}
