import Coder_Macros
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
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var tables: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables { get }
            func list(
                prefix: String,
                _ query: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.ListQuery
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Reply.List
            func create(prefix: String, _ request: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.Create) async throws(Supabase.Storage.Failure) -> Supabase.Storage.NamespaceMetadata
            func get(prefix: String, namespace: String) async throws(Supabase.Storage.Failure) -> Supabase.Storage.NamespaceMetadata
            func delete(prefix: String, namespace: String) async throws(Supabase.Storage.Failure)
            func head(prefix: String, namespace: String) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces: HTTP.Interface {}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        HTTP.Query.form(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.ListQuery.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        HTTP.Body.json(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageToken")
        public var pageToken: String?
        @Named("pageSize")
        public var pageSize: Double?
        public var parent: String?

        public init(pageToken: String? = nil, pageSize: Double? = nil, parent: String? = nil) {
            self.pageToken = pageToken
            self.pageSize = pageSize
            self.parent = parent
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var properties: [String: String]?

        public init(namespace: String, properties: [String: String]? = nil) {
            self.namespace = namespace
            self.properties = properties
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var namespaces: [[String]]
        @Named("next-page-token")
        public var nextPageToken: String?

        public init(namespaces: [[String]], nextPageToken: String? = nil) {
            self.namespaces = namespaces
            self.nextPageToken = nextPageToken
        }
    }
}
