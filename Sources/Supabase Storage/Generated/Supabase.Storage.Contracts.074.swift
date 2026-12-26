public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg {
    public struct Bucket: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Iceberg {
    public var bucket: Supabase.Storage.Path.Iceberg.Bucket { .init(contract: contract) }
}

extension Supabase.Storage.Path.Iceberg.Bucket {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        sortColumn: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortColumn? = nil,
        sortOrder: SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortOrder? = nil,
        search: String? = nil
    ) async throws(Supabase.Storage.Failure) -> [Supabase.Storage.AnalyticsBucket] {
        try await self.contract.iceberg.bucket.list(
            SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery(limit: limit, offset: offset, sortColumn: sortColumn, sortOrder: sortOrder, search: search)
        )
    }

    public func create(name: String) async throws(Supabase.Storage.Failure) -> Supabase.Storage.AnalyticsBucket {
        try await self.contract.iceberg.bucket.create(SupabaseStorageContracts.API.Iceberg.Bucket.Request.Create(name: name))
    }
}
