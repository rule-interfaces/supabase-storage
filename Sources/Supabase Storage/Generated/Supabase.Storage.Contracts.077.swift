public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg {
    public struct BucketStep: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
    }
}

extension Supabase.Storage.Path.Iceberg {
    public func bucket(_ bucketName: String) -> Supabase.Storage.Path.Iceberg.BucketStep { .init(contract: contract, bucketName: bucketName) }
}

extension Supabase.Storage.Path.Iceberg.BucketStep {
    public func delete() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.Bucket.Reply.Delete {
        try await self.contract.iceberg.bucket.delete(bucketName: self.bucketName)
    }
}
