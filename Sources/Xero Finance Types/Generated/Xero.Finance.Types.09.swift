import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankStatementResponse: Hashable, Sendable, JSON.Coded {
        @Named("statementLines")
        public var statementLines: Xero.Finance.StatementLinesResponse?
        @Named("currentStatement")
        public var currentStatement: Xero.Finance.CurrentStatementResponse?

        public init(statementLines: Xero.Finance.StatementLinesResponse? = nil, currentStatement: Xero.Finance.CurrentStatementResponse? = nil) {
            self.statementLines = statementLines
            self.currentStatement = currentStatement
        }
    }
}
