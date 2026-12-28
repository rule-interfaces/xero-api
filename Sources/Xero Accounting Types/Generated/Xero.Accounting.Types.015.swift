import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemes: Hashable, Sendable, JSON.Coded {
        @Named("BrandingThemes")
        public var brandingThemes: [Xero.Accounting.BrandingTheme]?

        public init(brandingThemes: [Xero.Accounting.BrandingTheme]? = nil) {
            self.brandingThemes = brandingThemes
        }
    }
}

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budgets: Hashable, Sendable, JSON.Coded {
        @Named("Budgets")
        public var budgets: [Xero.Accounting.Budget]?

        public init(budgets: [Xero.Accounting.Budget]? = nil) {
            self.budgets = budgets
        }
    }
}
