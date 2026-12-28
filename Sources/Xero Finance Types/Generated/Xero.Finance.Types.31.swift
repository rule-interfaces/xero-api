import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceResponse: Hashable, Sendable, JSON.Coded {
        @Named("directBankFeed")
        public var directBankFeed: Double?
        @Named("fileUpload")
        public var fileUpload: Double?
        public var manual: Double?
        @Named("directBankFeedPos")
        public var directBankFeedPos: Double?
        @Named("fileUploadPos")
        public var fileUploadPos: Double?
        @Named("manualPos")
        public var manualPos: Double?
        @Named("directBankFeedNeg")
        public var directBankFeedNeg: Double?
        @Named("fileUploadNeg")
        public var fileUploadNeg: Double?
        @Named("manualNeg")
        public var manualNeg: Double?
        @Named("otherPos")
        public var otherPos: Double?
        @Named("otherNeg")
        public var otherNeg: Double?
        public var other: Double?

        public init(
            directBankFeed: Double? = nil,
            fileUpload: Double? = nil,
            manual: Double? = nil,
            directBankFeedPos: Double? = nil,
            fileUploadPos: Double? = nil,
            manualPos: Double? = nil,
            directBankFeedNeg: Double? = nil,
            fileUploadNeg: Double? = nil,
            manualNeg: Double? = nil,
            otherPos: Double? = nil,
            otherNeg: Double? = nil,
            other: Double? = nil
        ) {
            self.directBankFeed = directBankFeed
            self.fileUpload = fileUpload
            self.manual = manual
            self.directBankFeedPos = directBankFeedPos
            self.fileUploadPos = fileUploadPos
            self.manualPos = manualPos
            self.directBankFeedNeg = directBankFeedNeg
            self.fileUploadNeg = fileUploadNeg
            self.manualNeg = manualNeg
            self.otherPos = otherPos
            self.otherNeg = otherNeg
            self.other = other
        }
    }
}
