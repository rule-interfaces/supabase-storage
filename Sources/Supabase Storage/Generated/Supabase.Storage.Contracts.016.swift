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

extension SupabaseStorageContracts.API.Iceberg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bucket: Bucket.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery) async throws(Supabase.Storage.Failure) -> [Supabase.Storage.AnalyticsBucket]
            func create(_ request: SupabaseStorageContracts.API.Iceberg.Bucket.Request.Create) async throws(Supabase.Storage.Failure) -> Supabase.Storage.AnalyticsBucket
            func delete(bucketName: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.Bucket.Reply.Delete
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket: HTTP.Interface {}

extension SupabaseStorageContracts.API.Iceberg.Bucket.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/bucket"
        HTTP.Query.form(SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/iceberg/bucket"
        HTTP.Body.json(SupabaseStorageContracts.API.Iceberg.Bucket.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/iceberg/bucket"
        \.bucketName
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("sortColumn")
        public var sortColumn: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortColumn?
        @Named("sortOrder")
        public var sortOrder: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortOrder?
        public var search: String?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            sortColumn: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortColumn? = nil,
            sortOrder: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortOrder? = nil,
            search: String? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.sortColumn = sortColumn
            self.sortOrder = sortOrder
            self.search = search
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortColumn {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery {
    public enum SortColumn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
