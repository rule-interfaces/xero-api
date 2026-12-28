import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSummaryAccounts: Hashable, Sendable, JSON.Coded {
        @Named("Total")
        public var total: Int32?
        @Named("New")
        public var new: Int32?
        @Named("Updated")
        public var updated: Int32?
        @Named("Deleted")
        public var deleted: Int32?
        @Named("Locked")
        public var locked: Int32?
        @Named("System")
        public var system: Int32?
        @Named("Errored")
        public var errored: Int32?
        @Named("Present")
        public var present: Bool?
        @Named("NewOrUpdated")
        public var newOrUpdated: Int32?

        public init(
            total: Int32? = nil,
            new: Int32? = nil,
            updated: Int32? = nil,
            deleted: Int32? = nil,
            locked: Int32? = nil,
            system: Int32? = nil,
            errored: Int32? = nil,
            present: Bool? = nil,
            newOrUpdated: Int32? = nil
        ) {
            self.total = total
            self.new = new
            self.updated = updated
            self.deleted = deleted
            self.locked = locked
            self.system = system
            self.errored = errored
            self.present = present
            self.newOrUpdated = newOrUpdated
        }
    }
}
