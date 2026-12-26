public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Render.Image {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticated: Authenticated.Interface, Sendable {
        public protocol Interface {
            func get(bucketName: String, objectName: String, _ query: SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery) async throws(Supabase.Storage.Failure) -> [Byte]
        }
    }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated: HTTP.Interface {}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/render/image/authenticated"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Supabase.Storage.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var height: Int64?
        public var width: Int64?
        public var resize: SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Resize?
        public var format: SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Format?
        public var quality: Int64?
        public var download: String?

        public init(
            height: Int64? = nil,
            width: Int64? = nil,
            resize: SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Resize? = nil,
            format: SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Format? = nil,
            quality: Int64? = nil,
            download: String? = nil
        ) {
            self.height = height
            self.width = width
            self.resize = resize
            self.format = format
            self.quality = quality
            self.download = download
        }
    }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Resize {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery {
    public enum Resize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cover
        case contain
        case fill
    }
}

extension SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin
        case avif
        case webp
    }
}
