public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var currency: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(amount: Double, currency: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.amount = amount
            self.currency = currency
            self.id = id
        }
    }
}
