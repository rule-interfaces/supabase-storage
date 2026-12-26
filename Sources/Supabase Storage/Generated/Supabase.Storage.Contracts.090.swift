public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct ListVectorBuckets: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var listVectorBuckets: Supabase.Storage.Path.Vector.ListVectorBuckets { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.ListVectorBuckets {
    public func list(
        maxResults: Double? = nil,
        nextToken: String? = nil,
        prefix: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List {
        try await self.contract.vector.listVectorBuckets.list(SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request.List(maxResults: maxResults, nextToken: nextToken, prefix: prefix))
    }
}
