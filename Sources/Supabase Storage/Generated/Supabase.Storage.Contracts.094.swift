public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct DeleteVectors: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var deleteVectors: Supabase.Storage.Path.Vector.DeleteVectors { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.DeleteVectors {
    public func delete(vectorBucketName: String, indexName: String, keys: [String]) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.deleteVectors.delete(SupabaseStorageContracts.API.Vector.DeleteVectors.Request.Delete(vectorBucketName: vectorBucketName, indexName: indexName, keys: keys))
    }
}
