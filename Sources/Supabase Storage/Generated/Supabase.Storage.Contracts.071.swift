public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Item: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object {
    public func callAsFunction(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Item { .init(contract: contract, bucketName: bucketName, objectName: objectName) }
}

extension Supabase.Storage.Path.Object.Item {
    public func get(download: String? = nil, versionId: String? = nil) async throws(Supabase.Storage.Failure) -> [Byte] {
        try await self.contract.object.get(bucketName: self.bucketName, objectName: self.objectName, SupabaseStorageContracts.API.Object.Request.GetQuery(download: download, versionId: versionId))
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        cacheControl: String? = nil,
        contentType: String? = nil,
        contentEncoding: String? = nil,
        metadata: String? = nil,
        xRobotsTag: String? = nil,
        xUpsert: Bool? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.Create {
        try await self.contract.object.create(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Request.CreateHeaders(xRobotsTag: xRobotsTag, xUpsert: xUpsert),
            SupabaseStorageContracts.API.Object.Request.Create(file: file, cacheControl: cacheControl, contentType: contentType, contentEncoding: contentEncoding, metadata: metadata)
        )
    }

    public func update(
        file: HTTP.Body.Multipart.File,
        cacheControl: String? = nil,
        contentType: String? = nil,
        contentEncoding: String? = nil,
        metadata: String? = nil,
        xRobotsTag: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.Update {
        try await self.contract.object.update(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Request.UpdateHeaders(xRobotsTag: xRobotsTag),
            SupabaseStorageContracts.API.Object.Request.Update(file: file, cacheControl: cacheControl, contentType: contentType, contentEncoding: contentEncoding, metadata: metadata)
        )
    }

    public func delete(versionId: String? = nil) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameObjectName {
        try await self.contract.object.delete(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Request.DeleteBucketNameObjectNameQuery(versionId: versionId)
        )
    }

    public func head(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.object.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }

    public func headReply(
        height: Int64? = nil,
        width: Int64? = nil,
        resize: SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize? = nil,
        format: SupabaseStorageContracts.API.Object.Request.HeadQuery.Format? = nil,
        quality: Int64? = nil,
        versionId: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Object.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.object.head(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Request.HeadQuery(height: height, width: width, resize: resize, format: format, quality: quality, versionId: versionId)
        )
    }
}
