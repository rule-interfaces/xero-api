public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Settings: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var settings: Xero.Payroll.AU.Path.Settings { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Settings {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SettingsObject { try await self.contract.settings.get() }
}
