public import JSON
public import JSON_Macros

extension Supabase.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var version: String?
        public var bucketId: String?
        public var size: Int64?
        public var contentType: String?
        public var cacheControl: String?
        public var contentEncoding: String?
        public var etag: String?
        public var metadata: JSON?
        public var lastModified: String?
        public var createdAt: String?
        public var archivedAt: String?
        public var isDeleteMarker: Bool?
        public var isVersioned: Bool?

        public init(
            id: String,
            name: String,
            version: String? = nil,
            bucketId: String? = nil,
            size: Int64? = nil,
            contentType: String? = nil,
            cacheControl: String? = nil,
            contentEncoding: String? = nil,
            etag: String? = nil,
            metadata: JSON? = nil,
            lastModified: String? = nil,
            createdAt: String? = nil,
            archivedAt: String? = nil,
            isDeleteMarker: Bool? = nil,
            isVersioned: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.version = version
            self.bucketId = bucketId
            self.size = size
            self.contentType = contentType
            self.cacheControl = cacheControl
            self.contentEncoding = contentEncoding
            self.etag = etag
            self.metadata = metadata
            self.lastModified = lastModified
            self.createdAt = createdAt
            self.archivedAt = archivedAt
            self.isDeleteMarker = isDeleteMarker
            self.isVersioned = isVersioned
        }
    }
}
