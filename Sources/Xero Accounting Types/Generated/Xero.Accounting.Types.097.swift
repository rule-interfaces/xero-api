public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemItem: Hashable, Sendable, JSON.Coded {
        @Named("Code")
        public var code: String?
        @Named("Name")
        public var name: String?
        @Named("ItemID")
        public var itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(code: String? = nil, name: String? = nil, itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.code = code
            self.name = name
            self.itemId = itemId
        }
    }
}
