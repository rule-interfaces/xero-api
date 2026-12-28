public import IETF_RFC_9110

extension Xero {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?)
        case unreachable
        case unreadable
    }
}
