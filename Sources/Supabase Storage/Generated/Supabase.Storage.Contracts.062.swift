public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Upload {
    public struct SignStep: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let bucketName: String
        package let objectName: String
    }
}

extension Supabase.Storage.Path.Object.Upload {
    public func sign(_ bucketName: String, _ objectName: String) -> Supabase.Storage.Path.Object.Upload.SignStep { .init(contract: contract, bucketName: bucketName, objectName: objectName) }
}

extension Supabase.Storage.Path.Object.Upload.SignStep {
    public func create(xUpsert: Bool? = nil, xMetadata: String? = nil) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Create {
        try await self.contract.object.upload.sign.create(
            bucketName: self.bucketName,
            objectName: self.objectName,
            SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders(xUpsert: xUpsert, xMetadata: xMetadata)
        )
    }

    public func upload(
        _ query: SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadQuery,
        _ headers: SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders,
        _ request: SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Upload {
        try await self.contract.object.upload.sign.upload(bucketName: self.bucketName, objectName: self.objectName, query, headers, request)
    }
}
