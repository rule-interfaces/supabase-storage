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
    public struct ListV2: ListV2.Interface, Sendable {
        public protocol Interface {
            func list(
                bucketName: String,
                _ request: SupabaseStorageContracts.API.Object.ListV2.Request.List
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.ListV2.Reply.List
        }
    }
}

extension SupabaseStorageContracts.API.Object.ListV2: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.ListV2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/list-v2"
        \.bucketName
        HTTP.Body.json(SupabaseStorageContracts.API.Object.ListV2.Request.List.self)
    }
}

extension SupabaseStorageContracts.API.Object.ListV2 {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.ListV2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var limit: Int64?
        public var cursor: String?
        public var withDelimiter: Bool?
        @Named("sortBy")
        public var sortBy: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy?

        public init(prefix: String? = nil, limit: Int64? = nil, cursor: String? = nil, withDelimiter: Bool? = nil, sortBy: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy? = nil) {
            self.prefix = prefix
            self.limit = limit
            self.cursor = cursor
            self.withDelimiter = withDelimiter
            self.sortBy = sortBy
        }
    }
}

extension SupabaseStorageContracts.API.Object.ListV2 {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.ListV2.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var folders: [Supabase.Storage.ObjectEntry]
        public var objects: [Supabase.Storage.ObjectEntry]
        @Named("hasNext")
        public var hasNext: Bool
        @Named("nextCursor")
        public var nextCursor: String?
        @Named("nextCursorKey")
        public var nextCursorKey: String?

        public init(folders: [Supabase.Storage.ObjectEntry], objects: [Supabase.Storage.ObjectEntry], hasNext: Bool, nextCursor: String? = nil, nextCursorKey: String? = nil) {
            self.folders = folders
            self.objects = objects
            self.hasNext = hasNext
            self.nextCursor = nextCursor
            self.nextCursorKey = nextCursorKey
        }
    }
}

extension SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Column {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "updated_at": .updatedAt
            case "created_at": .createdAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .updatedAt: "updated_at"
        case .createdAt: "created_at"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Order {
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

extension SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy {
    public enum Column: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case updatedAt
        case createdAt
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.ListV2.Request.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortBy: Hashable, Sendable, JSON.Coded {
        public var column: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Column
        public var order: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Order?

        public init(column: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Column, order: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Order? = nil) {
            self.column = column
            self.order = order
        }
    }
}
