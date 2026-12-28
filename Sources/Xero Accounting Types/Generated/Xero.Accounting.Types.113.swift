import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportCell: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: String?
        @Named("Attributes")
        public var attributes: [Xero.Accounting.ReportAttribute]?

        public init(value: String? = nil, attributes: [Xero.Accounting.ReportAttribute]? = nil) {
            self.value = value
            self.attributes = attributes
        }
    }
}
