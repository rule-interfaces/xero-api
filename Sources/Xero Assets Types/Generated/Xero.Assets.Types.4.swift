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
    public struct Asset: Hashable, Sendable, JSON.Coded {
        @Named("assetName")
        public var assetName: String
        @Named("assetId")
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("assetTypeId")
        public var assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("assetNumber")
        public var assetNumber: String?
        @Named("purchaseDate")
        public var purchaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("purchasePrice")
        public var purchasePrice: Double?
        @Named("disposalDate")
        public var disposalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("disposalPrice")
        public var disposalPrice: Double?
        @Named("assetStatus")
        public var assetStatus: Xero.Assets.Asset.AssetStatus?
        @Named("warrantyExpiryDate")
        public var warrantyExpiryDate: String?
        @Named("serialNumber")
        public var serialNumber: String?
        @Named("bookDepreciationSetting")
        public var bookDepreciationSetting: Xero.Assets.BookDepreciationSetting?
        @Named("bookDepreciationDetail")
        public var bookDepreciationDetail: Xero.Assets.BookDepreciationDetail?
        @Named("canRollback")
        public var canRollback: Bool?
        @Named("accountingBookValue")
        public var accountingBookValue: Double?
        @Named("isDeleteEnabledForDate")
        public var isDeleteEnabledForDate: Bool?

        public init(
            assetName: String,
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            assetTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            assetNumber: String? = nil,
            purchaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            purchasePrice: Double? = nil,
            disposalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            disposalPrice: Double? = nil,
            assetStatus: Xero.Assets.Asset.AssetStatus? = nil,
            warrantyExpiryDate: String? = nil,
            serialNumber: String? = nil,
            bookDepreciationSetting: Xero.Assets.BookDepreciationSetting? = nil,
            bookDepreciationDetail: Xero.Assets.BookDepreciationDetail? = nil,
            canRollback: Bool? = nil,
            accountingBookValue: Double? = nil,
            isDeleteEnabledForDate: Bool? = nil
        ) {
            self.assetName = assetName
            self.assetId = assetId
            self.assetTypeId = assetTypeId
            self.assetNumber = assetNumber
            self.purchaseDate = purchaseDate
            self.purchasePrice = purchasePrice
            self.disposalDate = disposalDate
            self.disposalPrice = disposalPrice
            self.assetStatus = assetStatus
            self.warrantyExpiryDate = warrantyExpiryDate
            self.serialNumber = serialNumber
            self.bookDepreciationSetting = bookDepreciationSetting
            self.bookDepreciationDetail = bookDepreciationDetail
            self.canRollback = canRollback
            self.accountingBookValue = accountingBookValue
            self.isDeleteEnabledForDate = isDeleteEnabledForDate
        }
    }
}

extension Xero.Assets.Asset.AssetStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Draft": .draft
            case "Registered": .registered
            case "Disposed": .disposed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "Draft"
        case .registered: "Registered"
        case .disposed: "Disposed"
        case .other(let value): value
        }
    }
}

extension Xero.Assets.Asset {
    public enum AssetStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case registered
        case disposed
        case other(String)
    }
}
