public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Object: Object.Interface, Sendable {
        public protocol Interface {
            var sign: SupabaseStorageContracts.API.Object.Sign { get }
            var move: SupabaseStorageContracts.API.Object.Move { get }
            var listV2: SupabaseStorageContracts.API.Object.ListV2 { get }
            var list: SupabaseStorageContracts.API.Object.List { get }
            var copy: SupabaseStorageContracts.API.Object.Copy { get }
            var authenticated: SupabaseStorageContracts.API.Object.Authenticated { get }
            var upload: SupabaseStorageContracts.API.Object.Upload { get }
            var info: SupabaseStorageContracts.API.Object.Info { get }
            var `public`: SupabaseStorageContracts.API.Object.Public { get }
            func delete(
                bucketName: String,
                _ request: SupabaseStorageContracts.API.Object.Request.DeleteBucketNameRequest
            ) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest]
            func get(bucketName: String, objectName: String, _ query: SupabaseStorageContracts.API.Object.Request.GetQuery) async throws(Supabase.Storage.Failure) -> [Byte]
            func create(
                bucketName: String,
                objectName: String,
                _ headers: SupabaseStorageContracts.API.Object.Request.CreateHeaders,
                _ request: SupabaseStorageContracts.API.Object.Request.Create
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.Create
            func update(
                bucketName: String,
                objectName: String,
                _ headers: SupabaseStorageContracts.API.Object.Request.UpdateHeaders,
                _ request: SupabaseStorageContracts.API.Object.Request.Update
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.Update
            func delete(
                bucketName: String,
                objectName: String,
                _ query: SupabaseStorageContracts.API.Object.Request.DeleteBucketNameObjectNameQuery
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameObjectName
            func head(
                bucketName: String,
                objectName: String,
                _ query: SupabaseStorageContracts.API.Object.Request.HeadQuery
            ) async throws(Supabase.Storage.Failure) -> HTTP.Reply.Message<SupabaseStorageContracts.API.Object.Reply.HeadHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseStorageContracts.API.Object: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.DeleteBucketNameRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/object"
        \.bucketName
        HTTP.Body.json(SupabaseStorageContracts.API.Object.Request.DeleteBucketNameRequest.self)
    }
}

extension SupabaseStorageContracts.API.Object.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/object"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Supabase.Storage.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Object.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("storage/v1/object/list-v2/{}", "storage/v1/object/list/{}", "storage/v1/object/sign/{}")
        "storage/v1/object"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Header.record(SupabaseStorageContracts.API.Object.Request.CreateHeaders.self)
        HTTP.Body.multipart(SupabaseStorageContracts.API.Object.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Object.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/object"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Header.record(SupabaseStorageContracts.API.Object.Request.UpdateHeaders.self)
        HTTP.Body.multipart(SupabaseStorageContracts.API.Object.Request.Update.self)
    }
}

extension SupabaseStorageContracts.API.Object.DeleteBucketNameObjectName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/object"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Request.DeleteBucketNameObjectNameQuery.self)
    }
}

extension SupabaseStorageContracts.API.Object.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "storage/v1/object"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Request.HeadQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseStorageContracts.API.Object.Reply.HeadHeaders>, HTTP.Reply.Nothing>, Supabase.Storage.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseStorageContracts.API.Object.Reply.HeadHeaders.self), HTTP.Reply.Nothing()), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Object {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBucketNameRequest: Hashable, Sendable, JSON.Coded {
        public var prefixes: [String]

