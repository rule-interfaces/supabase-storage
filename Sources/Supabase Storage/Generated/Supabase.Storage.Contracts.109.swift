public import Byte
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render.Image.Public {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Render.Image.Public {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Render.Image.Public.Item {
        .init(contract: contract, bucketName: bucketName, objectName: objectName)
    }
}

extension Supabase.Storage.Path.Render.Image.Public.Item {
    public func get(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery.Format? = nil,
        quality: Int64? = nil,
        download: String? = nil
    ) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.render.image.`public`.get(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery(height: height, width: width, resize: resize, format: format, quality: quality, download: download)
        )
    }
}
