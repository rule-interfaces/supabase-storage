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

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            func empty(bucketId: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Empty
            func list(_ query: SupabaseStorageContracts.API.Buckets.Request.ListQuery) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Buckets.Reply.List]
            func create(_ request: SupabaseStorageContracts.API.Buckets.Request.Create) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Create
            func get(bucketId: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Get
            func update(bucketId: String, _ request: SupabaseStorageContracts.API.Buckets.Request.Update) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Update
            func delete(bucketId: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Delete
        }
    }
}

extension SupabaseStorageContracts.API.Buckets: HTTP.Interface {}

extension SupabaseStorageContracts.API.Buckets.Empty: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/bucket"
        \.bucketId
        "empty"
    }
}

extension SupabaseStorageContracts.API.Buckets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/bucket"
        HTTP.Query.form(SupabaseStorageContracts.API.Buckets.Request.ListQuery.self)
    }
}

extension SupabaseStorageContracts.API.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/bucket"
        HTTP.Body.json(SupabaseStorageContracts.API.Buckets.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Buckets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/bucket"
        \.bucketId
    }
}

extension SupabaseStorageContracts.API.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/bucket"
        \.bucketId
        HTTP.Body.json(SupabaseStorageContracts.API.Buckets.Request.Update.self)
    }
}

extension SupabaseStorageContracts.API.Buckets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/bucket"
        \.bucketId
    }
}

extension SupabaseStorageContracts.API.Buckets {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("sortColumn")
        public var sortColumn: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortColumn?
        @Named("sortOrder")
        public var sortOrder: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortOrder?
        public var search: String?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            sortColumn: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortColumn? = nil,
            sortOrder: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortOrder? = nil,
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

extension SupabaseStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var `public`: Bool?
        public var type: SupabaseStorageContracts.API.Buckets.Request.Create.TypeValue?
        public var fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Create.FileSizeLimit?
        public var allowedMimeTypes: [String]?
        public var versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Create.VersioningStatus?

        public init(
            name: String,
            id: String? = nil,
            public: Bool? = nil,
            type: SupabaseStorageContracts.API.Buckets.Request.Create.TypeValue? = nil,
            fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Create.FileSizeLimit? = nil,
            allowedMimeTypes: [String]? = nil,
            versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Create.VersioningStatus? = nil
        ) {
            self.name = name
            self.id = id
            self.`public` = `public`
            self.type = type
            self.fileSizeLimit = fileSizeLimit
            self.allowedMimeTypes = allowedMimeTypes
            self.versioningStatus = versioningStatus
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `public`: Bool?
        public var fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Update.FileSizeLimit?
        public var allowedMimeTypes: [String]?
        public var versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Update.VersioningStatus?

        public init(
            public: Bool? = nil,
            fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Update.FileSizeLimit? = nil,
            allowedMimeTypes: [String]? = nil,
            versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Update.VersioningStatus? = nil
        ) {
            self.`public` = `public`
            self.fileSizeLimit = fileSizeLimit
            self.allowedMimeTypes = allowedMimeTypes
            self.versioningStatus = versioningStatus
        }
    }
}

extension SupabaseStorageContracts.API.Buckets {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Empty: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var owner: String?
        public var ownerId: String?
        public var `public`: Bool?
        public var type: SupabaseStorageContracts.API.Buckets.Reply.List.TypeValue?
        public var fileSizeLimit: Int64?
        public var allowedMimeTypes: [String]?
        public var createdAt: String?
        public var updatedAt: String?

        public init(
            id: String,
            name: String,
            owner: String? = nil,
            ownerId: String? = nil,
            public: Bool? = nil,
            type: SupabaseStorageContracts.API.Buckets.Reply.List.TypeValue? = nil,
            fileSizeLimit: Int64? = nil,
            allowedMimeTypes: [String]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.owner = owner
            self.ownerId = ownerId
            self.`public` = `public`
            self.type = type
            self.fileSizeLimit = fileSizeLimit
            self.allowedMimeTypes = allowedMimeTypes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var owner: String?
        public var ownerId: String?
        public var `public`: Bool?
        public var type: SupabaseStorageContracts.API.Buckets.Reply.Get.TypeValue?
        public var fileSizeLimit: Int64?
        public var allowedMimeTypes: [String]?
        public var createdAt: String?
        public var updatedAt: String?

        public init(
            id: String,
            name: String,
            owner: String? = nil,
            ownerId: String? = nil,
            public: Bool? = nil,
            type: SupabaseStorageContracts.API.Buckets.Reply.Get.TypeValue? = nil,
            fileSizeLimit: Int64? = nil,
            allowedMimeTypes: [String]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.owner = owner
            self.ownerId = ownerId
            self.`public` = `public`
            self.type = type
            self.fileSizeLimit = fileSizeLimit
            self.allowedMimeTypes = allowedMimeTypes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortColumn {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Buckets.Request.ListQuery {
    public enum SortColumn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ANALYTICS": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .analytics: "ANALYTICS"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ANALYTICS": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .analytics: "ANALYTICS"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create.FileSizeLimit {
    public static var coder: Supabase.Storage.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create.VersioningStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create {
    public enum FileSizeLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Create {
    public enum VersioningStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply.Get.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ANALYTICS": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .analytics: "ANALYTICS"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Update.FileSizeLimit {
    public static var coder: Supabase.Storage.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Update.VersioningStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "SUSPENDED": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .suspended: "SUSPENDED"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Update {
    public enum FileSizeLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension SupabaseStorageContracts.API.Buckets.Request.Update {
    public enum VersioningStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case suspended
        case other(String)
    }
}