        public init(prefixes: [String]) {
            self.prefixes = prefixes
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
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

extension SupabaseStorageContracts.API.Object.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRobotsTag: String?
        public var xUpsert: Bool?

        public init(xRobotsTag: String? = nil, xUpsert: Bool? = nil) {
            self.xRobotsTag = xRobotsTag
            self.xUpsert = xUpsert
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var cacheControl: String?
        public var contentType: String?
        public var contentEncoding: String?
        public var metadata: String?

        public init(file: HTTP.Body.Multipart.File, cacheControl: String? = nil, contentType: String? = nil, contentEncoding: String? = nil, metadata: String? = nil) {
            self.file = file
            self.cacheControl = cacheControl
            self.contentType = contentType
            self.contentEncoding = contentEncoding
            self.metadata = metadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRobotsTag: String?

        public init(xRobotsTag: String? = nil) {
            self.xRobotsTag = xRobotsTag
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var cacheControl: String?
        public var contentType: String?
        public var contentEncoding: String?
        public var metadata: String?

        public init(file: HTTP.Body.Multipart.File, cacheControl: String? = nil, contentType: String? = nil, contentEncoding: String? = nil, metadata: String? = nil) {
            self.file = file
            self.cacheControl = cacheControl
            self.contentType = contentType
            self.contentEncoding = contentEncoding
            self.metadata = metadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteBucketNameObjectNameQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var height: Int64?
        public var width: Int64?
        public var resize: SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize?
        public var format: SupabaseStorageContracts.API.Object.Request.HeadQuery.Format?
        public var quality: Int64?
        @Named("versionId")
        public var versionId: String?

        public init(
            height: Int64? = nil,
            width: Int64? = nil,
            resize: SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize? = nil,
            format: SupabaseStorageContracts.API.Object.Request.HeadQuery.Format? = nil,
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

extension SupabaseStorageContracts.API.Object {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBucketNameRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bucketId: String?
        public var owner: String?
        public var ownerId: String?
        public var version: String?
        public var id: String?
        public var updatedAt: String?
        public var createdAt: String?
        public var lastAccessedAt: String?
        public var metadata: JSON?
        public var userMetadata: JSON?
        public var buckets: SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets?

        public init(
            name: String,
            bucketId: String? = nil,
            owner: String? = nil,
            ownerId: String? = nil,
            version: String? = nil,
            id: String? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            lastAccessedAt: String? = nil,
            metadata: JSON? = nil,
            userMetadata: JSON? = nil,
            buckets: SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets? = nil
        ) {
            self.name = name
            self.bucketId = bucketId
            self.owner = owner
            self.ownerId = ownerId
            self.version = version
            self.id = id
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.lastAccessedAt = lastAccessedAt
            self.metadata = metadata
            self.userMetadata = userMetadata
            self.buckets = buckets
        }
    }
}

extension SupabaseStorageContracts.API.Object.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Id")
        public var id: String?
        public var version: String?

        public init(key: String, id: String? = nil, version: String? = nil) {
            self.key = key
            self.id = id
            self.version = version
        }
    }
}

extension SupabaseStorageContracts.API.Object.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Id")
        public var id: String?
        public var version: String?

        public init(key: String, id: String? = nil, version: String? = nil) {
            self.key = key
            self.id = id
            self.version = version
        }
    }
}

extension SupabaseStorageContracts.API.Object.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBucketNameObjectName: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension SupabaseStorageContracts.API.Object.Reply {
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

extension SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ANALYTICS": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .analytics: "ANALYTICS"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case analytics
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var owner: String?
        public var ownerId: String?
        public var `public`: Bool?
        public var type: SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets.TypeValue?
        public var fileSizeLimit: Int64?
        public var allowedMimeTypes: [String]?
        public var createdAt: String?
        public var updatedAt: String?

        public init(
            id: String,
            name: String,
            owner: String? = nil,
            ownerId: String? = nil,
            public: Bool? = nil,
            type: SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets.TypeValue? = nil,
            fileSizeLimit: Int64? = nil,
            allowedMimeTypes: [String]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.owner = owner
            self.ownerId = ownerId
            self.`public` = `public`
            self.type = type
            self.fileSizeLimit = fileSizeLimit
            self.allowedMimeTypes = allowedMimeTypes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request.CreateHeaders {
    public static var names: [String] { ["x-robots-tag", "x-upsert"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRobotsTag: values.xRobotsTag, xUpsert: values.xUpsert)
    }

    public var values: Values { .init(xRobotsTag: xRobotsTag, xUpsert: xUpsert) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-robots-tag")
        public var xRobotsTag: String?
        @Named("x-upsert")
        public var xUpsert: Bool?

        public init(xRobotsTag: String? = nil, xUpsert: Bool? = nil) {
            self.xRobotsTag = xRobotsTag
            self.xUpsert = xUpsert
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, cacheControl: values.cacheControl, contentType: values.contentType, contentEncoding: values.contentEncoding, metadata: values.metadata)
    }

    public var values: Values { .init(cacheControl: cacheControl, contentType: contentType, contentEncoding: contentEncoding, metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension SupabaseStorageContracts.API.Object.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("contentType")
        public var contentType: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        public var metadata: String?

        public init(cacheControl: String? = nil, contentType: String? = nil, contentEncoding: String? = nil, metadata: String? = nil) {
            self.cacheControl = cacheControl
            self.contentType = contentType
            self.contentEncoding = contentEncoding
            self.metadata = metadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request.UpdateHeaders {
    public static var names: [String] { ["x-robots-tag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRobotsTag: values.xRobotsTag)
    }

    public var values: Values { .init(xRobotsTag: xRobotsTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-robots-tag")
        public var xRobotsTag: String?

        public init(xRobotsTag: String? = nil) {
            self.xRobotsTag = xRobotsTag
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, cacheControl: values.cacheControl, contentType: values.contentType, contentEncoding: values.contentEncoding, metadata: values.metadata)
    }

    public var values: Values { .init(cacheControl: cacheControl, contentType: contentType, contentEncoding: contentEncoding, metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension SupabaseStorageContracts.API.Object.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("contentType")
        public var contentType: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        public var metadata: String?

        public init(cacheControl: String? = nil, contentType: String? = nil, contentEncoding: String? = nil, metadata: String? = nil) {
            self.cacheControl = cacheControl
            self.contentType = contentType
            self.contentEncoding = contentEncoding
            self.metadata = metadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Request.HeadQuery.Format {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Request.HeadQuery {
    public enum Resize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cover
        case contain
        case fill
    }
}

extension SupabaseStorageContracts.API.Object.Request.HeadQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin
        case avif
        case webp
    }
}

extension SupabaseStorageContracts.API.Object.Reply.HeadHeaders {
    public static var names: [String] { ["ETag", "Last-Modified", "Content-Length", "Content-Type", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, lastModified: values.lastModified, contentLength: values.contentLength, contentType: values.contentType, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(eTag: eTag, lastModified: lastModified, contentLength: contentLength, contentType: contentType, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Reply.HeadHeaders {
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
