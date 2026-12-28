public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("categoryName")
        public var categoryName: String
        @Named("optionId")
        public var optionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("optionName")
        public var optionName: String

        public init(categoryName: String, optionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, optionName: String) {
            self.categoryName = categoryName
            self.optionId = optionId
            self.optionName = optionName
        }
    }
}
