public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds.Path {
    public struct Statements: Sendable {
        package let contract: XeroBankFeedsContracts.API
    }
}

extension Xero.Bank.Feeds.Path {
    public var statements: Xero.Bank.Feeds.Path.Statements { .init(contract: contract) }
}

extension Xero.Bank.Feeds.Path.Statements {
    public func list(page: Int32? = nil, pageSize: Int32? = nil, xeroApplicationId: String? = nil, xeroUserId: String? = nil) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements {
        try await self.contract.statements.list(
            XeroBankFeedsContracts.API.Statements.Request.ListQuery(page: page, pageSize: pageSize),
            XeroBankFeedsContracts.API.Statements.Request.ListHeaders(xeroApplicationId: xeroApplicationId, xeroUserId: xeroUserId)
        )
    }

    public func create(
        pagination: Xero.Bank.Feeds.Pagination? = nil,
        items: [Xero.Bank.Feeds.Statement]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Bank.Feeds.Failure) -> Xero.Bank.Feeds.Statements {
        try await self.contract.statements.create(
            XeroBankFeedsContracts.API.Statements.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroBankFeedsContracts.API.Statements.Request.Create(pagination: pagination, items: items)
        )
    }
}
