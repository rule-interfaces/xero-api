public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.OrganisationStep {
    public struct CISSettings: Sendable {
        package let contract: XeroAccountingContracts.API
        package let organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path.OrganisationStep {
    public var cisSettings: Xero.Accounting.Path.OrganisationStep.CISSettings { .init(contract: contract, organisationId: organisationId) }
}

extension Xero.Accounting.Path.OrganisationStep.CISSettings {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.CISOrgSettings { try await self.contract.organisation.cisSettings.get(organisationId: self.organisationId) }
}
