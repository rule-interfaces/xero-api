import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatutoryDeductionObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("statutoryDeduction")
        public var statutoryDeduction: Xero.Payroll.NZ.StatutoryDeduction?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, statutoryDeduction: Xero.Payroll.NZ.StatutoryDeduction? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.statutoryDeduction = statutoryDeduction
        }
    }
}
