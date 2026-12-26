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
    public struct ListVectors: ListVectors.Interface, Sendable {
        public protocol Interface {
            func list(_ request: SupabaseStorageContracts.API.Vector.ListVectors.Request.List) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListVectors.Reply.List
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectors: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.ListVectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/ListVectors"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.ListVectors.Request.List.self)
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectors {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.ListVectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("indexName")
        public var indexName: String
        @Named("indexArn")
        public var indexArn: String?
        @Named("maxResults")
        public var maxResults: Double?
        @Named("nextToken")
        public var nextToken: String?
        @Named("returnData")
        public var returnData: Bool?
        @Named("returnMetadata")
        public var returnMetadata: Bool?
        @Named("segmentCount")
        public var segmentCount: Double?
        @Named("segmentIndex")
        public var segmentIndex: Double?

        public init(
            vectorBucketName: String,
            indexName: String,
            indexArn: String? = nil,
            maxResults: Double? = nil,
            nextToken: String? = nil,
            returnData: Bool? = nil,
            returnMetadata: Bool? = nil,
            segmentCount: Double? = nil,
            segmentIndex: Double? = nil
        ) {
            self.vectorBucketName = vectorBucketName
            self.indexName = indexName
            self.indexArn = indexArn
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.returnData = returnData
            self.returnMetadata = returnMetadata
            self.segmentCount = segmentCount
            self.segmentIndex = segmentIndex
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectors {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.ListVectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var vectors: [SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors]
        @Named("nextToken")
        public var nextToken: String?

        public init(vectors: [SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors], nextToken: String? = nil) {
            self.vectors = vectors
            self.nextToken = nextToken
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var float32: [Double]

        public init(float32: [Double]) {
            self.float32 = float32
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectors.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vectors: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var data: SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors.Data?
        public var metadata: JSON?

        public init(key: String, data: SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors.Data? = nil, metadata: JSON? = nil) {
            self.key = key
            self.data = data
            self.metadata = metadata
        }
    }
}
