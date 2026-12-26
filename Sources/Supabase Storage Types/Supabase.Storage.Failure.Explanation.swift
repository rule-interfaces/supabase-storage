import Coder_Macros
public import JSON
public import JSON_Macros
public import Supabase

extension Supabase.Storage.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("statusCode")
        public var statusCode: String?
        public var error: String?
        public var message: String?

        public init(statusCode: String? = nil, error: String? = nil, message: String? = nil) {
            self.statusCode = statusCode
            self.error = error
            self.message = message
        }
    }
}
