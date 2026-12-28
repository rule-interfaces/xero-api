public import Form

extension Xero.Accounting {
    public struct Joined<Element: Hashable & Sendable & Form.Coded>: Hashable, Sendable, ExpressibleByArrayLiteral {
        public var elements: [Element]

        public init(_ elements: [Element]) { self.elements = elements }

        public init(arrayLiteral elements: Element...) { self.elements = elements }
    }
}

extension Xero.Accounting.Joined: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Xero.Accounting.Joined.Fields {
    public typealias Input = Form.Node
    public typealias Output = Xero.Accounting.Joined<Element>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape {
        var trail = Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form.Shape.Trail) -> Form.Shape { .array(Element.fields.shape(in: &trail), .joined(by: ",")) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Xero.Accounting.Joined<Element> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a list joined by commas") }
        let parts = text.split(separator: ",")
        var elements: [Element] = []
        elements.reserveCapacity(parts.count)
        for part in parts {
            var node = Form.Node.value(String(part))
            elements.append(try Element.fields.parse(&node))
        }
        return .init(elements)
    }

    public func serialize(_ output: borrowing Xero.Accounting.Joined<Element>, into buffer: inout Form.Node) throws(Form.Error) {
        var text = ""
        var isFirst = true
        for element in output.elements {
            var written = Form.Node.empty
            try Element.fields.serialize(element, into: &written)
            guard case .value(let part) = written else { throw .shape(path: [], expected: "a single value") }
            if !isFirst { text += "," }
            text += part
            isFirst = false
        }
        buffer = isFirst ? .empty : .value(text)
    }
}
