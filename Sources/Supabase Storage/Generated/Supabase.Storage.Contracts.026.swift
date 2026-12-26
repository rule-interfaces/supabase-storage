import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateVectorBucket: CreateVectorBucket.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request.Create) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.CreateVectorBucket: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.CreateVectorBucket.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/CreateVectorBucket"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Vector.CreateVectorBucket {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String

        public init(vectorBucketName: String) {
            self.vectorBucketName = vectorBucketName
        }
    }
}
