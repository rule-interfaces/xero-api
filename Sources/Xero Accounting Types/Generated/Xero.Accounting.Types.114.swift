import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportRow: Hashable, Sendable, JSON.Coded {
        @Named("RowType")
        public var rowType: Xero.Accounting.ReportRow.RowType?
        @Named("Title")
        public var title: String?
        @Named("Cells")
        public var cells: [Xero.Accounting.ReportCell]?

        public init(rowType: Xero.Accounting.ReportRow.RowType? = nil, title: String? = nil, cells: [Xero.Accounting.ReportCell]? = nil) {
            self.rowType = rowType
            self.title = title
            self.cells = cells
        }
    }
}

extension Xero.Accounting.ReportRow.RowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Header": .header
            case "Section": .section
            case "Row": .row
            case "SummaryRow": .summaryRow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "Header"
        case .section: "Section"
        case .row: "Row"
        case .summaryRow: "SummaryRow"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ReportRow {
    public enum RowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case section
        case row
        case summaryRow
        case other(String)
    }
}
