import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Object.Upload {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            func create(
                bucketName: String,
                objectName: String,
                _ headers: SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Create
            func upload(
                bucketName: String,
                objectName: String,
                _ query: SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadQuery,
                _ headers: SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders,
                _ request: SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Upload
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/upload/sign"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Header.record(SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders.self)
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/object/upload/sign"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadQuery.self)
        HTTP.Header.record(SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders.self)
        HTTP.Body.multipart(SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload.self)
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xUpsert: Bool?
        public var xMetadata: String?

        public init(xUpsert: Bool? = nil, xMetadata: String? = nil) {
            self.xUpsert = xUpsert
            self.xMetadata = xMetadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRobotsTag: String?

        public init(xRobotsTag: String? = nil) {
            self.xRobotsTag = xRobotsTag
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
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

extension SupabaseStorageContracts.API.Object.Upload.Sign {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var token: String

        public init(url: String, token: String) {
            self.url = url
            self.token = token
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        public var version: String?

        public init(key: String, version: String? = nil) {
            self.key = key
            self.version = version
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders {
    public static var names: [String] { ["x-upsert", "x-metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUpsert: values.xUpsert, xMetadata: values.xMetadata)
    }

    public var values: Values { .init(xUpsert: xUpsert, xMetadata: xMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-upsert")
        public var xUpsert: Bool?
        @Named("x-metadata")
        public var xMetadata: String?

        public init(xUpsert: Bool? = nil, xMetadata: String? = nil) {
            self.xUpsert = xUpsert
            self.xMetadata = xMetadata
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders {
    public static var names: [String] { ["x-robots-tag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRobotsTag: values.xRobotsTag)
    }

    public var values: Values { .init(xRobotsTag: xRobotsTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-robots-tag")
        public var xRobotsTag: String?

        public init(xRobotsTag: String? = nil) {
            self.xRobotsTag = xRobotsTag
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload {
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

extension SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload {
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
