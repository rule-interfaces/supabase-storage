public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct GetVectors: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var getVectors: Supabase.Storage.Path.Vector.GetVectors { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.GetVectors {
    public func get(
        indexName: String,
        keys: [String],
        vectorBucketName: String,
        returnData: Bool? = nil,
        returnMetadata: Bool? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get {
        try await self.contract.vector.getVectors.get(
            SupabaseStorageContracts.API.Vector.GetVectors.Request.Get(indexName: indexName, keys: keys, vectorBucketName: vectorBucketName, returnData: returnData, returnMetadata: returnMetadata)
        )
    }
}
