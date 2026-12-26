public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Info.Authenticated {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Info.Authenticated {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Info.Authenticated.Item {
        .init(contract: contract, bucketName: bucketName, objectName: objectName)
    }
}

extension Supabase.Storage.Path.Object.Info.Authenticated.Item {
    public func get(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.ObjectInfo {
        try await self.contract.object.info.authenticated.get(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }
}
