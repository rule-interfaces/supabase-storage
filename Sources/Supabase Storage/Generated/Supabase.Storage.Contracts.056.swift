public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.List {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
    }
}

extension Supabase.Storage.Path.Object.List {
    public func callAsFunction(_ bucketName: String) -> Supabase.Storage.Path.Object.List.Item { .init(contract: contract, bucketName: bucketName) }
}

extension Supabase.Storage.Path.Object.List.Item {
    public func list(
        prefix: String,
        limit: Int64? = nil,
        offset: Int64? = nil,
        sortBy: SupabaseStorageContracts.API.Object.List.Request.List.SortBy? = nil,
        search: String? = nil
    ) async throws(Supabase.Storage.Failure) -> [Supabase.Storage.ObjectEntry] {
        try await self.contract.object.list.list(
            bucketName: self.bucketName,
            SupabaseStorageContracts.API.Object.List.Request.List(prefix: prefix, limit: limit, offset: offset, sortBy: sortBy, search: search)
        )
    }
}
