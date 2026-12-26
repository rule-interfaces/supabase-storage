public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Public {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Public {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Public.Item { .init(contract: contract, bucketName: bucketName, objectName: objectName) }
}

extension Supabase.Storage.Path.Object.Public.Item {
    public func get(download: String? = nil) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.object.`public`.get(bucketName: self.bucketName, objectName: self.objectName, SupabaseStorageContracts.API.Object.Public.Request.GetQuery(download: download))
    }

    public func head(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.object.`public`.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Public.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }

    public func headReply(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Object.Public.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.object.`public`.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Public.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }
}
