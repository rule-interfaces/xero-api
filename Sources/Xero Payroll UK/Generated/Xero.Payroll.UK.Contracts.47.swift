public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Settings: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var settings: Xero.Payroll.UK.Path.Settings { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Settings {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Settings { try await self.contract.settings.get() }
}
