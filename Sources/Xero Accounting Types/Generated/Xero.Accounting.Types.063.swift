import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategories: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategories")
        public var trackingCategories: [Xero.Accounting.TrackingCategory]?

        public init(trackingCategories: [Xero.Accounting.TrackingCategory]? = nil) {
            self.trackingCategories = trackingCategories
        }
    }
}
