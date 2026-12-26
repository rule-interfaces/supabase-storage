public import Supabase_Storage_Types

extension Supabase.Storage.Path.Cdn {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Cdn {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Cdn.Item { .init(contract: contract, bucketName: bucketName, objectName: objectName) }
}

extension Supabase.Storage.Path.Cdn.Item {
    public func delete() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Cdn.Reply.Delete {
        try await self.contract.cdn.delete(bucketName: self.bucketName, objectName: self.objectName)
    }
}
