public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Info.Public {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Info.Public {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Info.Public.Item {
        .init(contract: contract, bucketName: bucketName, objectName: objectName)
    }
}

extension Supabase.Storage.Path.Object.Info.Public.Item {
    public func get(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.ObjectInfo {
        try await self.contract.object.info.`public`.get(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }
}
