public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Superannuation: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let superannuationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func superannuation(_ superannuationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Superannuation { .init(contract: contract, superannuationId: superannuationId) }
}

extension Xero.Payroll.NZ.Path.Superannuation {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SuperannuationObject { try await self.contract.superannuations.get(superannuationId: self.superannuationId) }
}
