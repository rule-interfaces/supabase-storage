public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Bucket: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketId: String
    }
}

extension Supabase.Storage.Path {
    public func bucket(_ bucketId: String) -> Supabase.Storage.Path.Bucket { .init(contract: contract, bucketId: bucketId) }
}

extension Supabase.Storage.Path.Bucket {
    public func empty() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Empty { try await self.contract.buckets.empty(bucketId: self.bucketId) }

    public func get() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Get { try await self.contract.buckets.get(bucketId: self.bucketId) }

    public func update(
        public: Bool? = nil,
        fileSizeLimit: SupabaseStorageContracts.API.Buckets.Request.Update.FileSizeLimit? = nil,
        allowedMimeTypes: [String]? = nil,
        versioningStatus: SupabaseStorageContracts.API.Buckets.Request.Update.VersioningStatus? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Update {
        try await self.contract.buckets.update(
            bucketId: self.bucketId,
            SupabaseStorageContracts.API.Buckets.Request.Update(public: `public`, fileSizeLimit: fileSizeLimit, allowedMimeTypes: allowedMimeTypes, versioningStatus: versioningStatus)
        )
    }

    public func delete() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Buckets.Reply.Delete { try await self.contract.buckets.delete(bucketId: self.bucketId) }
}
