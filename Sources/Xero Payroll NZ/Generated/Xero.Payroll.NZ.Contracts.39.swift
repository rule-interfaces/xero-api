public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Settings: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var settings: Xero.Payroll.NZ.Path.Settings { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Settings {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Settings { try await self.contract.settings.get() }
}
