import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        @Named("Actions")
        public var actions: [Xero.Accounting.Action]?

        public init(actions: [Xero.Accounting.Action]? = nil) {
            self.actions = actions
        }
    }
}
