public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct CreateVectorBucket: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var createVectorBucket: Supabase.Storage.Path.Vector.CreateVectorBucket { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.CreateVectorBucket {
    public func create(vectorBucketName: String) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.createVectorBucket.create(SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request.Create(vectorBucketName: vectorBucketName))
    }
}
