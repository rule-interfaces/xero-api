import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employees: Hashable, Sendable, JSON.Coded {
        @Named("Employees")
        public var employees: [Xero.Payroll.AU.Employee]?

        public init(employees: [Xero.Payroll.AU.Employee]? = nil) {
            self.employees = employees
        }
    }
}
