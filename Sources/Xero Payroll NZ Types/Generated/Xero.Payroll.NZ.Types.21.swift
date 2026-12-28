import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String
        public var city: String
        @Named("postCode")
        public var postCode: String
        @Named("addressLine2")
        public var addressLine2: String?
        public var suburb: String?
        @Named("countryName")
        public var countryName: String?

        public init(addressLine1: String, city: String, postCode: String, addressLine2: String? = nil, suburb: String? = nil, countryName: String? = nil) {
            self.addressLine1 = addressLine1
            self.city = city
            self.postCode = postCode
            self.addressLine2 = addressLine2
            self.suburb = suburb
            self.countryName = countryName
        }
    }
}
