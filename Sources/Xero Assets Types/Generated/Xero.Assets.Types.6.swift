public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setting: Hashable, Sendable, JSON.Coded {
        @Named("assetNumberPrefix")
        public var assetNumberPrefix: String?
        @Named("assetNumberSequence")
        public var assetNumberSequence: String?
        @Named("assetStartDate")
        public var assetStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("lastDepreciationDate")
        public var lastDepreciationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("defaultGainOnDisposalAccountId")
        public var defaultGainOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("defaultLossOnDisposalAccountId")
        public var defaultLossOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("defaultCapitalGainOnDisposalAccountId")
        public var defaultCapitalGainOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("optInForTax")
        public var optInForTax: Bool?

        public init(
            assetNumberPrefix: String? = nil,
            assetNumberSequence: String? = nil,
            assetStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            lastDepreciationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            defaultGainOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultLossOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultCapitalGainOnDisposalAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            optInForTax: Bool? = nil
        ) {
            self.assetNumberPrefix = assetNumberPrefix
            self.assetNumberSequence = assetNumberSequence
            self.assetStartDate = assetStartDate
            self.lastDepreciationDate = lastDepreciationDate
            self.defaultGainOnDisposalAccountId = defaultGainOnDisposalAccountId
            self.defaultLossOnDisposalAccountId = defaultLossOnDisposalAccountId
            self.defaultCapitalGainOnDisposalAccountId = defaultCapitalGainOnDisposalAccountId
            self.optInForTax = optInForTax
        }
    }
}
