public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Objects: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
    }
}

extension Supabase.Storage.Path {
    public func objects(_ bucketName: String) -> Supabase.Storage.Path.Objects { .init(contract: contract, bucketName: bucketName) }
}

extension Supabase.Storage.Path.Objects {
    public func delete(prefixes: [String]) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest] {
        try await self.contract.object.delete(bucketName: self.bucketName, SupabaseStorageContracts.API.Object.Request.DeleteBucketNameRequest(prefixes: prefixes))
    }
}
