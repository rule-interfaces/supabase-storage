public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Upload {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var sign: SupabaseStorageContracts.API.Upload.Resumable.Sign { get }
            func create(
                _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2, HTTP.Reply.Nothing>
            func options() async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders, HTTP.Reply.Nothing>
            func create(
                uploadId: String,
                _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders, HTTP.Reply.Nothing>
            func replace(
                uploadId: String,
                _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders,
                _ request: [Byte]
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders, HTTP.Reply.Nothing>
            func update(
                uploadId: String,
                _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders, HTTP.Reply.Nothing>
            func delete(uploadId: String, _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders) async throws(Supabase.Storage.Failure)
            func head(
                uploadId: String,
                _ headers: SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders, HTTP.Reply.Nothing>
            func options(uploadId: String) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable: HTTP.Interface {}

extension SupabaseStorageContracts.API.Upload.Resumable.CreateHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/upload/resumable"
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Options: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "storage/v1/upload/resumable"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.CreateUploadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("storage/v1/upload/resumable/sign")
        "storage/v1/upload/resumable"
        \.uploadId
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/upload/resumable"
        \.uploadId
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "offset+octet-stream"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/upload/resumable"
        \.uploadId
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "offset+octet-stream"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/upload/resumable"
        \.uploadId
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders.self)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "storage/v1/upload/resumable"
        \.uploadId
        HTTP.Header.record(SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.OptionsUploadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        HTTP.Segments.Except("storage/v1/upload/resumable/sign")
        "storage/v1/upload/resumable"
        \.uploadId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String
        public var uploadMetadata: String
        public var xUpsert: Bool?
        public var uploadLength: Int64?
        public var uploadDeferLength: Int64?
        public var uploadConcat: String?

        public init(tusResumable: String, uploadMetadata: String, xUpsert: Bool? = nil, uploadLength: Int64? = nil, uploadDeferLength: Int64? = nil, uploadConcat: String? = nil) {
            self.tusResumable = tusResumable
            self.uploadMetadata = uploadMetadata
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
            self.uploadDeferLength = uploadDeferLength
            self.uploadConcat = uploadConcat
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct CreateUploadIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String
        public var uploadMetadata: String
        public var xUpsert: Bool?
        public var uploadLength: Int64?
        public var uploadDeferLength: Int64?
        public var uploadConcat: String?

        public init(tusResumable: String, uploadMetadata: String, xUpsert: Bool? = nil, uploadLength: Int64? = nil, uploadDeferLength: Int64? = nil, uploadConcat: String? = nil) {
            self.tusResumable = tusResumable
            self.uploadMetadata = uploadMetadata
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
            self.uploadDeferLength = uploadDeferLength
            self.uploadConcat = uploadConcat
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String
        public var uploadOffset: Int64
        public var xUpsert: Bool?
        public var uploadLength: Int64?

        public init(tusResumable: String, uploadOffset: Int64, xUpsert: Bool? = nil, uploadLength: Int64? = nil) {
            self.tusResumable = tusResumable
            self.uploadOffset = uploadOffset
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String
        public var uploadOffset: Int64
        public var xUpsert: Bool?
        public var uploadLength: Int64?

        public init(tusResumable: String, uploadOffset: Int64, xUpsert: Bool? = nil, uploadLength: Int64? = nil) {
            self.tusResumable = tusResumable
            self.uploadOffset = uploadOffset
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String

        public init(tusResumable: String) {
            self.tusResumable = tusResumable
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusResumable: String

        public init(tusResumable: String) {
            self.tusResumable = tusResumable
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct CreateHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var uploadOffset: Int64?
        public var uploadExpires: String?

        public init(location: String? = nil, uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.location = location
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct OptionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusVersion: String?
        public var tusResumable: String?
        public var tusExtension: String?
        public var tusMaxSize: String?

        public init(tusVersion: String? = nil, tusResumable: String? = nil, tusExtension: String? = nil, tusMaxSize: String? = nil) {
            self.tusVersion = tusVersion
            self.tusResumable = tusResumable
            self.tusExtension = tusExtension
            self.tusMaxSize = tusMaxSize
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct CreateUploadIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var uploadOffset: Int64?
        public var uploadExpires: String?

        public init(location: String? = nil, uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.location = location
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var uploadOffset: Int64?
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var uploadOffset: Int64?
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var uploadOffset: Int64?
        public var uploadLength: Int64?
        public var uploadMetadata: String?
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadLength: Int64? = nil, uploadMetadata: String? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadLength = uploadLength
            self.uploadMetadata = uploadMetadata
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply {
    public struct OptionsUploadIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tusVersion: String?
        public var tusResumable: String?
        public var tusExtension: String?
        public var tusMaxSize: String?

        public init(tusVersion: String? = nil, tusResumable: String? = nil, tusExtension: String? = nil, tusMaxSize: String? = nil) {
            self.tusVersion = tusVersion
            self.tusResumable = tusResumable
            self.tusExtension = tusExtension
            self.tusMaxSize = tusMaxSize
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["x-upsert", "Tus-Resumable", "Upload-Length", "Upload-Defer-Length", "Upload-Metadata", "Upload-Concat"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            tusResumable: values.tusResumable,
            uploadMetadata: values.uploadMetadata,
            xUpsert: values.xUpsert,
            uploadLength: values.uploadLength,
            uploadDeferLength: values.uploadDeferLength,
            uploadConcat: values.uploadConcat
        )
    }

    public var values: Values {
        .init(tusResumable: tusResumable, uploadMetadata: uploadMetadata, xUpsert: xUpsert, uploadLength: uploadLength, uploadDeferLength: uploadDeferLength, uploadConcat: uploadConcat)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String
        @Named("Upload-Metadata")
        public var uploadMetadata: String
        @Named("x-upsert")
        public var xUpsert: Bool?
        @Named("Upload-Length")
        public var uploadLength: Int64?
        @Named("Upload-Defer-Length")
        public var uploadDeferLength: Int64?
        @Named("Upload-Concat")
        public var uploadConcat: String?

        public init(tusResumable: String, uploadMetadata: String, xUpsert: Bool? = nil, uploadLength: Int64? = nil, uploadDeferLength: Int64? = nil, uploadConcat: String? = nil) {
            self.tusResumable = tusResumable
            self.uploadMetadata = uploadMetadata
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
            self.uploadDeferLength = uploadDeferLength
            self.uploadConcat = uploadConcat
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2 {
    public static var names: [String] { ["Location", "Upload-Offset", "Upload-Expires"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, uploadOffset: values.uploadOffset, uploadExpires: values.uploadExpires)
    }

    public var values: Values { .init(location: location, uploadOffset: uploadOffset, uploadExpires: uploadExpires) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("Upload-Offset")
        public var uploadOffset: Int64?
        @Named("Upload-Expires")
        public var uploadExpires: String?

        public init(location: String? = nil, uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.location = location
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders {
    public static var names: [String] { ["Tus-Version", "Tus-Resumable", "Tus-Extension", "Tus-Max-Size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusVersion: values.tusVersion, tusResumable: values.tusResumable, tusExtension: values.tusExtension, tusMaxSize: values.tusMaxSize)
    }

    public var values: Values { .init(tusVersion: tusVersion, tusResumable: tusResumable, tusExtension: tusExtension, tusMaxSize: tusMaxSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Version")
        public var tusVersion: String?
        @Named("Tus-Resumable")
        public var tusResumable: String?
        @Named("Tus-Extension")
        public var tusExtension: String?
        @Named("Tus-Max-Size")
        public var tusMaxSize: String?

        public init(tusVersion: String? = nil, tusResumable: String? = nil, tusExtension: String? = nil, tusMaxSize: String? = nil) {
            self.tusVersion = tusVersion
            self.tusResumable = tusResumable
            self.tusExtension = tusExtension
            self.tusMaxSize = tusMaxSize
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders {
    public static var names: [String] { ["x-upsert", "Tus-Resumable", "Upload-Length", "Upload-Defer-Length", "Upload-Metadata", "Upload-Concat"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            tusResumable: values.tusResumable,
            uploadMetadata: values.uploadMetadata,
            xUpsert: values.xUpsert,
            uploadLength: values.uploadLength,
            uploadDeferLength: values.uploadDeferLength,
            uploadConcat: values.uploadConcat
        )
    }

    public var values: Values {
        .init(tusResumable: tusResumable, uploadMetadata: uploadMetadata, xUpsert: xUpsert, uploadLength: uploadLength, uploadDeferLength: uploadDeferLength, uploadConcat: uploadConcat)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String
        @Named("Upload-Metadata")
        public var uploadMetadata: String
        @Named("x-upsert")
        public var xUpsert: Bool?
        @Named("Upload-Length")
        public var uploadLength: Int64?
        @Named("Upload-Defer-Length")
        public var uploadDeferLength: Int64?
        @Named("Upload-Concat")
        public var uploadConcat: String?

        public init(tusResumable: String, uploadMetadata: String, xUpsert: Bool? = nil, uploadLength: Int64? = nil, uploadDeferLength: Int64? = nil, uploadConcat: String? = nil) {
            self.tusResumable = tusResumable
            self.uploadMetadata = uploadMetadata
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
            self.uploadDeferLength = uploadDeferLength
            self.uploadConcat = uploadConcat
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders {
    public static var names: [String] { ["Location", "Upload-Offset", "Upload-Expires"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, uploadOffset: values.uploadOffset, uploadExpires: values.uploadExpires)
    }

    public var values: Values { .init(location: location, uploadOffset: uploadOffset, uploadExpires: uploadExpires) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("Upload-Offset")
        public var uploadOffset: Int64?
        @Named("Upload-Expires")
        public var uploadExpires: String?

        public init(location: String? = nil, uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.location = location
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders {
    public static var names: [String] { ["x-upsert", "Tus-Resumable", "Upload-Offset", "Upload-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusResumable: values.tusResumable, uploadOffset: values.uploadOffset, xUpsert: values.xUpsert, uploadLength: values.uploadLength)
    }

    public var values: Values { .init(tusResumable: tusResumable, uploadOffset: uploadOffset, xUpsert: xUpsert, uploadLength: uploadLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String
        @Named("Upload-Offset")
        public var uploadOffset: Int64
        @Named("x-upsert")
        public var xUpsert: Bool?
        @Named("Upload-Length")
        public var uploadLength: Int64?

        public init(tusResumable: String, uploadOffset: Int64, xUpsert: Bool? = nil, uploadLength: Int64? = nil) {
            self.tusResumable = tusResumable
            self.uploadOffset = uploadOffset
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders {
    public static var names: [String] { ["Upload-Offset", "Upload-Expires"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadOffset: values.uploadOffset, uploadExpires: values.uploadExpires)
    }

    public var values: Values { .init(uploadOffset: uploadOffset, uploadExpires: uploadExpires) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Offset")
        public var uploadOffset: Int64?
        @Named("Upload-Expires")
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders {
    public static var names: [String] { ["x-upsert", "Tus-Resumable", "Upload-Offset", "Upload-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusResumable: values.tusResumable, uploadOffset: values.uploadOffset, xUpsert: values.xUpsert, uploadLength: values.uploadLength)
    }

    public var values: Values { .init(tusResumable: tusResumable, uploadOffset: uploadOffset, xUpsert: xUpsert, uploadLength: uploadLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String
        @Named("Upload-Offset")
        public var uploadOffset: Int64
        @Named("x-upsert")
        public var xUpsert: Bool?
        @Named("Upload-Length")
        public var uploadLength: Int64?

        public init(tusResumable: String, uploadOffset: Int64, xUpsert: Bool? = nil, uploadLength: Int64? = nil) {
            self.tusResumable = tusResumable
            self.uploadOffset = uploadOffset
            self.xUpsert = xUpsert
            self.uploadLength = uploadLength
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders {
    public static var names: [String] { ["Upload-Offset", "Upload-Expires"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadOffset: values.uploadOffset, uploadExpires: values.uploadExpires)
    }

    public var values: Values { .init(uploadOffset: uploadOffset, uploadExpires: uploadExpires) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Offset")
        public var uploadOffset: Int64?
        @Named("Upload-Expires")
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders {
    public static var names: [String] { ["Tus-Resumable"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusResumable: values.tusResumable)
    }

    public var values: Values { .init(tusResumable: tusResumable) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String

        public init(tusResumable: String) {
            self.tusResumable = tusResumable
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders {
    public static var names: [String] { ["Tus-Resumable"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusResumable: values.tusResumable)
    }

    public var values: Values { .init(tusResumable: tusResumable) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public var tusResumable: String

        public init(tusResumable: String) {
            self.tusResumable = tusResumable
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders {
    public static var names: [String] { ["Upload-Offset", "Upload-Length", "Upload-Metadata", "Upload-Expires"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadOffset: values.uploadOffset, uploadLength: values.uploadLength, uploadMetadata: values.uploadMetadata, uploadExpires: values.uploadExpires)
    }

    public var values: Values { .init(uploadOffset: uploadOffset, uploadLength: uploadLength, uploadMetadata: uploadMetadata, uploadExpires: uploadExpires) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Offset")
        public var uploadOffset: Int64?
        @Named("Upload-Length")
        public var uploadLength: Int64?
        @Named("Upload-Metadata")
        public var uploadMetadata: String?
        @Named("Upload-Expires")
        public var uploadExpires: String?

        public init(uploadOffset: Int64? = nil, uploadLength: Int64? = nil, uploadMetadata: String? = nil, uploadExpires: String? = nil) {
            self.uploadOffset = uploadOffset
            self.uploadLength = uploadLength
            self.uploadMetadata = uploadMetadata
            self.uploadExpires = uploadExpires
        }
    }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders {
    public static var names: [String] { ["Tus-Version", "Tus-Resumable", "Tus-Extension", "Tus-Max-Size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tusVersion: values.tusVersion, tusResumable: values.tusResumable, tusExtension: values.tusExtension, tusMaxSize: values.tusMaxSize)
    }

    public var values: Values { .init(tusVersion: tusVersion, tusResumable: tusResumable, tusExtension: tusExtension, tusMaxSize: tusMaxSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Version")
        public var tusVersion: String?
        @Named("Tus-Resumable")
        public var tusResumable: String?
        @Named("Tus-Extension")
        public var tusExtension: String?
        @Named("Tus-Max-Size")
        public var tusMaxSize: String?

        public init(tusVersion: String? = nil, tusResumable: String? = nil, tusExtension: String? = nil, tusMaxSize: String? = nil) {
            self.tusVersion = tusVersion
            self.tusResumable = tusResumable
            self.tusExtension = tusExtension
            self.tusMaxSize = tusMaxSize
        }
    }
}
