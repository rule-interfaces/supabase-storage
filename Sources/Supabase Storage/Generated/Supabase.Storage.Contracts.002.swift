public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Object {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            func create(
                bucketName: String,
                _ request: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameRequest
            ) async throws(Supabase.Storage.Failure) -> [SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameRequest]
            func get(bucketName: String, objectName: String, _ query: SupabaseStorageContracts.API.Object.Sign.Request.GetQuery) async throws(Supabase.Storage.Failure) -> [Byte]
            func create(
                bucketName: String,
                objectName: String,
                _ request: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameObjectName
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Sign.CreateBucketNameRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/sign"
        \.bucketName
        HTTP.Body.json(SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameRequest.self)
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/object/sign"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Sign.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Supabase.Storage.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Object.Sign.CreateBucketNameObjectName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/sign"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Body.json(SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.self)
    }
}

extension SupabaseStorageContracts.API.Object.Sign {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Sign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBucketNameRequest: Hashable, Sendable, JSON.Coded {
        @Named("expiresIn")
        public var expiresIn: Int64
        public var paths: [String]

        public init(expiresIn: Int64, paths: [String]) {
            self.expiresIn = expiresIn
            self.paths = paths
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        public var download: String?

        public init(token: String, download: String? = nil) {
            self.token = token
            self.download = download
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBucketNameObjectName: Hashable, Sendable, JSON.Coded {
        @Named("expiresIn")
        public var expiresIn: Int64
        public var transform: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform?
        @Named("versionId")
        public var versionId: String?

        public init(expiresIn: Int64, transform: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform? = nil, versionId: String? = nil) {
            self.expiresIn = expiresIn
            self.transform = transform
            self.versionId = versionId
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBucketNameRequest: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var error: String?
        @Named("signedURL")
        public var signedUrl: String?

        public init(path: String, error: String? = nil, signedUrl: String? = nil) {
            self.path = path
            self.error = error
            self.signedUrl = signedUrl
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBucketNameObjectName: Hashable, Sendable, JSON.Coded {
        @Named("signedURL")
        public var signedUrl: String

        public init(signedUrl: String) {
            self.signedUrl = signedUrl
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Resize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cover": .cover
            case "contain": .contain
            case "fill": .fill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cover: "cover"
        case .contain: "contain"
        case .fill: "fill"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "avif": .avif
            case "webp": .webp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .avif: "avif"
        case .webp: "webp"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform {
    public enum Resize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cover
        case contain
        case fill
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case avif
        case webp
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?
        public var resize: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Resize?
        public var format: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Format?
        public var quality: Int64?

        public init(
            height: Int64? = nil,
            width: Int64? = nil,
            resize: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Resize? = nil,
            format: SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Format? = nil,
            quality: Int64? = nil
        ) {
            self.height = height
            self.width = width
            self.resize = resize
            self.format = format
            self.quality = quality
        }
    }
}
