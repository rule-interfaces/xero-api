public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSheetResponse: Hashable, Sendable, JSON.Coded {
        @Named("balanceDate")
        public var balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var asset: Xero.Finance.BalanceSheetAccountGroup?
        public var liability: Xero.Finance.BalanceSheetAccountGroup?
        public var equity: Xero.Finance.BalanceSheetAccountGroup?

        public init(
            balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            asset: Xero.Finance.BalanceSheetAccountGroup? = nil,
            liability: Xero.Finance.BalanceSheetAccountGroup? = nil,
            equity: Xero.Finance.BalanceSheetAccountGroup? = nil
        ) {
            self.balanceDate = balanceDate
            self.asset = asset
            self.liability = liability
            self.equity = equity
        }
    }
}
