public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransfers: Hashable, Sendable, JSON.Coded {
        @Named("BankTransfers")
        public var bankTransfers: [Xero.Accounting.BankTransfer]?

        public init(bankTransfers: [Xero.Accounting.BankTransfer]? = nil) {
            self.bankTransfers = bankTransfers
        }
    }
}

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransferDelete: Hashable, Sendable, JSON.Coded {
        @Named("BankTransferID")
        public var bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("Status")
        public var status: String

        public init(bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: String) {
            self.bankTransferId = bankTransferId
            self.status = status
        }
    }
}
