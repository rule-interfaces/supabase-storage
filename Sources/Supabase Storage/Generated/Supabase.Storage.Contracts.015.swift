public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Health.Reply.Get
        }
    }
}

extension SupabaseStorageContracts.API.Health: HTTP.Interface {}

extension SupabaseStorageContracts.API.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/health"
    }
}

extension SupabaseStorageContracts.API.Health {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Health.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var healthy: Bool

        public init(healthy: Bool) {
            self.healthy = healthy
        }
    }
}
