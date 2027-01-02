import Byte
import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Xero_Account_Data
import Xero_Accounting
import Xero_App_Store
import Xero_Assets
import Xero_Bank_Feeds
import Xero_Bank_Feeds_V2
import Xero_Files
import Xero_Finance
import Xero_Identity
import Xero_Payroll_AU
import Xero_Payroll_AU_V2
import Xero_Payroll_NZ
import Xero_Payroll_UK
import Xero_Projects
import Xero_Test_Support

@Suite struct `Xero.API.Laws Tests` {}

extension `Xero.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Xero.Identity.API.Call = .connections(.list(.init()))
        let api = Xero.Identity.API(sending: { request in
            guard request.target.reference == "/Connections" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: "[]"))
        })

        #expect(try Xero.Identity.API.router.request(for: call).target.reference == "/Connections")
        #expect(try Xero.Identity.API.Laws.reads(call))
        #expect(try await Xero.Identity.Path(api).connections.list().isEmpty)
    }

    @Test
    func `the Account Data law reads a call`() throws {
        let call: Xero.Account.Data.API.Call = .accountBalances(.list(.init(.init(accountingBasis: .accrual, date: .init(text: "2027-01-01")))))

        #expect(try Xero.Account.Data.API.Laws.reads(call))
    }

    @Test
    func `the Accounting law reads a call`() throws {
        let call: Xero.Accounting.API.Call = .organisation(.get(.init()))

        #expect(try Xero.Accounting.API.Laws.reads(call))
    }

    @Test
    func `the App Store law reads a call`() throws {
        let call: Xero.App.Store.API.Call = .subscriptions(.get(.init(subscriptionId: .init(text: "00000000-0000-0000-0000-000000000001"))))

        #expect(try Xero.App.Store.API.Laws.reads(call))
    }

    @Test
    func `the Assets law reads a call`() throws {
        let call: Xero.Assets.API.Call = .assetTypes(.list(.init()))

        #expect(try Xero.Assets.API.Laws.reads(call))
    }

    @Test
    func `the Bank Feeds law reads a call`() throws {
        let call: Xero.Bank.Feeds.API.Call = .feedConnections(.list(.init(.init())))

        #expect(try Xero.Bank.Feeds.API.Laws.reads(call))
    }

    @Test
    func `the Bank Feeds V2 law reads a call`() throws {
        let call: Xero.Bank.Feeds.V2.API.Call = .feedConnections(.list(.init(.init())))

        #expect(try Xero.Bank.Feeds.V2.API.Laws.reads(call))
    }

    @Test
    func `the Files law reads a call`() throws {
        let call: Xero.Files.API.Call = .folders(.list(.init(.init())))

        #expect(try Xero.Files.API.Laws.reads(call))
    }

    @Test
    func `the Finance law reads a call`() throws {
        let call: Xero.Finance.API.Call = .cashValidation(.list(.init(.init())))

        #expect(try Xero.Finance.API.Laws.reads(call))
    }

    @Test
    func `the Payroll AU law reads a call`() throws {
        let call: Xero.Payroll.AU.API.Call = .settings(.get(.init()))

        #expect(try Xero.Payroll.AU.API.Laws.reads(call))
    }

    @Test
    func `the Payroll AU V2 law reads a call`() throws {
        let call: Xero.Payroll.AU.V2.API.Call = .timesheets(.list(.init(.init())))

        #expect(try Xero.Payroll.AU.V2.API.Laws.reads(call))
    }

    @Test
    func `the Payroll NZ law reads a call`() throws {
        let call: Xero.Payroll.NZ.API.Call = .settings(.get(.init()))

        #expect(try Xero.Payroll.NZ.API.Laws.reads(call))
    }

    @Test
    func `the Payroll UK law reads a call`() throws {
        let call: Xero.Payroll.UK.API.Call = .settings(.get(.init()))

        #expect(try Xero.Payroll.UK.API.Laws.reads(call))
    }

    @Test
    func `the Projects law reads a call`() throws {
        let call: Xero.Projects.API.Call = .projects(.list(.init(.init())))

        #expect(try Xero.Projects.API.Laws.reads(call))
    }
}
