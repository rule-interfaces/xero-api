import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Xero_Accounting
import Xero_Identity
import Xero_Payroll_AU
import Xero_Test_Support
import Xero_Webhooks

@Suite struct `Xero.Failure Tests` {}

extension `Xero.Failure Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ text: Swift.String) throws -> Swift.String {
        try JSON.parse(text).serialize(keys: .sorted)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Xero.Identity.Path {
        Xero.Identity.Path(
            Xero.Identity.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a credit note event is read and written`() throws {
        let example =
            #"{"events":[{"resourceUrl":"https://api.xero.com/api.xro/2.0/CreditNotes/55d84274-a3da-4829-a7c0-0cab601b95cc","resourceId":"55d84274-a3da-4829-a7c0-0cab601b95cc","tenantId":"aef86862-2015-4b6b-88bc-d89032cecc50","tenantType":"ORGANISATION","eventCategory":"CREDITNOTE","eventType":"CREATE","eventDateUtc":"2025-12-02T00:44:09.923","data":{"Type":"ACCPAYCREDIT","Status":"DRAFT"}}],"firstEventSequence":76,"lastEventSequence":76,"entropy":"FXNGWLCCGVANWHKILRUB"}"#
        let event = try Xero.Webhooks.CreditNoteWebhookEvent.coder.parse(json: Self.json(example))

        #expect(event.events.map(\.eventDateUtc.text) == ["2025-12-02T00:44:09.923"])
        #expect(try Xero.Webhooks.CreditNoteWebhookEvent.coder.json(event).serialize(keys: .sorted) == Self.sorted(example))
    }

    @Test
    func `a date in Xero's own form is read and written as it is sent`() throws {
        let example = #"{"FirstName":"Jack","LastName":"Sparrow","DateOfBirth":"/Date(572313600000+0000)/","StartDate":"/Date(1547164800000+0000)/"}"#
        let employee = try Xero.Payroll.AU.Employee.coder.parse(json: Self.json(example))

        #expect(employee.dateOfBirth == "/Date(572313600000+0000)/")
        #expect(try Xero.Payroll.AU.Employee.coder.json(employee).serialize(keys: .sorted) == Self.sorted(example))
    }

    @Test
    func `the example of the connections is read through a call`() async throws {
        let body =
            #"[{"id":"7cb59f93-2964-421d-bb5e-a0f7a4572a44","tenantId":"fe79f7dd-b6d4-4a92-ba7b-538af6289c58","tenantName":"Demo Company (NZ)","tenantType":"ORGANISATION","createdDateUtc":"2019-12-07T18:46:19.5165400","updatedDateUtc":"2019-12-07T18:46:19.5187840"}]"#

        let connections = try await Self.answering(.ok, body).connections.list()

        #expect(connections.map(\.tenantName) == ["Demo Company (NZ)"])
    }

    @Test(
        arguments: [
            (#"{"ErrorNumber":10,"Type":"ValidationException","Message":"A validation exception occurred"}"#, "ValidationException", "A validation exception occurred"),
            (#"{"Title":"Unauthorized","Status":401,"Detail":"AuthenticationUnsuccessful"}"#, nil, "AuthenticationUnsuccessful"),
            (#"{"problem":{"type":"invalid","title":"Invalid","detail":"No calendar"}}"#, "invalid", "No calendar"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Xero's type and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        await #expect(throws: Xero.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await Self.answering(.badRequest, body).connections.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Xero.Failure.refused(.badRequest, code: "ValidationException", reason: "no contact")
        var response = HTTP.Router.Response(status: .ok)
        try Xero.Failure.refusal.serialize(failure, into: &response)

        #expect(try Xero.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a call that gets no answer is unreachable`() async {
        struct Offline: Swift.Error {}
        let api = Xero.Identity.API(sending: { _ in throw Offline() })

        await #expect(throws: Xero.Failure.unreachable) {
            _ = try await Xero.Identity.Path(api).connections.list()
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        await #expect(throws: Xero.Failure.unreadable) {
            _ = try await Self.answering(.ok, "not JSON").connections.list()
        }
    }
}
