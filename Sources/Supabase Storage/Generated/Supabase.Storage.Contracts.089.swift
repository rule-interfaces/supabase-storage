public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct DeleteVectorBucket: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var deleteVectorBucket: Supabase.Storage.Path.Vector.DeleteVectorBucket { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.DeleteVectorBucket {
    public func delete(vectorBucketName: String) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.deleteVectorBucket.delete(SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request.Delete(vectorBucketName: vectorBucketName))
    }
}
