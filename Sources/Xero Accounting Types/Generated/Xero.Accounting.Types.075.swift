import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesTrackingCategory: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryName")
        public var trackingCategoryName: String?
        @Named("TrackingOptionName")
        public var trackingOptionName: String?

        public init(trackingCategoryName: String? = nil, trackingOptionName: String? = nil) {
            self.trackingCategoryName = trackingCategoryName
            self.trackingOptionName = trackingOptionName
        }
    }
}
