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
    public struct GetVectorBucket: GetVectorBucket.Interface, Sendable {
        public protocol Interface {
            func get(_ request: SupabaseStorageContracts.API.Vector.GetVectorBucket.Request.Get) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/GetVectorBucket"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.GetVectorBucket.Request.Get.self)
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String

        public init(vectorBucketName: String) {
            self.vectorBucketName = vectorBucketName
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucket")
        public var vectorBucket: SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get.VectorBucket

        public init(vectorBucket: SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get.VectorBucket) {
            self.vectorBucket = vectorBucket
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorBucket: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("creationTime")
        public var creationTime: Int64?

        public init(vectorBucketName: String, creationTime: Int64? = nil) {
            self.vectorBucketName = vectorBucketName
            self.creationTime = creationTime
        }
    }
}
