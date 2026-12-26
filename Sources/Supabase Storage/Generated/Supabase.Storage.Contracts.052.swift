public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Move: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var move: Supabase.Storage.Path.Object.Move { .init(contract: contract) }
}

extension Supabase.Storage.Path.Object.Move {
    public func create(
        bucketId: String,
        sourceKey: String,
        destinationKey: String,
        destinationBucket: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Move.Reply.Create {
        try await self.contract.object.move.create(
            SupabaseStorageContracts.API.Object.Move.Request.Create(bucketId: bucketId, sourceKey: sourceKey, destinationKey: destinationKey, destinationBucket: destinationBucket)
        )
    }
}
