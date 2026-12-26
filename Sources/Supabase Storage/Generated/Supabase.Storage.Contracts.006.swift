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
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseStorageContracts.API.Object.Copy.Request.Create) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Copy.Reply.Create
        }
    }
}

extension SupabaseStorageContracts.API.Object.Copy: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/copy"
        HTTP.Body.json(SupabaseStorageContracts.API.Object.Copy.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Object.Copy {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bucketId")
        public var bucketId: String
        @Named("sourceKey")
        public var sourceKey: String
        @Named("destinationKey")
        public var destinationKey: String
        @Named("destinationBucket")
        public var destinationBucket: String?
        public var metadata: SupabaseStorageContracts.API.Object.Copy.Request.Create.Metadata?
        @Named("copyMetadata")
        public var copyMetadata: Bool?

        public init(
            bucketId: String,
            sourceKey: String,
            destinationKey: String,
            destinationBucket: String? = nil,
            metadata: SupabaseStorageContracts.API.Object.Copy.Request.Create.Metadata? = nil,
            copyMetadata: Bool? = nil
        ) {
            self.bucketId = bucketId
            self.sourceKey = sourceKey
            self.destinationKey = destinationKey
            self.destinationBucket = destinationBucket
            self.metadata = metadata
            self.copyMetadata = copyMetadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Copy {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Copy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Id")
        public var id: String?
        public var name: String?
        public var bucketId: String?
        public var owner: String?
        public var ownerId: String?
        public var version: String?
        @Named("id")
        public var id2: String?
        public var updatedAt: String?
        public var createdAt: String?
        public var lastAccessedAt: String?
        public var metadata: JSON?
        public var userMetadata: JSON?
        public var buckets: SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets?

        public init(
            key: String,
            id: String? = nil,
            name: String? = nil,
            bucketId: String? = nil,
            owner: String? = nil,
            ownerId: String? = nil,
            version: String? = nil,
            id2: String? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            lastAccessedAt: String? = nil,
            metadata: JSON? = nil,
            userMetadata: JSON? = nil,
            buckets: SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets? = nil
        ) {
            self.key = key
            self.id = id
            self.name = name
            self.bucketId = bucketId
            self.owner = owner
            self.ownerId = ownerId
            self.version = version
            self.id2 = id2
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.lastAccessedAt = lastAccessedAt
            self.metadata = metadata
            self.userMetadata = userMetadata
            self.buckets = buckets
        }
    }
}

extension SupabaseStorageContracts.API.Object.Copy.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("cacheControl")
        public var cacheControl: String?
        public var mimetype: String?

        public init(cacheControl: String? = nil, mimetype: String? = nil) {
            self.cacheControl = cacheControl
            self.mimetype = mimetype
        }
    }
}

extension SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets.TypeValue {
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

extension SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.Copy.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var owner: String?
        public var ownerId: String?
        public var `public`: Bool?
        public var type: SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets.TypeValue?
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
            type: SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets.TypeValue? = nil,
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
