public import Coder
public import IETF_RFC_9562
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct OrganisationStep: Sendable {
        package let contract: XeroAccountingContracts.API
        package let organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func organisation(_ organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.OrganisationStep { .init(contract: contract, organisationId: organisationId) }
}
