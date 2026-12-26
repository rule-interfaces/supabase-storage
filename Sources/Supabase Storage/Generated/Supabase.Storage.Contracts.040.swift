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
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            func get(bucketName: String, objectName: String, _ query: SupabaseStorageContracts.API.Render.Image.Sign.Request.GetQuery) async throws(Supabase.Storage.Failure) -> [Byte]
        }
    }
}

extension SupabaseStorageContracts.API.Render.Image.Sign: HTTP.Interface {}

extension SupabaseStorageContracts.API.Render.Image.Sign.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/render/image/sign"
        \.bucketName
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(SupabaseStorageContracts.API.Render.Image.Sign.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Supabase.Storage.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Supabase.Storage.Failure.refusal)
    }
}

extension SupabaseStorageContracts.API.Render.Image.Sign {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Render.Image.Sign.Request {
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
