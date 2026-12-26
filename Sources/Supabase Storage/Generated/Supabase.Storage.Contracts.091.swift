public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct GetVectorBucket: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var getVectorBucket: Supabase.Storage.Path.Vector.GetVectorBucket { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.GetVectorBucket {
    public func get(vectorBucketName: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get {
        try await self.contract.vector.getVectorBucket.get(SupabaseStorageContracts.API.Vector.GetVectorBucket.Request.Get(vectorBucketName: vectorBucketName))
    }
}
