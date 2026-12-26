public import JSON
public import JSON_Macros

extension Supabase.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectEntry: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bucketId: String?
        public var owner: String?
        public var ownerId: String?
        public var version: String?
        public var id: String?
        public var updatedAt: String?
        public var createdAt: String?
        public var lastAccessedAt: String?
        public var metadata: JSON?
        public var userMetadata: JSON?
        public var buckets: Supabase.Storage.ObjectEntry.Buckets?

        public init(
            name: String,
            bucketId: String? = nil,
            owner: String? = nil,
            ownerId: String? = nil,
            version: String? = nil,
            id: String? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            lastAccessedAt: String? = nil,
            metadata: JSON? = nil,
            userMetadata: JSON? = nil,
            buckets: Supabase.Storage.ObjectEntry.Buckets? = nil
        ) {
            self.name = name
            self.bucketId = bucketId
            self.owner = owner
            self.ownerId = ownerId
            self.version = version
            self.id = id
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.lastAccessedAt = lastAccessedAt
            self.metadata = metadata
            self.userMetadata = userMetadata
            self.buckets = buckets
        }
    }
}

extension Supabase.Storage.ObjectEntry.Buckets.TypeValue {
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

extension Supabase.Storage.ObjectEntry.Buckets {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension Supabase.Storage.ObjectEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var owner: String?
        public var ownerId: String?
        public var `public`: Bool?
        public var type: Supabase.Storage.ObjectEntry.Buckets.TypeValue?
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
            type: Supabase.Storage.ObjectEntry.Buckets.TypeValue? = nil,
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
