import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Object {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(bucketName: String, _ request: SupabaseStorageContracts.API.Object.List.Request.List) async throws(Supabase.Storage.Failure) -> [Supabase.Storage.ObjectEntry]
        }
    }
}

extension SupabaseStorageContracts.API.Object.List: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/list"
        \.bucketName
        HTTP.Body.json(SupabaseStorageContracts.API.Object.List.Request.List.self)
    }
}

extension SupabaseStorageContracts.API.Object.List {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        public var limit: Int64?
        public var offset: Int64?
        @Named("sortBy")
        public var sortBy: SupabaseStorageContracts.API.Object.List.Request.List.SortBy?
        public var search: String?

        public init(prefix: String, limit: Int64? = nil, offset: Int64? = nil, sortBy: SupabaseStorageContracts.API.Object.List.Request.List.SortBy? = nil, search: String? = nil) {
            self.prefix = prefix
            self.limit = limit
            self.offset = offset
            self.sortBy = sortBy
            self.search = search
        }
    }
}

extension SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Column {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "updated_at": .updatedAt
            case "created_at": .createdAt
            case "last_accessed_at": .lastAccessedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .updatedAt: "updated_at"
        case .createdAt: "created_at"
        case .lastAccessedAt: "last_accessed_at"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.List.Request.List.SortBy {
    public enum Column: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case updatedAt
        case createdAt
        case lastAccessedAt
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.List.Request.List.SortBy {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.List.Request.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortBy: Hashable, Sendable, JSON.Coded {
        public var column: SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Column
        public var order: SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Order?

        public init(column: SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Column, order: SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Order? = nil) {
            self.column = column
            self.order = order
        }
    }
}
