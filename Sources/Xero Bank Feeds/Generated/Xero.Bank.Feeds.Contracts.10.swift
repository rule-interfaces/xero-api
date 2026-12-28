public import Coder
public import IETF_RFC_9562
public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path {
    public struct Statement: Sendable {
        package let contract: XeroBankFeedsContracts.API
        package let statementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Bank.Feeds.Path {
    public func statement(_ statementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Bank.Feeds.Path.Statement { .init(contract: contract, statementId: statementId) }
}

extension Xero.Bank.Feeds.Path.Statement {
    public func get() async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statement { try await self.contract.statements.get(statementId: self.statementId) }
}
