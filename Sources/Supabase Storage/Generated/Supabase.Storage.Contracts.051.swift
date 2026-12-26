public import Byte
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Sign {
    public struct ItemStep: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Sign {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Sign.ItemStep { .init(contract: contract, bucketName: bucketName, objectName: objectName) }
}

extension Supabase.Storage.Path.Object.Sign.ItemStep {
    public func get(token: String, download: String? = nil) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.object.sign.get(bucketName: self.bucketName, objectName: self.objectName, SupabaseStorageContracts.API.Object.Sign.Request.GetQuery(token: token, download: download))
    }

    public func create(
        expiresIn: Int64,
        transform: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameObjectName {
        try await self.contract.object.sign.create(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName(expiresIn: expiresIn, transform: transform, versionId: versionId)
        )
    }
}
