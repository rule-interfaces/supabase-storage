public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Iceberg.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SupabaseStorageContracts.API.Iceberg.V1.Config.Request.GetQuery) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config: HTTP.Interface {}

extension SupabaseStorageContracts.API.Iceberg.V1.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/v1/config"
        HTTP.Query.form(SupabaseStorageContracts.API.Iceberg.V1.Config.Request.GetQuery.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var warehouse: String

        public init(warehouse: String) {
            self.warehouse = warehouse
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var overrides: SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get.Overrides?
        public var defaults: JSON?
        public var endpoints: [String]?

        public init(overrides: SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get.Overrides? = nil, defaults: JSON? = nil, endpoints: [String]? = nil) {
            self.overrides = overrides
            self.defaults = defaults
            self.endpoints = endpoints
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public var warehouse: String?
        public var prefix: String?

        public init(warehouse: String? = nil, prefix: String? = nil) {
            self.warehouse = warehouse
            self.prefix = prefix
        }
    }
}
