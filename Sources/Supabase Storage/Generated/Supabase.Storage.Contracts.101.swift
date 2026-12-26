public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Upload {
    public struct ResumableStep: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let uploadId: String
    }
}

extension Supabase.Storage.Path.Upload {
    public func resumable(_ uploadId: String) -> Supabase.Storage.Path.Upload.ResumableStep { .init(contract: contract, uploadId: uploadId) }
}

extension Supabase.Storage.Path.Upload.ResumableStep {
    public func create(
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.create(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders(
                tusResumable: tusResumable,
                uploadMetadata: uploadMetadata,
                xUpsert: xUpsert,
                uploadLength: uploadLength,
                uploadDeferLength: uploadDeferLength,
                uploadConcat: uploadConcat
            )
        )
    }

    public func replace(_ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders, _ request: [Byte]) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.replace(uploadId: self.uploadId, headers, request)
    }

    public func update(_ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders, _ request: [Byte]) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.update(uploadId: self.uploadId, headers, request)
    }

    public func delete(tusResumable: String) async throws(Supabase.Storage.Failure) {
        try await self.contract.upload.resumable.delete(uploadId: self.uploadId, SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders(tusResumable: tusResumable))
    }

    public func head(tusResumable: String) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.head(uploadId: self.uploadId, SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders(tusResumable: tusResumable))
    }

    public func options() async throws(Supabase.Storage.Failure) { _ = try await self.contract.upload.resumable.options(uploadId: self.uploadId) }

    public func createReply(
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.create(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders(
                tusResumable: tusResumable,
                uploadMetadata: uploadMetadata,
                xUpsert: xUpsert,
                uploadLength: uploadLength,
                uploadDeferLength: uploadDeferLength,
                uploadConcat: uploadConcat
            )
        )
    }

    public func replaceReply(
        _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders,
        _ request: [Byte]
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.replace(uploadId: self.uploadId, headers, request)
    }

    public func updateReply(
        _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders,
        _ request: [Byte]
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.update(uploadId: self.uploadId, headers, request)
    }

    public func headReply(tusResumable: String) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.head(uploadId: self.uploadId, SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders(tusResumable: tusResumable))
    }

    public func optionsReply() async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.options(uploadId: self.uploadId)
    }
}
