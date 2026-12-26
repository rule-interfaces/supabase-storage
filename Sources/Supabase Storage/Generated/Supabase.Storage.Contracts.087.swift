public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct GetIndex: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var getIndex: Supabase.Storage.Path.Vector.GetIndex { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.GetIndex {
    public func get(vectorBucketName: String, indexName: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get {
        try await self.contract.vector.getIndex.get(SupabaseStorageContracts.API.Vector.GetIndex.Request.Get(vectorBucketName: vectorBucketName, indexName: indexName))
    }
}
