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
    public struct DeleteIndex: DeleteIndex.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: SupabaseStorageContracts.API.Vector.DeleteIndex.Request.Delete) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteIndex: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.DeleteIndex.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/DeleteIndex"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.DeleteIndex.Request.Delete.self)
    }
}

extension SupabaseStorageContracts.API.Vector.DeleteIndex {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.DeleteIndex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("vectorBucketName")
        public var vectorBucketName: String

        public init(indexName: String, vectorBucketName: String) {
            self.indexName = indexName
            self.vectorBucketName = vectorBucketName
        }
    }
}
