public import HTTP
public import HTTP_Router_Reply
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Upload {
    public struct Resumable: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Upload {
    public var resumable: Supabase.Storage.Path.Upload.Resumable { .init(contract: contract) }
}

extension Supabase.Storage.Path.Upload.Resumable {
    public func create(
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) {
        _ = try await self.contract.upload.resumable.create(
            SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders(
                tusResumable: tusResumable,
                uploadMetadata: uploadMetadata,
                xUpsert: xUpsert,
                uploadLength: uploadLength,
                uploadDeferLength: uploadDeferLength,
                uploadConcat: uploadConcat
            )
        )
    }

    public func options() async throws(Supabase.Storage.Failure) { _ = try await self.contract.upload.resumable.options() }

    public func createReply(
        tusResumable: String,
        uploadMetadata: String,
        xUpsert: Bool? = nil,
        uploadLength: Int64? = nil,
        uploadDeferLength: Int64? = nil,
        uploadConcat: String? = nil
    ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.create(
            SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders(
                tusResumable: tusResumable,
                uploadMetadata: uploadMetadata,
                xUpsert: xUpsert,
                uploadLength: uploadLength,
                uploadDeferLength: uploadDeferLength,
                uploadConcat: uploadConcat
            )
        )
    }

    public func optionsReply() async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders, HTTP.Reply.Nothing> {
        try await self.contract.upload.resumable.options()
    }
}
