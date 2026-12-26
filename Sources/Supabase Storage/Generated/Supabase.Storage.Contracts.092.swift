public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct PutVectors: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var putVectors: Supabase.Storage.Path.Vector.PutVectors { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.PutVectors {
    public func update(vectorBucketName: String, indexName: String, vectors: [SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors]) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.putVectors.update(SupabaseStorageContracts.API.Vector.PutVectors.Request.Update(vectorBucketName: vectorBucketName, indexName: indexName, vectors: vectors))
    }
}
