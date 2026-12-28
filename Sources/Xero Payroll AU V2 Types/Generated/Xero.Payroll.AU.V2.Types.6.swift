import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Problem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var title: String?
        public var status: String?
        public var detail: String?
        public var instance: String?
        @Named("invalidFields")
        public var invalidFields: [Xero.Payroll.AU.V2.InvalidField]?

        public init(type: String? = nil, title: String? = nil, status: String? = nil, detail: String? = nil, instance: String? = nil, invalidFields: [Xero.Payroll.AU.V2.InvalidField]? = nil) {
            self.type = type
            self.title = title
            self.status = status
            self.detail = detail
            self.instance = instance
            self.invalidFields = invalidFields
        }
    }
}
