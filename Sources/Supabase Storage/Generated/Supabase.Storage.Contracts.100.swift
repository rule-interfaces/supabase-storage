public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Upload.Resumable {
    public struct SignStep: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let uploadId: String
    }
}

extension Supabase.Storage.Path.Upload.Resumable {
    public func sign(_ uploadId: String) -> Supabase.Storage.Path.Upload.Resumable.SignStep { .init(contract: contract, uploadId: uploadId) }
}

extension Supabase.Storage.Path.Upload.Resumable.SignStep {
    public func create(
        xSignature: String,
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.create(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateUploadIdHeaders(
                xSignature: xSignature,
                tusResumable: tusResumable,
                uploadMetadata: uploadMetadata,
                xUpsert: xUpsert,
                uploadLength: uploadLength,
                uploadDeferLength: uploadDeferLength,
                uploadConcat: uploadConcat
            )
        )
    }

    public func replace(_ headers: SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.ReplaceHeaders, _ request: [Byte]) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.replace(uploadId: self.uploadId, headers, request)
    }

    public func update(_ headers: SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.UpdateHeaders, _ request: [Byte]) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.update(uploadId: self.uploadId, headers, request)
    }

    public func delete(xSignature: String, tusResumable: String) async throws(Supabase.Storage.Failure) {
        try await self.contract.upload.resumable.sign.delete(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.DeleteHeaders(xSignature: xSignature, tusResumable: tusResumable)
        )
    }

    public func head(xSignature: String, tusResumable: String) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.head(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.HeadHeaders(xSignature: xSignature, tusResumable: tusResumable)
        )
    }

    public func options(xSignature: String? = nil) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.options(uploadId: self.uploadId, SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsUploadIdHeaders(xSignature: xSignature))
    }

    public func createReply(
        xSignature: String,
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateUploadIdHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.create(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateUploadIdHeaders(
                xSignature: xSignature,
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
        _ headers: SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.ReplaceHeaders,
        _ request: [Byte]
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.ReplaceHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.replace(uploadId: self.uploadId, headers, request)
    }

    public func updateReply(
        _ headers: SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.UpdateHeaders,
        _ request: [Byte]
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.update(uploadId: self.uploadId, headers, request)
    }

    public func headReply(
        xSignature: String,
        tusResumable: String
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.head(
            uploadId: self.uploadId,
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.HeadHeaders(xSignature: xSignature, tusResumable: tusResumable)
        )
    }

    public func optionsReply(
        xSignature: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsUploadIdHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.options(uploadId: self.uploadId, SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsUploadIdHeaders(xSignature: xSignature))
    }
}
