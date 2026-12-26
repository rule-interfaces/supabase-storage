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
    public struct QueryVectors: QueryVectors.Interface, Sendable {
        public protocol Interface {
            func query(_ request: SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query
        }
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/QueryVectors"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query.self)
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("queryVector")
        public var queryVector: SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query.QueryVector
        @Named("topK")
        public var topK: Double
        @Named("vectorBucketName")
        public var vectorBucketName: String
        public var filter: JSON?
        @Named("indexArn")
        public var indexArn: String?
        @Named("returnDistance")
        public var returnDistance: Bool?
        @Named("returnMetadata")
        public var returnMetadata: Bool?

        public init(
            indexName: String,
            queryVector: SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query.QueryVector,
            topK: Double,
            vectorBucketName: String,
            filter: JSON? = nil,
            indexArn: String? = nil,
            returnDistance: Bool? = nil,
            returnMetadata: Bool? = nil
        ) {
            self.indexName = indexName
            self.queryVector = queryVector
            self.topK = topK
            self.vectorBucketName = vectorBucketName
            self.filter = filter
            self.indexArn = indexArn
            self.returnDistance = returnDistance
            self.returnMetadata = returnMetadata
        }
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var vectors: [SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors]
        @Named("distanceMetric")
        public var distanceMetric: String?

        public init(vectors: [SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors], distanceMetric: String? = nil) {
            self.vectors = vectors
            self.distanceMetric = distanceMetric
        }
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryVector: Hashable, Sendable, JSON.Coded {
        public var float32: [Double]

        public init(float32: [Double]) {
            self.float32 = float32
        }
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var float32: [Double]

        public init(float32: [Double]) {
            self.float32 = float32
        }
    }
}

extension SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vectors: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var distance: Double?
        public var data: SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors.Data?
        public var metadata: JSON?

        public init(key: String, distance: Double? = nil, data: SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors.Data? = nil, metadata: JSON? = nil) {
            self.key = key
            self.distance = distance
            self.data = data
            self.metadata = metadata
        }
    }
}
