public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Benefit: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func benefit(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Benefit { .init(contract: contract, id: id) }
}

extension Xero.Payroll.UK.Path.Benefit {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.BenefitObject { try await self.contract.benefits.get(id: self.id) }
}
