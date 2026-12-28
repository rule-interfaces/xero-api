import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalLink: Hashable, Sendable, JSON.Coded {
        @Named("LinkType")
        public var linkType: Xero.Accounting.ExternalLink.LinkType?
        @Named("Url")
        public var url: String?
        @Named("Description")
        public var description: String?

        public init(linkType: Xero.Accounting.ExternalLink.LinkType? = nil, url: String? = nil, description: String? = nil) {
            self.linkType = linkType
            self.url = url
            self.description = description
        }
    }
}

extension Xero.Accounting.ExternalLink.LinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Facebook": .facebook
            case "GooglePlus": .googlePlus
            case "LinkedIn": .linkedIn
            case "Twitter": .twitter
            case "Website": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .facebook: "Facebook"
        case .googlePlus: "GooglePlus"
        case .linkedIn: "LinkedIn"
        case .twitter: "Twitter"
        case .website: "Website"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ExternalLink {
    public enum LinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case facebook
        case googlePlus
        case linkedIn
        case twitter
        case website
        case other(String)
    }
}
