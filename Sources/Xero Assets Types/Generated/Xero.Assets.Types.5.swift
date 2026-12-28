public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetType: Hashable, Sendable, JSON.Coded {
        @Named("assetTypeName")
        public var assetTypeName: String
        @Named("bookDepreciationSetting")
        public var bookDepreciationSetting: Xero.Assets.BookDepreciationSetting
        @Named("assetTypeId")
        public var assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("fixedAssetAccountId")
        public var fixedAssetAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("depreciationExpenseAccountId")
        public var depreciationExpenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accumulatedDepreciationAccountId")
        public var accumulatedDepreciationAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var locks: Int64?

        public init(
            assetTypeName: String,
            bookDepreciationSetting: Xero.Assets.BookDepreciationSetting,
            assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fixedAssetAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            depreciationExpenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accumulatedDepreciationAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            locks: Int64? = nil
        ) {
            self.assetTypeName = assetTypeName
            self.bookDepreciationSetting = bookDepreciationSetting
            self.assetTypeId = assetTypeId
            self.fixedAssetAccountId = fixedAssetAccountId
            self.depreciationExpenseAccountId = depreciationExpenseAccountId
            self.accumulatedDepreciationAccountId = accumulatedDepreciationAccountId
            self.locks = locks
        }
    }
}
