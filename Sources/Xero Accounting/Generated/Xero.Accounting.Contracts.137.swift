import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct TaxType: Sendable {
        package let contract: XeroAccountingContracts.API
        package let taxType: String
    }
}

extension Xero.Accounting.Path {
    public func taxType(_ taxType: String) -> Xero.Accounting.Path.TaxType { .init(contract: contract, taxType: taxType) }
}

extension Xero.Accounting.Path.TaxType {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.TaxRates { try await self.contract.taxRates.get(taxType: self.taxType) }
}
