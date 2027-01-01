import Testing
import Xero_Identity

@Suite struct `Xero.Tenant Tests` {}

extension `Xero.Tenant Tests` {
    @Test
    func `a description that is not a literal makes the same value`() {
        let text: Swift.String = "fe79f7dd-b6d4-4a92-ba7b-538af6289c58"

        #expect(Xero.Tenant(text).rawValue == text)
    }
}
