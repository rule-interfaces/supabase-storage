public import Byte
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render.Image.Sign {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Render.Image.Sign {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Render.Image.Sign.Item {
        .init(contract: contract, bucketName: bucketName, objectName: objectName)
    }
}

extension Supabase.Storage.Path.Render.Image.Sign.Item {
    public func get(token: String, download: String? = nil) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.render.image.sign.get(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Render.Image.Sign.Request.GetQuery(token: token, download: download)
        )
    }
}
