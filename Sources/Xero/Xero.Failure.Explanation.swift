import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("Type")
        public var kind: String?
        public var type: String?
        @Named("Title")
        public var heading: String?
        public var title: String?
        @Named("Detail")
        public var summary: String?
        public var detail: String?
        @Named("Message")
        public var text: String?
        public var message: String?
        public var problem: JSON?

        public init(
            kind: String? = nil,
            type: String? = nil,
            heading: String? = nil,
            title: String? = nil,
            summary: String? = nil,
            detail: String? = nil,
            text: String? = nil,
            message: String? = nil,
            problem: JSON? = nil
        ) {
            self.kind = kind
            self.type = type
            self.heading = heading
            self.title = title
            self.summary = summary
            self.detail = detail
            self.text = text
            self.message = message
            self.problem = problem
        }
    }
}

extension Xero.Failure.Explanation {
    public init(code: String?, reason: String?) {
        self.init(type: code, detail: reason)
    }

    public var name: String? { kind ?? type ?? member("type") }

    public var reason: String? {
        summary ?? detail ?? text ?? message ?? heading ?? title
            ?? member("detail") ?? member("title")
    }

    private func member(_ key: String) -> String? {
        problem?.object?.first { $0.key == key }.flatMap { Self.string($0.value) }
    }

    private static func string(_ value: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: value)
        } catch {
            return nil
        }
    }
}
