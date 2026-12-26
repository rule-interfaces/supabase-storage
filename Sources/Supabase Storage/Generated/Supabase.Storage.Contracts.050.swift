public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Sign {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
    }
}

extension Supabase.Storage.Path.Object.Sign {
    public func callAsFunction(_ bucketName: String) -> Supabase.Storage.Path.Object.Sign.Item { .init(contract: contract, bucketName: bucketName) }
}

extension Supabase.Storage.Path.Object.Sign.Item {
    public func create(expiresIn: Int64, paths: [String]) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameRequest] {
        try await self.contract.object.sign.create(bucketName: self.bucketName, SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameRequest(expiresIn: expiresIn, paths: paths))
    }
}
