public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingWeek: Hashable, Sendable, JSON.Coded {
        public var monday: Double
        public var tuesday: Double
        public var wednesday: Double
        public var thursday: Double
        public var friday: Double
        public var saturday: Double
        public var sunday: Double

        public init(monday: Double, tuesday: Double, wednesday: Double, thursday: Double, friday: Double, saturday: Double, sunday: Double) {
            self.monday = monday
            self.tuesday = tuesday
            self.wednesday = wednesday
            self.thursday = thursday
            self.friday = friday
            self.saturday = saturday
            self.sunday = sunday
        }
    }
}
