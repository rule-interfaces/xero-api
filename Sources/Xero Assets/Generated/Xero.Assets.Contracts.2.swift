public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Assets_Types

extension XeroAssetsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssetTypes: AssetTypes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Xero.Assets.Failure) -> [Xero.Assets.AssetType]
            func create(
                _ headers: XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders,
                _ request: XeroAssetsContracts.API.AssetTypes.Request.Create
            ) async throws(Xero.Assets.Failure) -> Xero.Assets.AssetType
        }
    }
}

extension XeroAssetsContracts.API.AssetTypes: HTTP.Interface {}

extension XeroAssetsContracts.API.AssetTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assets.xro/1.0/AssetTypes"
    }
}

extension XeroAssetsContracts.API.AssetTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "assets.xro/1.0/AssetTypes"
        HTTP.Header.record(XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAssetsContracts.API.AssetTypes.Request.Create.self)
    }
}

extension XeroAssetsContracts.API.AssetTypes {
    public enum Request {}
}

extension XeroAssetsContracts.API.AssetTypes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAssetsContracts.API.AssetTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAssetsContracts.API.AssetTypes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
