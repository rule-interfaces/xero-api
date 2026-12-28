public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemTracking: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Option")
        public var option: String?

        public init(trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, option: String? = nil) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.option = option
        }
    }
}
