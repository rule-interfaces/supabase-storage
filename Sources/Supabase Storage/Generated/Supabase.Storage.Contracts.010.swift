import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Object.Info {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticated: Authenticated.Interface, Sendable {
        public protocol Interface {
            func get(
                bucketName: String,
                objectName: String,
                _ query: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery
            ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.ObjectInfo
        }
    }
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/object/info/authenticated"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.self)
    }
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var height: Int64?
        public var width: Int64?
        public var resize: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Resize?
        public var format: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Format?
        public var quality: Int64?
        @Named("versionId")
        public var versionId: String?

        public init(
            height: Int64? = nil,
            width: Int64? = nil,
            resize: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Resize? = nil,
            format: SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Format? = nil,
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

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Resize {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery {
    public enum Resize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cover
        case contain
        case fill
    }
}

extension SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin
        case avif
        case webp
    }
}
