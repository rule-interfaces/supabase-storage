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
    public struct GetVectors: GetVectors.Interface, Sendable {
        public protocol Interface {
            func get(_ request: SupabaseStorageContracts.API.Vector.GetVectors.Request.Get) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectors: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.GetVectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/GetVectors"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.GetVectors.Request.Get.self)
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectors {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.GetVectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var keys: [String]
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("returnData")
        public var returnData: Bool?
        @Named("returnMetadata")
        public var returnMetadata: Bool?

        public init(indexName: String, keys: [String], vectorBucketName: String, returnData: Bool? = nil, returnMetadata: Bool? = nil) {
            self.indexName = indexName
            self.keys = keys
            self.vectorBucketName = vectorBucketName
            self.returnData = returnData
            self.returnMetadata = returnMetadata
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectors {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.GetVectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var vectors: [SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors]

        public init(vectors: [SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors]) {
            self.vectors = vectors
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var float32: [Double]

        public init(float32: [Double]) {
            self.float32 = float32
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vectors: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var data: SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors.Data?
        public var metadata: JSON?

        public init(key: String, data: SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors.Data? = nil, metadata: JSON? = nil) {
            self.key = key
            self.data = data
            self.metadata = metadata
        }
    }
}
