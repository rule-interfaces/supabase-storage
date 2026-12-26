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

extension SupabaseStorageContracts.API.Object {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticated: Authenticated.Interface, Sendable {
        public protocol Interface {
            func get(bucketName: String, objectName: String, _ query: SupabaseStorageContracts.API.Object.Authenticated.Request.GetQuery) async throws(Supabase.Storage.Failure) -> [Byte]
            func head(
                bucketName: String,
                objectName: String,
                _ query: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Authenticated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/object/authenticated"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Authenticated.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Supabase.Storage.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "storage/v1/object/authenticated"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders>, HTTP.Reply.Nothing>,
            Supabase.Storage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var download: String?
        @Named("versionId")
        public var versionId: String?

        public init(download: String? = nil, versionId: String? = nil) {
            self.download = download
            self.versionId = versionId
        }
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var height: Int64?
        public var width: Int64?
        public var resize: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize?
        public var format: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format?
        public var quality: Int64?
        @Named("versionId")
        public var versionId: String?

        public init(
            height: Int64? = nil,
            width: Int64? = nil,
            resize: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize? = nil,
            format: SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format? = nil,
            quality: Int64? = nil,
            versionId: String? = nil
        ) {
            self.height = height
            self.width = width
            self.resize = resize
            self.format = format
            self.quality = quality
            self.versionId = versionId
        }
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Authenticated.Reply {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var lastModified: String?
        public var contentLength: String?
        public var contentType: String?
        public var cacheControl: String?

        public init(eTag: String? = nil, lastModified: String? = nil, contentLength: String? = nil, contentType: String? = nil, cacheControl: String? = nil) {
            self.eTag = eTag
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.contentType = contentType
            self.cacheControl = cacheControl
        }
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery {
    public enum Resize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cover
        case contain
        case fill
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin
        case avif
        case webp
    }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders {
    public static var names: [String] { ["ETag", "Last-Modified", "Content-Length", "Content-Type", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, lastModified: values.lastModified, contentLength: values.contentLength, contentType: values.contentType, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(eTag: eTag, lastModified: lastModified, contentLength: contentLength, contentType: contentType, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("Content-Length")
        public var contentLength: String?
        @Named("Content-Type")
        public var contentType: String?
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(eTag: String? = nil, lastModified: String? = nil, contentLength: String? = nil, contentType: String? = nil, cacheControl: String? = nil) {
            self.eTag = eTag
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.contentType = contentType
            self.cacheControl = cacheControl
        }
    }
}
