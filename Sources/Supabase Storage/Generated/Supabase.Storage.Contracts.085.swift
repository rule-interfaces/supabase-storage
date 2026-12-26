public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct DeleteIndex: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var deleteIndex: Supabase.Storage.Path.Vector.DeleteIndex { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.DeleteIndex {
    public func delete(indexName: String, vectorBucketName: String) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.deleteIndex.delete(SupabaseStorageContracts.API.Vector.DeleteIndex.Request.Delete(indexName: indexName, vectorBucketName: vectorBucketName))
    }
}
