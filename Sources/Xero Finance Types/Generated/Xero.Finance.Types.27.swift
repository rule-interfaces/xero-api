import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrialBalanceMovement: Hashable, Sendable, JSON.Coded {
        public var debits: Double?
        public var credits: Double?
        public var movement: Xero.Finance.TrialBalanceEntry?
        @Named("signedMovement")
        public var signedMovement: Double?

        public init(debits: Double? = nil, credits: Double? = nil, movement: Xero.Finance.TrialBalanceEntry? = nil, signedMovement: Double? = nil) {
            self.debits = debits
            self.credits = credits
            self.movement = movement
            self.signedMovement = signedMovement
        }
    }
}
