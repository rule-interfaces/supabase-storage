public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Authenticated {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Authenticated {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Authenticated.Item {
        .init(contract: contract, bucketName: bucketName, objectName: objectName)
    }
}

extension Supabase.Storage.Path.Object.Authenticated.Item {
    public func get(download: String? = nil, versionId: String? = nil) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.object.authenticated.get(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Authenticated.Request.GetQuery(download: download, versionId: versionId)
        )
    }

    public func head(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.object.authenticated.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }

    public func headReply(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.object.authenticated.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }
}
