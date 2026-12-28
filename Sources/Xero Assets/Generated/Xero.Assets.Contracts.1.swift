public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Assets_Types

extension XeroAssetsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAssetsContracts.API.Assets.Request.ListQuery) async throws(Xero.Assets.Failure) -> Xero.Assets.Assets
            func create(
                _ headers: XeroAssetsContracts.API.Assets.Request.CreateHeaders,
                _ request: XeroAssetsContracts.API.Assets.Request.Create
            ) async throws(Xero.Assets.Failure) -> Xero.Assets.Asset
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Assets.Failure) -> Xero.Assets.Asset
        }
    }
}

extension XeroAssetsContracts.API.Assets: HTTP.Interface {}

extension XeroAssetsContracts.API.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assets.xro/1.0/Assets"
        HTTP.Query.form(XeroAssetsContracts.API.Assets.Request.ListQuery.self)
    }
}

extension XeroAssetsContracts.API.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "assets.xro/1.0/Assets"
        HTTP.Header.record(XeroAssetsContracts.API.Assets.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAssetsContracts.API.Assets.Request.Create.self)
    }
}

extension XeroAssetsContracts.API.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assets.xro/1.0/Assets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAssetsContracts.API.Assets {
    public enum Request {}
}

extension XeroAssetsContracts.API.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: XeroAssetsContracts.API.Assets.Request.ListQuery.Status
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("orderBy")
        public var orderBy: XeroAssetsContracts.API.Assets.Request.ListQuery.OrderBy?
        @Named("sortDirection")
        public var sortDirection: XeroAssetsContracts.API.Assets.Request.ListQuery.SortDirection?
        @Named("filterBy")
        public var filterBy: String?

        public init(
            status: XeroAssetsContracts.API.Assets.Request.ListQuery.Status,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            orderBy: XeroAssetsContracts.API.Assets.Request.ListQuery.OrderBy? = nil,
            sortDirection: XeroAssetsContracts.API.Assets.Request.ListQuery.SortDirection? = nil,
            filterBy: String? = nil
        ) {
            self.status = status
            self.page = page
            self.pageSize = pageSize
            self.orderBy = orderBy
            self.sortDirection = sortDirection
            self.filterBy = filterBy
        }
    }
}

extension XeroAssetsContracts.API.Assets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAssetsContracts.API.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var assetStatus: XeroAssetsContracts.API.Assets.Request.Create.AssetStatus?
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
            assetStatus: XeroAssetsContracts.API.Assets.Request.Create.AssetStatus? = nil,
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

extension XeroAssetsContracts.API.Assets.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension XeroAssetsContracts.API.Assets.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension XeroAssetsContracts.API.Assets.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension XeroAssetsContracts.API.Assets.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft = "DRAFT"
        case registered = "REGISTERED"
        case disposed = "DISPOSED"
    }
}

extension XeroAssetsContracts.API.Assets.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case assetType = "AssetType"
        case assetName = "AssetName"
        case assetNumber = "AssetNumber"
        case purchaseDate = "PurchaseDate"
        case purchasePrice = "PurchasePrice"
        case disposalDate = "DisposalDate"
        case disposalPrice = "DisposalPrice"
    }
}

extension XeroAssetsContracts.API.Assets.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension XeroAssetsContracts.API.Assets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAssetsContracts.API.Assets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAssetsContracts.API.Assets.Request.Create.AssetStatus {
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

extension XeroAssetsContracts.API.Assets.Request.Create {
    public enum AssetStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case registered
        case disposed
        case other(String)
    }
}
