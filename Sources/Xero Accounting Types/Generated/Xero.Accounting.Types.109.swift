import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportFields: Hashable, Sendable, JSON.Coded {
        @Named("FieldID")
        public var fieldId: String?
        @Named("Description")
        public var description: String?
        @Named("Value")
        public var value: String?

        public init(fieldId: String? = nil, description: String? = nil, value: String? = nil) {
            self.fieldId = fieldId
            self.description = description
            self.value = value
        }
    }
}
