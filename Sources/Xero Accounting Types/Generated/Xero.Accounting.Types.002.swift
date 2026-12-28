import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationError: Hashable, Sendable, JSON.Coded {
        @Named("Message")
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
