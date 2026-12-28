public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Settings {
    public struct TrackingCategories: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path.Settings {
    public var trackingCategories: Xero.Payroll.NZ.Path.Settings.TrackingCategories { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Settings.TrackingCategories {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TrackingCategories { try await self.contract.settings.trackingCategories.get() }
}
