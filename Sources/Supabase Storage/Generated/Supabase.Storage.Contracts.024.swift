import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListIndexes: ListIndexes.Interface, Sendable {
        public protocol Interface {
            func list(_ request: SupabaseStorageContracts.API.Vector.ListIndexes.Request.List) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListIndexes: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.ListIndexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/ListIndexes"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.ListIndexes.Request.List.self)
    }
}

extension SupabaseStorageContracts.API.Vector.ListIndexes {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.ListIndexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("maxResults")
        public var maxResults: Double?
        @Named("nextToken")
        public var nextToken: String?
        public var prefix: String?

        public init(vectorBucketName: String, maxResults: Double? = nil, nextToken: String? = nil, prefix: String? = nil) {
            self.vectorBucketName = vectorBucketName
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.prefix = prefix
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListIndexes {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.ListIndexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var indexes: [SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List.Indexes]
        @Named("nextToken")
        public var nextToken: String?

        public init(indexes: [SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List.Indexes], nextToken: String? = nil) {
            self.indexes = indexes
            self.nextToken = nextToken
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indexes: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("vectorBucketName")
        public var vectorBucketName: String?
        @Named("creationTime")
        public var creationTime: Int64?

        public init(indexName: String, vectorBucketName: String? = nil, creationTime: Int64? = nil) {
            self.indexName = indexName
            self.vectorBucketName = vectorBucketName
            self.creationTime = creationTime
        }
    }
}
