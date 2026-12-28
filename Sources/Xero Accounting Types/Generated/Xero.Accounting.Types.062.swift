import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingOptions: Hashable, Sendable, JSON.Coded {
        @Named("Options")
        public var options: [Xero.Accounting.TrackingOption]?

        public init(options: [Xero.Accounting.TrackingOption]? = nil) {
            self.options = options
        }
    }
}
