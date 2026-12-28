import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverpaymentWebhookEvent: Hashable, Sendable, JSON.Coded {
        public var events: [Xero.Webhooks.OverpaymentEventItem]
        @Named("lastEventSequence")
        public var lastEventSequence: Int64
        @Named("firstEventSequence")
        public var firstEventSequence: Int64
        public var entropy: String

        public init(events: [Xero.Webhooks.OverpaymentEventItem], lastEventSequence: Int64, firstEventSequence: Int64, entropy: String) {
            self.events = events
            self.lastEventSequence = lastEventSequence
            self.firstEventSequence = firstEventSequence
            self.entropy = entropy
        }
    }
}
