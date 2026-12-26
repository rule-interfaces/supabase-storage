public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Copy: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var copy: Supabase.Storage.Path.Object.Copy { .init(contract: contract) }
}

extension Supabase.Storage.Path.Object.Copy {
    public func create(
        bucketId: String,
        sourceKey: String,
        destinationKey: String,
        destinationBucket: String? = nil,
        metadata: SupabaseStorageContracts.API.Object.Copy.Request.Create.Metadata? = nil,
        copyMetadata: Bool? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Copy.Reply.Create {
        try await self.contract.object.copy.create(
            SupabaseStorageContracts.API.Object.Copy.Request.Create(
                bucketId: bucketId,
                sourceKey: sourceKey,
                destinationKey: destinationKey,
                destinationBucket: destinationBucket,
                metadata: metadata,
                copyMetadata: copyMetadata
            )
        )
    }
}
