public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.ListV2 {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
    }
}

extension Supabase.Storage.Path.Object.ListV2 {
    public func callAsFunction(_ bucketName: String) -> Supabase.Storage.Path.Object.ListV2.Item { .init(contract: contract, bucketName: bucketName) }
}

extension Supabase.Storage.Path.Object.ListV2.Item {
    public func list(
        prefix: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        withDelimiter: Bool? = nil,
        sortBy: SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.ListV2.Reply.List {
        try await self.contract.object.listV2.list(
            bucketName: self.bucketName,
            SupabaseStorageContracts.API.Object.ListV2.Request.List(prefix: prefix, limit: limit, cursor: cursor, withDelimiter: withDelimiter, sortBy: sortBy)
        )
    }
}
