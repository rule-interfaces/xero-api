public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingTheme: Hashable, Sendable, JSON.Coded {
        @Named("BrandingThemeID")
        public var brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("LogoUrl")
        public var logoUrl: String?
        @Named("Type")
        public var type: String?
        @Named("SortOrder")
        public var sortOrder: Int64?
        @Named("CreatedDateUTC")
        public var createdDateUtc: String?

        public init(
            brandingThemeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            logoUrl: String? = nil,
            type: String? = nil,
            sortOrder: Int64? = nil,
            createdDateUtc: String? = nil
        ) {
            self.brandingThemeId = brandingThemeId
            self.name = name
            self.logoUrl = logoUrl
            self.type = type
            self.sortOrder = sortOrder
            self.createdDateUtc = createdDateUtc
        }
    }
}
