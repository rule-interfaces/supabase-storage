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
    public struct DeleteVectorBucket: DeleteVectorBucket.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request.Delete) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteVectorBucket: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/DeleteVectorBucket"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request.Delete.self)
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteVectorBucket {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String

        public init(vectorBucketName: String) {
            self.vectorBucketName = vectorBucketName
        }
    }
}
