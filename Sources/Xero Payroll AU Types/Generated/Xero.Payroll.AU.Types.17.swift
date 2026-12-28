import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsObject: Hashable, Sendable, JSON.Coded {
        @Named("Settings")
        public var settings: Xero.Payroll.AU.Settings?

        public init(settings: Xero.Payroll.AU.Settings? = nil) {
            self.settings = settings
        }
    }
}
