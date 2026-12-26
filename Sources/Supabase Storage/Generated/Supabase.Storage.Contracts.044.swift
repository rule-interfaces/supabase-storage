public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cdn: Cdn.Interface, Sendable {
        public protocol Interface {
            func delete(bucketName: String, objectName: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Cdn.Reply.Delete
        }
    }
}

extension SupabaseStorageContracts.API.Cdn: HTTP.Interface {}

extension SupabaseStorageContracts.API.Cdn.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/cdn"
        \.bucketName
        HTTP.Segments.Reserved<String>()
    }
}

extension SupabaseStorageContracts.API.Cdn {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Cdn.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
