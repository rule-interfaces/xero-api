public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevelopmentalRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("developmentalRole")
        public var developmentalRole: String
        @Named("publicKey")
        public var publicKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            developmentalRole: String,
            publicKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.developmentalRole = developmentalRole
            self.publicKey = publicKey
        }
    }
}
