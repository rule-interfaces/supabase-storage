public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Buckets: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var buckets: Supabase.Storage.Path.Buckets { .init(contract: contract) }
}

extension Supabase.Storage.Path.Buckets {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        sortColumn: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortColumn? = nil,
        sortOrder: SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortOrder? = nil,
        search: String? = nil
    ) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Buckets.Reply.List] {
        try await self.contract.buckets.list(SupabaseStorageContracts.API.Buckets.Request.ListQuery(limit: limit, offset: offset, sortColumn: sortColumn, sortOrder: sortOrder, search: search))
    }

    public func create(
        name: String,
        id: String? = nil,
        public: Bool? = nil,
        type: SupabaseStorageContracts.API.Buckets.Request.Create.TypeValue? = nil,
        fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Create.FileSizeLimit? = nil,
        allowedMimeTypes: [String]? = nil,
        versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Create.VersioningStatus? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Create {
        try await self.contract.buckets.create(
            SupabaseStorageContracts.API.Buckets.Request.Create(
                name: name,
                id: id,
                public: `public`,
                type: type,
                fileSizeLimit: fileSizeLimit,
                allowedMimeTypes: allowedMimeTypes,
                versioningStatus: versioningStatus
            )
        )
    }
}
