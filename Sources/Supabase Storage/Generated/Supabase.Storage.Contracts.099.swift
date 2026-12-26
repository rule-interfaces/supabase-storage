public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Upload.Resumable {
    public struct Sign: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Upload.Resumable {
    public var sign: Supabase.Storage.Path.Upload.Resumable.Sign { .init(contract: contract) }
}

extension Supabase.Storage.Path.Upload.Resumable.Sign {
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
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateHeaders(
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

    public func options(xSignature: String? = nil) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.sign.options(SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsHeaders(xSignature: xSignature))
    }

    public func createReply(
        xSignature: String,
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateHeaders2, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.create(
            SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateHeaders(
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

    public func optionsReply(
        xSignature: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsHeaders2, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.sign.options(SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsHeaders(xSignature: xSignature))
    }
}
