import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Object {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseStorageContracts.API.Object.Move.Request.Create) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Object.Move.Reply.Create
        }
    }
}

extension SupabaseStorageContracts.API.Object.Move: HTTP.Interface {}

extension SupabaseStorageContracts.API.Object.Move.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/object/move"
        HTTP.Body.json(SupabaseStorageContracts.API.Object.Move.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Object.Move {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Object.Move.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bucketId")
        public var bucketId: String
        @Named("sourceKey")
        public var sourceKey: String
        @Named("destinationKey")
        public var destinationKey: String
        @Named("destinationBucket")
        public var destinationBucket: String?

        public init(bucketId: String, sourceKey: String, destinationKey: String, destinationBucket: String? = nil) {
            self.bucketId = bucketId
            self.sourceKey = sourceKey
            self.destinationKey = destinationKey
            self.destinationBucket = destinationBucket
        }
    }
}

extension SupabaseStorageContracts.API.Object.Move {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Object.Move.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
