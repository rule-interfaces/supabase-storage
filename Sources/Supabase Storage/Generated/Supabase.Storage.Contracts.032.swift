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
    public struct DeleteVectors: DeleteVectors.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: SupabaseStorageContracts.API.Vector.DeleteVectors.Request.Delete) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteVectors: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.DeleteVectors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/DeleteVectors"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.DeleteVectors.Request.Delete.self)
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteVectors {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.DeleteVectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("indexName")
        public var indexName: String
        public var keys: [String]

        public init(vectorBucketName: String, indexName: String, keys: [String]) {
            self.vectorBucketName = vectorBucketName
            self.indexName = indexName
            self.keys = keys
        }
    }
}
