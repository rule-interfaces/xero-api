public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Settings {
    public struct TrackingCategories: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path.Settings {
    public var trackingCategories: Xero.Payroll.UK.Path.Settings.TrackingCategories { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Settings.TrackingCategories {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TrackingCategories { try await self.contract.settings.trackingCategories.get() }
}
