public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct ListIndexes: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var listIndexes: Supabase.Storage.Path.Vector.ListIndexes { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.ListIndexes {
    public func list(
        vectorBucketName: String,
        maxResults: Double? = nil,
        nextToken: String? = nil,
        prefix: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List {
        try await self.contract.vector.listIndexes.list(
            SupabaseStorageContracts.API.Vector.ListIndexes.Request.List(vectorBucketName: vectorBucketName, maxResults: maxResults, nextToken: nextToken, prefix: prefix)
        )
    }
}
